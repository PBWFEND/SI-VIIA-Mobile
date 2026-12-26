# Quiz Pertemuan 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 10  
**CPMK:** CPMK-3  

## Soal 1 — Integrasi Data

Integrasi data adalah proses menggabungkan data dari dua atau lebih sumber agar saling berhubungan dan menghasilkan informasi yang lebih lengkap.

Contohnya pada aplikasi SI-FASKAM, aplikasi mengambil data pengguna dari endpoint `/users` dan data pengajuan dari endpoint `/posts`. Kedua data tersebut digabungkan agar informasi pengajuan dapat menampilkan nama dan email pengguna.

Identifier yang digunakan adalah `userId` pada data pengajuan yang dihubungkan dengan `id` pada data pengguna.

## Soal 2 — Future.wait

`Future.wait` digunakan ketika aplikasi mengambil data dari beberapa endpoint yang tidak saling bergantung. Dengan menggunakan `Future.wait`, beberapa request dapat dijalankan secara bersamaan sehingga proses pengambilan data menjadi lebih efisien.

Pada project SI-FASKAM, `Future.wait` digunakan untuk mengambil data pengguna dan data pengajuan secara bersamaan karena kedua endpoint dapat diakses secara terpisah.

Request harus dijalankan secara berurutan apabila request berikutnya membutuhkan hasil dari request sebelumnya. Contohnya, aplikasi harus mengambil ID pengguna terlebih dahulu sebelum menggunakan ID tersebut untuk mengambil data pengajuan.

## Soal 3 — Model dan fromJson

Model `DataPengajuan` memiliki beberapa field, yaitu:

- `id`: sebagai identitas pengajuan.
- `userId`: sebagai penghubung antara data pengajuan dan data pengguna.
- `judul`: untuk menyimpan judul pengajuan.
- `deskripsi`: untuk menyimpan isi atau deskripsi pengajuan.
- `status`: untuk menyimpan status pengajuan dengan nilai awal Menunggu.

Method `fromJson` digunakan untuk mengubah response JSON dari API menjadi objek Dart. Jika terdapat field yang tidak tersedia atau bernilai null, program akan memberikan nilai default agar data tetap dapat diproses.

Contohnya, jika field `title` tidak tersedia, maka nilainya akan diisi dengan "Tanpa Judul". Dengan cara ini, aplikasi dapat mengurangi risiko kesalahan akibat data yang tidak lengkap.

## Soal 4 — Service Layer

Service layer bertanggung jawab untuk mengelola komunikasi dengan API, seperti mengirim request HTTP, menerima response, memeriksa status response, mengubah JSON menjadi model, dan menggabungkan data dari beberapa endpoint.

Sedangkan widget bertanggung jawab untuk menampilkan data kepada pengguna, seperti daftar pengajuan, indikator loading, pesan error, dan tombol coba lagi.

Penggabungan data sebaiknya tidak ditulis langsung di dalam widget karena dapat membuat kode terlalu panjang dan sulit dipahami. Dengan memisahkan service layer dan widget, kode menjadi lebih rapi, mudah diperbaiki, dan mudah dikembangkan.

Pada project SI-FASKAM, proses penggabungan data dilakukan di `ServiceIntegrasi`, sedangkan hasilnya ditampilkan melalui halaman `HalamanIntegrasi`.

## Soal 5 — Status Halaman

Halaman integrasi data perlu menangani empat kondisi utama, yaitu:

1. **Loading:** ditampilkan ketika aplikasi sedang mengambil data dari API.
2. **Success:** ditampilkan ketika data berhasil diterima dan tersedia untuk ditampilkan.
3. **Empty:** ditampilkan ketika request berhasil, tetapi tidak ada data yang diterima.
4. **Error:** ditampilkan ketika terjadi kegagalan, seperti koneksi internet bermasalah, request timeout, atau server memberikan response yang tidak sesuai.

Kondisi data kosong perlu dibedakan dari kondisi error karena keduanya memiliki arti yang berbeda. Data kosong berarti proses pengambilan data berhasil, tetapi tidak ada data yang tersedia. Sedangkan error berarti aplikasi gagal mengambil atau memproses data.

Dengan membedakan kedua kondisi tersebut, pengguna dapat memahami keadaan aplikasi dan mengetahui tindakan yang perlu dilakukan.