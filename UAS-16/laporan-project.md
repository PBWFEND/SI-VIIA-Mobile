# LAPORAN PROJECT AKHIR UAS

## 1. Judul

**SI-FASKAM: Sistem Informasi Pengaduan Fasilitas Kampus Berbasis Flutter**

## 2. Pendahuluan

SI-FASKAM merupakan aplikasi berbasis mobile yang dikembangkan untuk membantu proses penyampaian pengaduan terkait fasilitas kampus. Aplikasi ini dibuat agar pengguna dapat menyampaikan keluhan atau kerusakan fasilitas melalui formulir pengaduan.

Pengembangan aplikasi bertujuan menerapkan materi Pemrograman Aplikasi Bergerak, khususnya pengelolaan state, navigasi halaman, CRUD, integrasi REST API, serta pemanfaatan fitur perangkat.

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan fungsional aplikasi meliputi:
- Menampilkan daftar pengaduan fasilitas kampus.
- Menambahkan pengaduan melalui formulir.
- Melakukan validasi input.
- Menampilkan konfirmasi setelah pengaduan dikirim.
- Mengubah dan menghapus data pengaduan.
- Mengambil data dari REST API.
- Mengintegrasikan data pengguna dan data pengaduan.
- Memilih foto dari galeri perangkat.

Kebutuhan perangkat lunak:
- Flutter SDK dan Dart SDK.
- Visual Studio Code.
- Google Chrome.
- Package `http` dan `image_picker`.

### 3.2 Rancangan dan Keputusan Teknis

Aplikasi dikembangkan menggunakan Flutter dengan bahasa pemrograman Dart. Pengelolaan tampilan dan perubahan data menggunakan StatefulWidget dan setState.

Struktur kode dipisahkan ke dalam beberapa bagian, yaitu halaman aplikasi, model data, dan service. Pemisahan tersebut dilakukan agar pengelolaan kode lebih terstruktur.

Integrasi REST API menggunakan package `http` dengan sumber data JSONPlaceholder. Pengambilan data pengguna dan pengaduan dilakukan secara bersamaan menggunakan Future.wait.

Fitur pemilihan foto menggunakan package image_picker. Data pengaduan utama masih disimpan sementara di dalam memori aplikasi.

### 3.3 Implementasi

Implementasi aplikasi mencakup halaman utama, formulir pengaduan, validasi input, halaman konfirmasi, serta pengelolaan data pengaduan.

Selain itu, aplikasi memiliki halaman REST API untuk menampilkan data dari layanan JSONPlaceholder dan halaman integrasi data untuk menggabungkan informasi pengguna dengan data pengaduan.

Fitur pemilihan foto dari galeri juga diterapkan agar pengguna dapat menambahkan gambar sebagai pendukung pengaduan.

## 4. Hasil

### 4.1 Pemetaan Kebutuhan ke Implementasi

| No. | Kebutuhan | Implementasi |
|---|---|---|
| 1 | Menampilkan pengaduan | Halaman utama SI-FASKAM |
| 2 | Menambah pengaduan | Formulir pengaduan |
| 3 | Validasi input | Pemeriksaan kolom wajib |
| 4 | Konfirmasi pengaduan | Halaman konfirmasi |
| 5 | Mengelola data | Fitur CRUD |
| 6 | Mengambil data API | Halaman REST API |
| 7 | Integrasi data | Future.wait dan service integrasi |
| 8 | Memilih foto | Image picker dari galeri |

### 4.2 Implementasi Fitur

Aplikasi berhasil dijalankan menggunakan Flutter pada browser Google Chrome. Halaman utama menampilkan daftar pengaduan yang tersedia.

Formulir pengaduan dapat digunakan untuk memasukkan kategori, lokasi, dan deskripsi. Apabila kolom wajib belum diisi, aplikasi menampilkan validasi dan pengiriman tidak dilanjutkan. Setelah data diisi dengan benar, aplikasi menampilkan halaman konfirmasi.

