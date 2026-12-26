# Pemetaan Kebutuhan dan Implementasi SI-FASKAM

## 1. Tujuan Dokumen

Dokumen ini menjelaskan hubungan antara kebutuhan aplikasi SI-FASKAM, fitur yang tersedia, dan bagian implementasi pada project Flutter.

## 2. Pemetaan Kebutuhan Fungsional

| ID | Kebutuhan | Implementasi | Status |
|---|---|---|---|
| KF-01 | Pengguna dapat melihat halaman utama. | Halaman utama pada `main.dart`. | Tersedia |
| KF-02 | Pengguna dapat membuat pengaduan. | Form pengaduan dan proses pengiriman. | Tersedia |
| KF-03 | Sistem memvalidasi data pengaduan. | Validasi pada form sebelum pengiriman. | Tersedia |
| KF-04 | Pengguna dapat melihat detail pengaduan. | Halaman detail pengaduan. | Tersedia |
| KF-05 | Pengguna dapat mengubah dan menghapus pengaduan. | Fitur pengelolaan data pengaduan. | Tersedia |
| KF-06 | Pengguna dapat mengambil foto dari galeri. | `image_picker` melalui `foto-service.dart`. | Tersedia |
| KF-07 | Aplikasi dapat mengambil data melalui REST API. | `service-api.dart` dan `halaman-api.dart`. | Tersedia |
| KF-08 | Aplikasi dapat menggabungkan data pengguna dan pengaduan dari API. | `service-integrasi.dart`. | Tersedia |

## 3. Pemetaan Kebutuhan Nonfungsional

| ID | Kebutuhan | Implementasi atau Keterangan |
|---|---|---|
| KNF-01 | Aplikasi mudah dijalankan. | Dapat dijalankan melalui Flutter pada Chrome. |
| KNF-02 | Proses pengambilan data API dilakukan secara asinkron. | Menggunakan `Future` dan `Future.wait`. |
| KNF-03 | Pengguna mendapatkan informasi saat data dimuat atau terjadi kesalahan. | Halaman API dan integrasi menggunakan penanganan kondisi proses data. |
| KNF-04 | Kode memiliki pemisahan tanggung jawab. | Model, service, dan halaman aplikasi dipisahkan. |
| KNF-05 | Aplikasi dapat digunakan tanpa akun. | Tidak terdapat proses login pada aplikasi yang diuji. |


## 4. Gambaran Arsitektur Aplikasi

Aplikasi SI-FASKAM menggunakan Flutter dengan pembagian bagian utama:

- Halaman (UI): menampilkan halaman utama, form, detail, REST API, dan integrasi data.
- Model: mengatur bentuk data pengaduan, pengguna, dan data ringkasan.
- Service: menangani komunikasi dengan API dan pemilihan foto.
- Sumber data: data pengaduan aplikasi dan layanan API JSONPlaceholder.

Alur sederhana aplikasi:

Pengguna
  |
  v
Halaman Flutter (UI)
  |
  +--> Model Data
  |
  +--> Service
         |
         +--> REST API JSONPlaceholder
         |
         +--> Galeri Foto

## 5. Keputusan Teknis

| No. | Keputusan | Alasan |
|---|---|---|
| 1 | Menggunakan Flutter. | Memudahkan pengembangan aplikasi dengan satu basis kode. |
| 2 | Memisahkan model, halaman, dan service. | Membuat kode lebih terstruktur dan mudah dikelola. |
| 3 | Menggunakan package `http`. | Membantu aplikasi melakukan komunikasi dengan REST API. |
| 4 | Menggunakan `Future.wait` pada service integrasi. | Mengambil data pengguna dan pengaduan secara bersamaan. |
| 5 | Menggunakan JSONPlaceholder. | Menyediakan data demonstrasi untuk latihan REST API dan integrasi. |
| 6 | Menggunakan `image_picker`. | Memungkinkan pengguna memilih foto dari galeri. |
| 7 | Data pengaduan utama masih menggunakan memori aplikasi. | Implementasi saat ini belum menggunakan penyimpanan permanen. |

