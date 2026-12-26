# Tugas 13 — Testing, Debugging, dan Perbaikan

## 1. Identitas Project
- Nama aplikasi: SI-FASKAM
- Framework: Flutter
- Bahasa pemrograman: Dart

## 2. Deskripsi
Tugas ini bertujuan menguji aplikasi SI-FASKAM, menemukan bug, memperbaiki kesalahan, dan memastikan fitur tetap berjalan setelah perbaikan.

## 3. Struktur Folder
- test-case.md
- bug-report.md
- test/widget_test.dart
- test/service_api_test.dart
- README.md
- refleksi.md

## 4. Pengujian Otomatis
Terdapat 7 pengujian otomatis, yaitu 6 widget test dan 1 unit/regression test.

## 5. Perintah Pengujian
Jalankan dari folder utama project Flutter:
- flutter pub get
- flutter analyze
- flutter test
- flutter test test/service_api_test.dart

## 6. Hasil Pengujian
Tujuh pengujian otomatis sebelumnya berhasil dijalankan. Regression test BUG-001 juga berhasil setelah perbaikan bug pembacaan lokasi dan deskripsi dari JSON.

## 7. Keterbatasan
Pengujian koneksi API saat internet terputus belum dilakukan secara manual. API yang digunakan merupakan API simulasi untuk pembelajaran.

## 8. Penggunaan AI
ChatGPT digunakan sebagai alat bantu penyusunan skenario pengujian, dokumentasi, analisis bug, dan saran perbaikan. Hasil akhir diperiksa dan diuji kembali pada project Flutter.

## 9. Hasil Flutter Analyze

Perintah `flutter analyze` berhasil dijalankan tanpa error. Terdapat 7 informasi (info) terkait penamaan file yang belum mengikuti format `lower_case_with_underscores`, yaitu:
- halaman-api.dart
- data-pengajuan-ringkas.dart
- data-pengajuan.dart
- data-pengguna.dart
- service-api.dart
- foto-service.dart
- service-integrasi.dart

Informasi tersebut merupakan peringatan gaya penamaan file dan tidak menunjukkan kesalahan fungsi aplikasi.
