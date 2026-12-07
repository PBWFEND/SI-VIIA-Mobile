# Catatan Rilis Candidate Release — SI Perpustakaan Kampus

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA

| Bagian | Isi |
|:-------|:----|
| **Versi** | `1.0.0-rc.1` |
| **Tanggal build** | 16 Desember 2026 |
| **Target** | Web (Google Chrome) dan rencana target Android APK |
| **Fitur utama** | 1) Daftar pengajuan peminjaman buku dengan filter status (`Semua`, `Menunggu Verifikasi`, `Disetujui`, `Ditolak`);<br>2) Panel/sheet detail pengajuan berdasarkan `id` unik serta aksi verifikasi status (`Setujui` / `Tolak`);<br>3) Form pengajuan baru dengan 6 validator input, simulasi lampiran foto maks. 5 MB, kontrol sesi token, dan pencegahan double-submit;<br>4) Tata letak adaptif 1 kolom (<= 400 px) dan 2 kolom (>= 720 px). |
| **Perbaikan pada versi ini** | 1) Penyeragaman kontrak data menggunakan model tunggal `PengajuanBuku` dan `enum StatusPengajuan`;<br>2) Sinkronisasi otomatis antara halaman form, detail, dan daftar tanpa perlu memuat ulang halaman;<br>3) Penerapan `ThemeData` Material 3, penanganan keadaan memuat/kosong/gagal, serta target sentuh minimal 48 px. |
| **Batasan pengujian** | Pengujian dan build release dijalankan pada target **Web (`flutter build web --release`)** dan **Chrome**. Pengujian pada emulator Android dan `flutter build apk --release` belum dijalankan karena Android SDK/emulator belum terpasang pada lingkungan pengembangan saat ini (terdokumentasi jujur pada `bukti-build/hasil-build-dan-verifikasi.md`). |
| **Cara menjalankan** | `flutter pub get` → `flutter analyze` → `flutter test` → `flutter run -d chrome` |
| **Versi Flutter dan Dart** | Flutter SDK 3.x (Channel Stable) • Dart SDK >= 3.0.0 < 4.0.0 |