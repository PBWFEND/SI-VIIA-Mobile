# Quiz Pertemuan 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 10  
**CPMK:** CPMK-3  

**Nama:** Lala Jalaliah  
**NIM:** 230660221019  

## Soal 1 — Integrasi Data

Integrasi data adalah proses menggabungkan data dari beberapa sumber agar menjadi informasi yang saling berhubungan dan dapat digunakan dalam satu aplikasi.

Contohnya pada aplikasi Pengelolaan Surat Masuk UKM, data pengguna dan data surat diambil dari dua endpoint berbeda, yaitu `/users` dan `/posts`. Data tersebut digabungkan agar setiap surat menampilkan nama pengguna yang terkait.

Identifier yang digunakan adalah `users.id` dan `posts.userId`, dengan hubungan `users.id == posts.userId`.

## Soal 2 — Future.wait

`Future.wait` digunakan ketika beberapa request ke endpoint berbeda dapat dijalankan secara bersamaan karena tidak saling bergantung.

Pada Tugas 10, request data pengguna dan data surat dapat dijalankan bersamaan menggunakan `Future.wait`. Cara ini lebih efisien karena aplikasi tidak perlu menunggu satu request selesai sebelum menjalankan request lainnya.

Request harus dijalankan secara berurutan apabila request kedua membutuhkan hasil dari request pertama. Contohnya, jika endpoint surat membutuhkan `userId` yang diperoleh dari request pengguna, maka data pengguna harus diambil terlebih dahulu.

## Soal 3 — Model dan fromJson

Model `DataPengajuan` membutuhkan field yang dapat menghubungkan data pengguna dan pengajuan, yaitu:

- `id`: identifier pengajuan.
- `userId`: identifier pengguna yang mengajukan.
- `judul`: judul pengajuan.
- `isi`: isi atau keterangan pengajuan.
- `status`: status pengajuan.

Method `fromJson` digunakan untuk mengubah data JSON dari API menjadi objek Dart. Jika field tidak tersedia pada response, `fromJson` dapat memberikan nilai default menggunakan operator `??`.

Contohnya:

```dart
status: json['status'] as String? ?? 'Belum diperiksa',
```

Jika field `status` tidak tersedia atau bernilai null, maka status akan diisi dengan `'Belum diperiksa'` agar aplikasi tetap dapat menampilkan data.

## Soal 4 — Service Layer

Service layer bertanggung jawab untuk melakukan request API, memeriksa status response, menangani error, mengubah JSON menjadi model Dart, dan menggabungkan data dari beberapa endpoint.

Widget bertanggung jawab untuk menampilkan data kepada pengguna, seperti daftar surat, indikator loading, pesan error, dan tombol untuk mencoba kembali.

Penggabungan data sebaiknya tidak ditulis langsung di widget karena dapat membuat kode terlalu panjang dan sulit dipahami. Dengan service layer, kode menjadi lebih terstruktur, mudah diuji, dan dapat digunakan kembali.

## Soal 5 — Status Halaman

State yang perlu ditangani pada halaman integrasi data adalah:

1. **Loading** — ketika aplikasi sedang mengambil data dari API.
2. **Success** — ketika data berhasil diambil dan tersedia untuk ditampilkan.
3. **Empty** — ketika request berhasil, tetapi tidak ada data yang diterima.
4. **Error** — ketika request gagal, misalnya karena koneksi internet bermasalah atau server memberikan response error.
5. **Retry** — tindakan untuk mengulangi request setelah terjadi error.

Data kosong perlu dibedakan dari error karena data kosong bukan berarti request gagal. Data kosong menunjukkan bahwa API berhasil diakses, tetapi tidak memiliki data yang dapat ditampilkan. Sedangkan error menunjukkan bahwa proses pengambilan atau pengolahan data mengalami kegagalan.

## Pernyataan Penggunaan AI

Saya menggunakan AI sebagai alat bantu untuk memahami materi integrasi data, menyusun jawaban, dan memperbaiki penjelasan. Saya mempelajari kembali jawaban serta menyesuaikannya dengan project yang dikembangkan.
