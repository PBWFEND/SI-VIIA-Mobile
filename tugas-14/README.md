# Tugas 14 — Integrasi dan Rilis Kandidat

## Aplikasi Pengelolaan Surat Masuk UKM

### Deskripsi
Tugas ini berisi dokumentasi integrasi fitur pengelolaan surat masuk, penggunaan API, dan integrasi data dalam satu aplikasi Flutter.

### Fitur
1. Pengelolaan surat masuk.
2. Pengambilan dan pengiriman data melalui API.
3. Sinkronisasi data surat.
4. Integrasi data pengguna dan surat.
5. Navigasi antarhalaman.

### Dokumen Tugas
- ringkasan-integrasi.md
- checklist-uiux.md
- catatan-rilis.md
- skenario-uji-penerima.md
- refleksi.md

### Hasil Pengujian
- Flutter pub get: berhasil.
- Flutter analyze: berhasil.
- Flutter test: berhasil.
- Flutter build web --release: berhasil.
- Pengujian responsivitas 400 px dan 900 px: berhasil.
- Flutter run pada Samsung Galaxy A03s: berhasil.
- Build APK Debug: berhasil.
- Build APK Release: berhasil (49,3 MB).
- Instalasi dan pengujian APK Release pada Samsung Galaxy A03s: berhasil.

### Lokasi APK
- Debug: `build/app/outputs/flutter-apk/app-debug.apk`
- Release: `build/app/outputs/flutter-apk/app-release.apk`

### Batasan
Data repository masih disimpan sementara di memori aplikasi sehingga data akan kembali ke kondisi awal ketika aplikasi dimulai ulang.

### Cara Menjalankan
Buka terminal pada folder aplikasi `aplikasi_surat_ukm`, kemudian jalankan:

1. `flutter pub get`
2. `flutter run -d chrome`

Untuk membuat build Web, jalankan `flutter build web --release`.

Untuk membuat APK Android, jalankan `flutter build apk --release`.

Hasil build Web tersedia pada folder `build/web`, sedangkan APK Android tersedia pada folder `build/app/outputs/flutter-apk`.
