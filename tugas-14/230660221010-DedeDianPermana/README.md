# Tugas 14 — Integrasi Project dan Candidate Release

## Identitas Mahasiswa
- **Nama:** Dede Dian Permana
- **NIM:** 230660221010
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## 1. Deskripsi Project
SiRuang Kampus merupakan aplikasi berbasis Flutter untuk mendukung pengelolaan peminjaman ruang kelas di lingkungan kampus.

Tugas 14 mengintegrasikan fitur dari tugas sebelumnya menjadi satu aplikasi utama dan mempersiapkannya sebagai kandidat rilis.

## 2. Fitur Aplikasi
1. Navigasi Peminjaman dan Data API.
2. CRUD data peminjaman ruang.
3. Validasi input peminjaman.
4. Pemilihan dokumen PDF, DOC, dan DOCX maksimal 5 MB.
5. Integrasi REST API JSONPlaceholder.
6. Penggabungan data pengguna dan pengajuan.
7. Loading, empty state, error state, dan refresh API.

## 3. Struktur Berkas
- ringkasan-integrasi.md
- checklist-uiux.md
- catatan-rilis.md
- skenario-uji-penerima.md
- README.md
- refleksi.md
- bukti-build/

## 4. Teknologi
- Flutter 3.47.4 Stable
- Dart 3.13.3
- Material Design 3
- HTTP
- File Picker
- JSONPlaceholder REST API

## 5. Cara Menjalankan
Jalankan dari direktori proyek Flutter utama:
- `flutter pub get`
- `flutter run -d chrome`
- `flutter analyze`
- `flutter test`
- `flutter build apk --release`

Lokasi APK: `build/app/outputs/flutter-apk/app-release.apk`.

## 6. Hasil Pengujian
- Flutter analyze: No issues found.
- Flutter test: 20 test lulus.
- Navigasi Peminjaman dan Data API berhasil.
- CRUD, validasi, dan File Picker berhasil diuji.
- Data API berhasil dimuat dan diperbarui.
- Build APK release berhasil.
- APK berhasil dipasang dan diuji pada Realme 5 Pro Android 11.
- Pengujian tampilan dilakukan pada lebar 400 px dan 900 px.

## 7. Keterbatasan
- Data peminjaman masih disimpan sementara dalam memori aplikasi.
- Isi dokumen lampiran belum disimpan secara permanen.
- JSONPlaceholder masih digunakan sebagai API demonstrasi.
- Autentikasi dan pembagian hak akses pengguna belum diterapkan.

## 8. Pernyataan Penggunaan AI
ChatGPT digunakan sebagai alat bantu memahami instruksi, mendiskusikan integrasi kode, memecahkan masalah teknis, dan menyusun dokumentasi. Penerapan serta pengujian hasil dilakukan oleh mahasiswa.

## 9. Penutup
Tugas 14 merupakan tahap integrasi dan persiapan kandidat rilis SiRuang Kampus. Aplikasi telah dianalisis, diuji, dibangun menjadi APK release, serta dijalankan pada perangkat Android.
