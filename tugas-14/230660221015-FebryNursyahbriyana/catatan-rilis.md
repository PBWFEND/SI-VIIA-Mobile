# Catatan Rilis (Candidate Release)

| Bagian | Isi |
|:-------|:----|
| Versi | `1.0.0-rc.1` |
| Tanggal build | 4 Desember 2026 |
| Target | Web (Chrome) |
| Fitur utama | Daftar Pesanan, Tambah Pesanan (POST), dan Layout Responsif |
| Perbaikan pada versi ini | Pencegahan *double-submit* pada form, UI responsif dengan `LayoutBuilder`, dan penyatuan model data `Pesanan` |
| Batasan pengujian | Build APK tidak dapat dijalankan karena komputer pengembang belum memiliki **Android SDK** dan Emulator. Pengujian aplikasi *candidate release* hanya dilakukan pada target Web (Chrome) dengan `flutter run -d chrome`. |
| Cara menjalankan | `flutter pub get` lalu `flutter run -d chrome` |
| Versi Flutter | Flutter 3.22.x (sesuaikan dengan versi Flutter di komputermu) |