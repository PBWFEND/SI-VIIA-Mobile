# Quiz Pertemuan 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 10  
**CPMK:** CPMK-3  
**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA

## Soal 1 — Integrasi Data

Integrasi data pada aplikasi mobile merupakan proses menggabungkan data yang berasal dari beberapa sumber atau endpoint API agar dapat ditampilkan sebagai informasi yang saling berkaitan dan mudah dipahami oleh pengguna.

Pada project Tugas 10, integrasi dilakukan dengan mengambil data pengguna dari endpoint `/users` dan data pengajuan dari endpoint `/posts`. Data tersebut kemudian digabungkan agar setiap pengajuan dapat menampilkan nama pengguna yang mengajukannya.

Identifier yang digunakan untuk menghubungkan kedua data tersebut adalah `id` pada data pengguna dengan `userId` pada data pengajuan. Dengan demikian, informasi pengajuan dapat ditampilkan bersama nama pemohonnya.

## Soal 2 — Future.wait

`Future.wait` digunakan ketika beberapa request API tidak saling bergantung sehingga dapat dijalankan secara bersamaan. Penggunaan ini dapat menghemat waktu dibandingkan menjalankan request satu per satu secara berurutan.

Pada project Tugas 10, request data pengguna dan data pengajuan menggunakan `Future.wait` karena kedua endpoint dapat diakses secara independen. Setelah keduanya selesai, data kemudian digabungkan berdasarkan identifier.

Request perlu dijalankan secara berurutan apabila request berikutnya membutuhkan hasil dari request sebelumnya. Contohnya, ketika aplikasi harus mengambil ID pengguna terlebih dahulu, kemudian menggunakan ID tersebut untuk meminta detail pengajuan milik pengguna yang dipilih.

## Soal 3 — Model dan fromJson

Model `DataPengajuan` membutuhkan field `id`, `userId`, `judul`, dan `deskripsi`.

Field `userId` berfungsi sebagai identifier yang menghubungkan data pengajuan dengan data pengguna, sedangkan `id` digunakan sebagai identitas pengajuan.

Method `fromJson` digunakan untuk mengubah response JSON menjadi objek Dart. Apabila terdapat field yang tidak tersedia atau bernilai null, model memberikan nilai default agar proses pengolahan data tidak langsung mengalami error.

Pada project ini, nilai default yang digunakan yaitu `0` untuk identifier dan string kosong untuk judul serta deskripsi.

## Soal 4 — Service Layer

Service layer bertanggung jawab menangani proses pengambilan data dari API, pemeriksaan status response, parsing JSON, penanganan error, serta penggabungan data dari beberapa endpoint.

Widget bertanggung jawab terhadap tampilan aplikasi, seperti menampilkan loading, daftar data, pesan error, kondisi data kosong, dan tombol untuk melakukan pemuatan ulang.

Penggabungan data sebaiknya tidak ditulis langsung di widget karena dapat membuat kode tampilan menjadi kompleks, sulit dibaca, sulit dipelihara, dan sulit diuji. Pemisahan service dan widget membuat kode lebih terstruktur serta memudahkan pengembangan aplikasi.

Pada project Tugas 10, proses integrasi dilakukan di `IntegrasiService`, sedangkan `main.dart` berfungsi menampilkan hasil integrasi kepada pengguna.

## Soal 5 — Status Halaman

Halaman integrasi data perlu menangani beberapa state, yaitu:

1. **Loading**, ketika aplikasi sedang mengambil data dari API.
2. **Success**, ketika data berhasil diperoleh dan tersedia untuk ditampilkan.
3. **Empty**, ketika request berhasil tetapi tidak terdapat data yang dapat ditampilkan.
4. **Error**, ketika request gagal, misalnya karena koneksi internet bermasalah atau server tidak dapat diakses.

Kondisi data kosong perlu dibedakan dari kondisi error karena keduanya memiliki penyebab dan penanganan yang berbeda.

Data kosong menunjukkan bahwa proses request berhasil, tetapi tidak ada data yang tersedia. Sementara itu, error menunjukkan bahwa proses pengambilan data mengalami kegagalan.

Dengan membedakan kedua kondisi tersebut, aplikasi dapat memberikan informasi yang lebih jelas kepada pengguna. Pada kondisi kosong, pengguna dapat mencoba memuat ulang data, sedangkan pada kondisi error pengguna dapat mencoba kembali request setelah memastikan koneksi atau layanan API tersedia.

Pada project Tugas 10, kedua kondisi tersebut ditampilkan menggunakan pesan dan tombol yang sesuai, sehingga pengguna dapat memahami kondisi aplikasi dengan lebih baik.
    