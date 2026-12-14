class SesiTur {
  const SesiTur({
    required this.id,
    required this.namaPaket,
    required this.hargaDewasa,
    this.kuotaMaks = 20,
    this.sisaKuota = 20,
  });

  final String id;
  final String namaPaket;
  final int hargaDewasa;
  final int kuotaMaks;
  final int sisaKuota;

  SesiTur copyWith({int? sisaKuota}) {
    return SesiTur(
      id: id,
      namaPaket: namaPaket,
      hargaDewasa: hargaDewasa,
      kuotaMaks: kuotaMaks,
      sisaKuota: sisaKuota ?? this.sisaKuota,
    );
  }
}

class Booking {
  const Booking({
    required this.id,
    required this.namaPemesan,
    required this.jumlahDewasa,
    required this.jumlahAnak,
    required this.totalBayar,
    this.status = 'AKTIF',
    this.persenRefund = 0,
    this.nominalRefund = 0,
  });

  final String id;
  final String namaPemesan;
  final int jumlahDewasa;
  final int jumlahAnak;
  final int totalBayar;
  final String status;
  final int persenRefund;
  final int nominalRefund;

  int get totalPeserta => jumlahDewasa + jumlahAnak;

  Booking copyWith({
    String? status,
    int? persenRefund,
    int? nominalRefund,
  }) {
    return Booking(
      id: id,
      namaPemesan: namaPemesan,
      jumlahDewasa: jumlahDewasa,
      jumlahAnak: jumlahAnak,
      totalBayar: totalBayar,
      status: status ?? this.status,
      persenRefund: persenRefund ?? this.persenRefund,
      nominalRefund: nominalRefund ?? this.nominalRefund,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'namaPemesan': namaPemesan,
    'jumlahDewasa': jumlahDewasa,
    'jumlahAnak': jumlahAnak,
    'totalBayar': totalBayar,
    'status': status,
    'persenRefund': persenRefund,
    'nominalRefund': nominalRefund,
  };

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
    id: json['id'] as String,
    namaPemesan: json['namaPemesan'] as String,
    jumlahDewasa: json['jumlahDewasa'] as int,
    jumlahAnak: json['jumlahAnak'] as int,
    totalBayar: json['totalBayar'] as int,
    status: (json['status'] as String?) ?? 'AKTIF',
    persenRefund: (json['persenRefund'] as int?) ?? 0,
    nominalRefund: (json['nominalRefund'] as int?) ?? 0,
  );
}