Halaman REST API dapat menampilkan data dari JSONPlaceholder. Halaman integrasi data menampilkan gabungan informasi pengguna dan data pengaduan. Fitur pemilihan foto dari galeri juga dapat digunakan dan gambar yang dipilih ditampilkan pada formulir.

### 4.3 Hasil Pengujian

Pengujian dilakukan melalui `flutter pub get`, `flutter analyze`, `flutter test`, dan menjalankan aplikasi menggunakan Chrome.

| No. | Skenario Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| 1 | Menjalankan aplikasi | Aplikasi terbuka | Aplikasi berjalan di Chrome | Berhasil |
| 2 | Membuka halaman utama | Daftar pengaduan tampil | Daftar pengaduan tampil | Berhasil |
| 3 | Membuka formulir | Formulir tampil | Formulir dapat dibuka | Berhasil |
| 4 | Mengirim formulir kosong | Validasi muncul | Validasi muncul | Berhasil |
| 5 | Mengirim formulir valid | Halaman konfirmasi tampil | Halaman konfirmasi tampil | Berhasil |
| 6 | Membuka halaman REST API | Data API tampil | Data JSONPlaceholder tampil | Berhasil |
| 7 | Membuka halaman integrasi | Data gabungan tampil | Data pengguna dan pengaduan tampil | Berhasil |
| 8 | Memilih foto dari galeri | Foto terpilih ditampilkan | Foto tampil pada formulir | Berhasil |
| 9 | Menjalankan flutter test | Seluruh pengujian lulus | 7 pengujian lulus | Berhasil |
| 10 | Menjalankan flutter analyze | Tidak ada error | Tidak ada error; terdapat 7 info penamaan file | Berhasil dengan catatan |

Bukti pengujian dilampirkan pada folder `bukti-pengujian`.

## 5. Pembahasan

Berdasarkan hasil implementasi dan pengujian, fitur utama SI-FASKAM telah berjalan sesuai kebutuhan yang direncanakan. Penggunaan Flutter memudahkan pembuatan antarmuka, sedangkan pemisahan model dan service membantu pengelolaan kode.

Integrasi REST API memberikan pengalaman dalam mengambil dan mengolah data dari layanan eksternal. Penggunaan Future.wait memungkinkan pengambilan data pengguna dan pengaduan dilakukan secara bersamaan.

Meskipun demikian, aplikasi masih memiliki keterbatasan. Data pengaduan utama belum disimpan secara permanen sehingga dapat hilang ketika aplikasi dimulai ulang. Pengujian juga baru dilakukan melalui browser Chrome. Pengujian pada perangkat Android, kamera, dan kondisi API offline belum dilakukan.

## 6. Kesimpulan

SI-FASKAM berhasil dikembangkan sebagai aplikasi pengaduan fasilitas kampus menggunakan Flutter. Aplikasi telah menerapkan pengelolaan state, navigasi, CRUD, validasi formulir, integrasi REST API, serta pemilihan foto dari galeri.

Melalui project ini, saya memperoleh pengalaman dalam mengembangkan aplikasi Flutter secara terstruktur, mengelola data, menghubungkan aplikasi dengan REST API, dan melakukan pengujian.

Project ini mendukung pencapaian CPMK-5 melalui penerapan konsep dan teknologi pemrograman aplikasi bergerak dalam pengembangan aplikasi yang dapat dijalankan dan diuji.

Pengembangan selanjutnya dapat dilakukan dengan menambahkan penyimpanan database permanen, autentikasi pengguna, serta pengujian pada perangkat Android.

### Pernyataan Penggunaan AI

Saya menggunakan ChatGPT sebagai alat bantu untuk memahami materi, meninjau dokumentasi, menyusun laporan, dan membantu proses pemecahan masalah selama pengembangan. Implementasi, pemeriksaan aplikasi, dan pengujian dilakukan serta diverifikasi berdasarkan hasil pekerjaan saya sendiri.
