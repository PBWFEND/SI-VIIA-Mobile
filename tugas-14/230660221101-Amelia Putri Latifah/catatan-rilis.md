# Catatan Rilis — PresenGo (`1.0.0-rc.1`)

| Bagian | Isi |
| :--- | :--- |
| Versi | `1.0.0-rc.1` |
| Tanggal build | 2026-12-05 (persiapan Milestone M8 / Pertemuan 14) |
| Target | Web (`chrome`) dan target perangkat/emulator sesuai kesiapan SDK |
| Fitur utama | Daftar pengajuan terintegrasi, filter status, detail berdasarkan `id`, perubahan status tersinkronisasi, dan form pengajuan dengan validasi + lampiran foto opsional |
| Perbaikan pada versi ini | Penyeragaman model `PengajuanPresensi` & `StatusPengajuan`, tata letak responsif `LayoutBuilder` (`>= 720 px`), pemisahan keadaan `memuat`/`kosong`/`gagal`, target sentuh minimal 48, serta guard anti-duplikasi pengiriman |
| Batasan pengujian | Pengujian dilakukan pada lingkungan pengembangan lokal; verifikasi emulator Android (`flutter build apk --release`) dan perangkat fisik bergantung pada kesiapan Android SDK/emulator di mesin pengujian |
| Cara menjalankan | `flutter pub get`, `flutter analyze`, `flutter test`, lalu `flutter run -d chrome` |
| Versi Flutter dan Dart | Sesuai hasil `flutter --version` pada lingkungan pengembangan saat verifikasi |