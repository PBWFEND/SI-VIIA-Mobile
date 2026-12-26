# Tugas 14 - Integrasi Project dan Candidate Release SI-FASKAM

## 1. Identitas Project

| Informasi | Keterangan |
|---|---|
| Nama aplikasi | SI-FASKAM |
| Kepanjangan | Sistem Informasi Pengaduan Fasilitas Kampus |
| Framework | Flutter 3.47.4 |
| Bahasa pemrograman | Dart 3.13.3 |
| Versi kandidat rilis | 1.0.0-rc.1 |
| Jenis rilis | Candidate Release |

## 2. Deskripsi

Tugas ini berisi dokumentasi integrasi project SI-FASKAM dan persiapan kandidat rilis aplikasi. Aplikasi digunakan untuk membantu pengelolaan pengaduan fasilitas kampus.

## 3. Fitur Terintegrasi

- Pengelolaan data pengaduan.
- Pencarian pengaduan.
- Pengambilan foto melalui kamera atau galeri.
- Konfirmasi dan detail pengaduan.
- Perubahan status pengaduan.
- Integrasi data REST API.

## 4. Struktur Dokumentasi

| File | Keterangan |
|---|---|
| ringkasan-integrasi.md | Penjelasan alur dan fitur integrasi aplikasi. |
| checklist-uiux.md | Pemeriksaan tampilan dan pengalaman pengguna. |
| catatan-rilis.md | Informasi kandidat rilis aplikasi. |
| skenario-uji-penerima.md | Skenario pengujian untuk penerima aplikasi. |
| refleksi.md | Refleksi pengerjaan tugas. |
| jawaban-quiz-tugas 14.md | Jawaban kuis pertemuan 14. |
| bukti-build/README.md | Dokumentasi bukti proses build. |

## 5. Pemeriksaan Project

Perintah pemeriksaan yang digunakan:

```powershell
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

Hasil pemeriksaan:
- Flutter analyze selesai tanpa error. Terdapat 7 informasi terkait penamaan file Dart.
- Pengujian otomatis berhasil dengan 7 test lulus.
- Android Release APK berhasil dibuat.
- APK berhasil dipasang dan dijalankan pada Samsung SM A037F dengan Android 13.
- Delapan skenario pengujian fungsional pada perangkat berhasil dijalankan.

## 6. Keterbatasan

- Data pengaduan utama masih disimpan sementara di memori aplikasi.
- Data utama belum menggunakan database permanen.
- Data integrasi REST API menggunakan JSONPlaceholder.
- Pemeriksaan responsivitas dan aksesibilitas secara menyeluruh masih perlu dilanjutkan.

## 7. Kesimpulan

Project SI-FASKAM telah melalui proses integrasi fitur, pemeriksaan kode, pengujian otomatis, build Android Release, dan pengujian langsung pada perangkat. Dokumentasi ini disusun sebagai bagian dari persiapan kandidat rilis aplikasi versi 1.0.0-rc.1.
