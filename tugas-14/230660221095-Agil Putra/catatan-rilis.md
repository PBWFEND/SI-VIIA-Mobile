# Catatan Rilis — RuangKita

| Bagian | Isi |
|:-------|:----|
| Versi | `1.0.0-rc.1` |
| Tanggal build | 17 Desember 2026 |
| Target | Web (Chrome) dan Android (APK release) |
| Fitur utama | Daftar peminjaman, form pengajuan tervalidasi, kirim pengajuan (POST), penanganan error koneksi, layout responsif |
| Perbaikan pada versi ini | Penyatuan model `Peminjaman`, penanganan error koneksi + tombol Coba Lagi, layout `LayoutBuilder` 2 kolom ↔ 1 kolom |
| Batasan pengujian | Data masih dari API simulasi JSONPlaceholder; pengujian emulator/perangkat fisik belum menyeluruh; persistensi belum permanen |
| Cara menjalankan | `flutter pub get` lalu `flutter run -d chrome` |
| Build APK | `flutter build apk --release` → `build/app/outputs/flutter-apk/app-release.apk` |
| Versi Flutter/Dart | Flutter 3.47.9 / Dart 3.13.7 |