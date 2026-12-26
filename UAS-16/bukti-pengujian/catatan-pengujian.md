# Catatan Pengujian SI-FASKAM

## 1. Informasi Pengujian

| Bagian | Keterangan |
|---|---|
| Nama aplikasi | SI-FASKAM |
| Versi aplikasi | 1.0.0+1 |
| Tanggal pengujian | 26 Desember 2026 |
| Target pengujian | Chrome pada Windows |
| Flutter | 3.47.3 stable |
| Dart | 3.13.3 stable |

## 2. Hasil Pengujian Fungsional

| ID | Fitur | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| TC-01 | Halaman utama | Jalankan aplikasi di Chrome. | Halaman utama tampil. | Halaman utama berhasil dibuka. | Lulus |
| TC-02 | Form pengaduan | Isi kategori, lokasi, dan deskripsi, lalu kirim. | Pengaduan berhasil dikirim dan halaman konfirmasi tampil. | Halaman konfirmasi berhasil tampil. | Lulus |
| TC-03 | Validasi form | Kirim form tanpa mengisi data. | Sistem menolak pengiriman dan menampilkan validasi. | Pengiriman ditolak dan validasi tampil. | Lulus |
| TC-04 | Integrasi data | Buka halaman Integrasi Data. | Data pengguna dan pengaduan dari API tampil. | Data API berhasil ditampilkan. | Lulus |
| TC-05 | REST API | Buka halaman REST API. | Data dari layanan API tampil. | Data JSONPlaceholder berhasil ditampilkan. | Lulus |
| TC-06 | Pemilihan foto | Pilih foto dari galeri. | Foto terpilih tampil pada form. | Foto dari galeri berhasil tampil pada form. | Lulus |

## 3. Bukti Pengujian

| ID Pengujian | Bukti yang Dibutuhkan | Nama Berkas |
|---|---|---|
| TC-01 | Tampilan halaman utama | 01-halaman-utama.png |
| TC-02 | Tampilan formulir pengaduan | 02-form-pengaduan.png |
| TC-02 | Tampilan halaman konfirmasi | 04-konfirmasi-pengaduan.png |
| TC-03 | Validasi form kosong | 03-validasi-form.png |
| TC-04 | Tampilan halaman integrasi data | 05-integrasi-data.png |
| TC-05 | Tampilan halaman REST API | 06-rest-api.png |
| TC-06 | Foto terpilih pada form | 07-pilih-foto-galeri.png |

Seluruh berkas bukti tangkapan layar telah disimpan pada folder `bukti-pengujian`.

## 4. Pemeriksaan Project

| Pemeriksaan | Hasil Aktual | Status |
|---|---|---|
| `flutter pub get` | Dependency berhasil diperiksa dan diambil. | Lulus |
| `flutter analyze` | Tidak ada error, terdapat 7 info terkait penamaan file. | Lulus dengan catatan |
| `flutter test` | Seluruh 7 test berhasil dijalankan. | Lulus |
| `flutter run -d chrome` | Aplikasi berhasil dijalankan di Chrome. | Lulus |

## 5. Batasan Pengujian

| Bagian | Status | Keterangan |
|---|---|---|
| Pengujian Android | Belum diuji | Pengujian dilakukan melalui Chrome pada Windows. |
| Pengujian iOS | Belum diuji | Belum tersedia pengujian pada perangkat iOS. |
| Kamera secara terpisah | Belum diuji | Pengujian pemilihan foto dilakukan melalui galeri. |
| Kondisi API gagal | Belum diuji | Pengujian dilakukan ketika layanan API dapat diakses. |
| Penyimpanan setelah aplikasi dimulai ulang | Belum diuji | Data pengaduan utama masih menggunakan memori aplikasi. |
| Build APK release | Belum diuji | Pengujian build Android belum dilakukan. |

## 6. Catatan Pengujian

1. Pengujian dilakukan pada aplikasi SI-FASKAM versi 1.0.0+1.
2. Seluruh pengujian fungsional yang tercatat pada bagian 2 berhasil.
3. `flutter analyze` tidak menemukan error, tetapi memberikan 7 informasi terkait penamaan file.
4. Pengujian belum mencakup seluruh platform dan kondisi jaringan.
5. Bukti tangkapan layar telah dilampirkan pada folder `bukti-pengujian`.
