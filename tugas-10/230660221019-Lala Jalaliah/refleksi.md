# Refleksi Tugas 10 — Integrasi Data dan Proses Bisnis

Pada tugas ini, saya mempelajari cara mengambil data dari dua endpoint API dan menggabungkannya menjadi satu informasi yang dapat ditampilkan pada aplikasi Flutter.

Bagian yang cukup menantang adalah memahami hubungan antara data pengguna dan data surat. Kedua endpoint memiliki struktur data yang berbeda, sehingga perlu dicocokkan menggunakan identifier, yaitu `users.id` dan `posts.userId`.

Saya menggunakan `Future.wait()` agar kedua request dapat berjalan secara bersamaan karena tidak saling bergantung. Saya juga mempelajari penggunaan model Dart untuk mengubah data JSON menjadi objek, sehingga proses pengolahan data menjadi lebih terstruktur dan tidak dilakukan langsung di widget.

Untuk menangani berbagai kondisi, aplikasi menyediakan tampilan loading, data berhasil dimuat, data kosong, dan error. Jika request gagal, pengguna dapat mengambil data kembali melalui tombol Coba Lagi atau tombol muat ulang.

Melalui tugas ini, saya memahami bahwa integrasi data tidak hanya melibatkan proses pengambilan data dari API, tetapi juga pemeriksaan response, pencocokan data berdasarkan identifier, dan penanganan kemungkinan kesalahan.

Saya juga belajar memisahkan model, service, dan tampilan agar kode lebih mudah dibaca, dipahami, serta dikembangkan.

## Deklarasi Penggunaan AI

Dalam pengerjaan Tugas 10 ini, saya menggunakan AI sebagai alat bantu untuk memahami konsep integrasi data, penggunaan REST API, pemetaan JSON ke model Dart, serta penggabungan data dari dua endpoint.

AI juga membantu dalam memeriksa dan memperbaiki kode serta menyusun dokumentasi tugas. Saya tetap mempelajari dan memeriksa kembali kode yang digunakan agar memahami proses kerja aplikasi yang dibuat.