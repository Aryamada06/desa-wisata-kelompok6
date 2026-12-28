# Tandang

Aplikasi Android untuk pengelola desa wisata: menyusun paket tur dan sesinya,
mencatat booking wisatawan, dan mengatur jadwal pemandu lokal. Namanya dari kata
*bertandang*, yang artinya berkunjung.

Dibuat dengan Flutter oleh Kelompok 6 (Pariwisata).

## Modul dan aturan bisnis

| Modul | Isi | Aturan |
|---|---|---|
| 1. Paket & Sesi | Paket tur (nama, harga, durasi) dan sesi per tanggal | Kuota 20 orang per sesi |
| 2. Booking & Refund | Booking, rincian harga, pembatalan | Ditolak jika sisa kuota kurang. Anak di bawah 12 tahun 50%. Rombongan 10 orang atau lebih diskon 10%. Refund 100% (3 hari atau lebih sebelum tur), 50% (1-2 hari), 0% (hari H) |
| 3. Pemandu & Ulasan | Jadwal pemandu dan ulasan wisatawan | Satu pemandu maksimal 2 sesi per hari dan jamnya tidak boleh bertumpuk |

Contoh uji dari soal:

- 4 dewasa, paket Rp250.000: Rp1.000.000
- 10 dewasa, paket Rp250.000: Rp2.250.000
- Sisa kuota 5, booking 6 orang: ditolak

Data disimpan di HP (`shared_preferences`), jadi aplikasinya bisa dipakai tanpa
internet. Tombol reset di kanan atas mengembalikan data contoh.

## Menjalankan di Android Studio

1. Pasang Flutter dan Android Studio, lalu pasang plugin **Flutter** lewat
   Settings > Plugins. Cukup sekali.
2. Ambil kodenya:

   ```
   git clone https://github.com/Aryamada06/desa-wisata-kelompok6.git
   ```

3. File > Open, lalu pilih folder `desa-wisata-kelompok6`. Kalau muncul
   pemberitahuan "Android Gradle build script found", abaikan saja.
4. Nyalakan emulator dari Device Manager, atau sambungkan HP lewat USB.
5. Di bilah atas, ganti perangkatnya dari **Windows (desktop)** ke emulator atau HP
   itu, lalu tekan **Run**. Run pertama perlu beberapa menit, berikutnya lebih cepat.

Android Studio, emulator, dan proses build bersama-sama memakai sekitar 6 GB RAM,
jadi tutup dulu program lain. Batas RAM untuk build ada di `android/gradle.properties`.

Di Windows bisa muncul pesan "Building with plugins requires symlink support". Pesan
itu hanya soal versi desktop Windows, jadi tidak mengganggu versi Android.

## Membuat APK

Pilih menu **Build > Flutter > Build APK**, atau ketik di terminal:

```
flutter build apk
```

Hasilnya `build/app/outputs/flutter-apk/app-release.apk`, bisa dipasang di Android
7.0 ke atas. Perintah `flutter install` memasangnya ke emulator atau HP yang tersambung.

## Pengujian

```
flutter analyze
flutter test
```

- `test/aturan_bisnis_test.dart`: aturan harga, kuota, refund, dan pemandu
- `test/tampilan_test.dart`: alur di layar dan ukuran layar dari HP sampai laptop

## Struktur kode

| File | Isi |
|---|---|
| `lib/main.dart` | Tema, menu, dan tombol reset |
| `lib/pages/paket_sesi_page.dart` | Tampilan modul 1 |
| `lib/pages/booking_page.dart` | Tampilan modul 2 |
| `lib/pages/pemandu_ulasan_page.dart` | Tampilan modul 3 |
| `lib/controllers/wisata_controller.dart` | Semua aturan bisnis dan penyimpanan data |
| `lib/models/wisata_models.dart` | Bentuk data: paket, sesi, booking, pemandu, ulasan |
| `lib/widgets/komponen.dart` | Komponen tampilan yang dipakai bersama |
| `lib/utils/format.dart` | Format rupiah, tanggal, dan jam |

## Versi web

Kode yang sama juga bisa dibuka di browser, untuk mencoba tanpa memasang APK:
https://aryamada06.github.io/desa-wisata-kelompok6/

Situsnya dilayani GitHub Pages dari branch `gh-pages`, dan push ke `main` saja tidak
mengubahnya. Untuk memperbaruinya, jalankan di PowerShell:

```
flutter build web --base-href /desa-wisata-kelompok6/
cd build/web
New-Item .nojekyll
git init -b gh-pages
git add -A
git commit -m "Deploy"
git push -f https://github.com/Aryamada06/desa-wisata-kelompok6.git gh-pages
```

Font Plus Jakarta Sans memakai lisensi SIL Open Font License (`assets/fonts/OFL.txt`).
