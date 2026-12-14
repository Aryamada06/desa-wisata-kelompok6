import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/booking.dart';

class BookingController extends ChangeNotifier {
  static const _bookingKey = 'data_booking';
  static const _kuotaKey = 'sisa_kuota';

  SesiTur sesi = const SesiTur(
    id: 'sesi-1',
    namaPaket: 'Paket Tur Desa Wisata',
    hargaDewasa: 250000,
    kuotaMaks: 20,
    sisaKuota: 20,
  );

  final List<Booking> _bookings = [];
  List<Booking> get bookings => List.unmodifiable(_bookings);

  // Anak < 12 tahun bayar 50%, rombongan >= 10 orang diskon 10%
  int hitungTotalBayar({required int dewasa, required int anak}) {
    final totalOrang = dewasa + anak;
    if (totalOrang <= 0) return 0;

    final biayaDewasa = dewasa * sesi.hargaDewasa;
    final biayaAnak = (anak * (sesi.hargaDewasa * 0.5)).round();
    final subtotal = biayaDewasa + biayaAnak;

    if (totalOrang >= 10) {
      return (subtotal * 0.9).round();
    }
    return subtotal;
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final savedKuota = prefs.getInt(_kuotaKey);
    if (savedKuota != null) {
      sesi = sesi.copyWith(sisaKuota: savedKuota);
    }

    final raw = prefs.getString(_bookingKey);
    if (raw != null) {
      final list = jsonDecode(raw) as List<dynamic>;
      _bookings
        ..clear()
        ..addAll(list.map((e) => Booking.fromJson(e as Map<String, dynamic>)));
    }
    notifyListeners();
  }

  // Tolak booking jika total peserta melebihi sisa kuota
  Future<String?> buatBooking({
    required String namaPemesan,
    required int dewasa,
    required int anak,
  }) async {
    if (namaPemesan.trim().isEmpty) return 'Nama pemesan wajib diisi';
    final totalOrang = dewasa + anak;
    if (totalOrang <= 0) return 'Minimal pesan untuk 1 orang';
    if (totalOrang > sesi.sisaKuota) {
      return 'Booking ditolak! Sisa kuota tinggal ${sesi.sisaKuota} orang.';
    }

    final totalBayar = hitungTotalBayar(dewasa: dewasa, anak: anak);
    final bookingBaru = Booking(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      namaPemesan: namaPemesan.trim(),
      jumlahDewasa: dewasa,
      jumlahAnak: anak,
      totalBayar: totalBayar,
    );

    _bookings.insert(0, bookingBaru);
    sesi = sesi.copyWith(sisaKuota: sesi.sisaKuota - totalOrang);
    await _simpan();
    return null;
  }

  // Refund: >= 3 hari (100%), 1-2 hari (50%), Hari H (0%)
  Future<void> batalkanBooking(String id, int hariSebelumTur) async {
    final index = _bookings.indexWhere((b) => b.id == id);
    if (index == -1) return;

    final item = _bookings[index];
    if (item.status == 'BATAL') return;

    int persen = 0;
    if (hariSebelumTur >= 3) {
      persen = 100;
    } else if (hariSebelumTur >= 1) {
      persen = 50;
    }

    final nominal = ((item.totalBayar * persen) / 100).round();
    _bookings[index] = item.copyWith(
      status: 'BATAL',
      persenRefund: persen,
      nominalRefund: nominal,
    );

    final kuotaKembali = (sesi.sisaKuota + item.totalPeserta).clamp(
      0,
      sesi.kuotaMaks,
    );
    sesi = sesi.copyWith(sisaKuota: kuotaKembali);
    await _simpan();
  }

  Future<void> resetDemo() async {
    _bookings.clear();
    sesi = sesi.copyWith(sisaKuota: 20);
    await _simpan();
  }

  Future<void> _simpan() async {
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kuotaKey, sesi.sisaKuota);
    await prefs.setString(
      _bookingKey,
      jsonEncode(_bookings.map((e) => e.toJson()).toList()),
    );
  }
}
