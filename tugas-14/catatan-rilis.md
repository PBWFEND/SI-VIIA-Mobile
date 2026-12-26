# Catatan Rilis SI-FASKAM

## 1. Informasi Rilis

| Informasi | Keterangan |
|---|---|
| Nama aplikasi | SI-FASKAM |
| Kepanjangan | Sistem Informasi Pengaduan Fasilitas Kampus |
| Versi | 1.0.0-rc.1 |
| Jenis rilis | Candidate Release |
| Framework | Flutter 3.47.4 |
| Bahasa pemrograman | Dart 3.13.3 |
| Sumber data API | JSONPlaceholder |

## 2. Fitur Utama

1. Menampilkan daftar pengaduan fasilitas kampus.
2. Menambahkan pengaduan baru.
3. Mengubah dan menghapus data pengaduan.
4. Melakukan pencarian pengaduan.
5. Mengelola status pengaduan.
6. Mengambil foto melalui kamera atau galeri.
7. Menampilkan detail pengaduan.
8. Mengambil dan menggabungkan data dari REST API.

## 3. Perbaikan dan Integrasi

- Mengintegrasikan fitur pengelolaan pengaduan dalam satu aplikasi.
- Menggunakan model data pengaduan yang sama pada fitur utama.
- Mengintegrasikan pengambilan foto dengan formulir pengaduan.
- Menambahkan halaman konfirmasi sebelum penyimpanan.
- Mengintegrasikan pengambilan data pengguna dan postingan dari REST API.
- Menambahkan penanganan loading, error, dan kondisi data kosong pada halaman integrasi.

## 4. Teknologi dan Versi

| Komponen | Versi |
|---|---|
| Flutter | 3.47.4 |
| Dart | 3.13.3 |
| HTTP | ^1.6.0 |
| Image Picker | ^1.1.2 |

## 5. Hasil Pemeriksaan

- `flutter analyze` selesai tanpa error, dengan 7 informasi terkait penamaan file Dart.
- `flutter test` berhasil dengan 7 test lulus.
- Build Android Release berhasil dilakukan.
- APK berukuran sekitar 49,5 MB.
- APK berhasil dipasang dan dijalankan pada Samsung SM A037F dengan Android 13.
- Delapan skenario pengujian fungsional berhasil dijalankan pada perangkat.

## 6. Target dan Hasil Build

Target build Android Release berhasil dicapai.

Lokasi APK:
`build/app/outputs/flutter-apk/app-release.apk`

Build Web belum dicantumkan sebagai hasil rilis yang telah diverifikasi.

## 7. Batasan Rilis

- Data pengaduan utama belum menggunakan penyimpanan permanen.
- Data REST API menggunakan layanan JSONPlaceholder.
- Pengujian responsivitas dan aksesibilitas pada berbagai ukuran layar masih perlu dilanjutkan.

## 8. Status Rilis

SI-FASKAM versi 1.0.0-rc.1 disiapkan sebagai kandidat rilis. Build Android Release dan pengujian fungsional dasar pada perangkat telah berhasil dilakukan. Pemeriksaan lanjutan tetap diperlukan sebelum aplikasi dinyatakan sebagai rilis final.
