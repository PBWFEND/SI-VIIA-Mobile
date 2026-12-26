# Catatan Rilis

Dokumen rilis kandidat Aplikasi Pengelolaan Surat Masuk UKM versi target 1.0.0-rc.1.

## Fitur Utama
- Pengelolaan surat masuk.
- Pengambilan dan pengiriman data melalui API.
- Sinkronisasi data surat.
- Integrasi data pengguna dan surat.
- Navigasi antarhalaman.

## Hasil Pengujian
- Flutter pub get: berhasil.
- Flutter analyze: berhasil.
- Flutter test: berhasil.
- Flutter build web --release: berhasil.
- Responsivitas 400 px dan 900 px: berhasil.
- Build APK Debug: berhasil.
- Build APK Release: berhasil dengan ukuran 49,3 MB.
- Instalasi dan pengujian APK Release pada Samsung Galaxy A03s: berhasil.

## Batasan
- Data masih disimpan sementara di memori aplikasi sehingga data kembali ke kondisi awal ketika aplikasi dimulai ulang.
- Pengujian ukuran target sentuh, rasio kontras, dan aksesibilitas khusus belum dilakukan.

## Cara Menjalankan
- `flutter pub get`
- `flutter run -d chrome`
- `flutter build web --release`
- `flutter build apk --release`

Hasil build Web tersedia di `build/web`.

Hasil APK Android tersedia di `build/app/outputs/flutter-apk/`.
