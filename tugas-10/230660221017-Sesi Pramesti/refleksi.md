# Refleksi Tugas 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

**Nama:** Sesi Prasmesti  
**NIM:** 230660221017  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak

## 1. Kesulitan yang Dihadapi

Kesulitan yang saya hadapi saat mengerjakan tugas ini adalah memahami cara mengambil data dari dua endpoint API yang berbeda, kemudian menggabungkannya menjadi satu informasi. Saya juga mengalami beberapa kendala dalam penyesuaian nama file model dan import pada project Flutter.

Selain itu, saya perlu memahami cara menggunakan `Future.wait` agar pengambilan data pengguna dan data pengajuan dapat dilakukan secara bersamaan.

## 2. Cara Menangani Data Kosong dan Error

Untuk menangani data kosong, aplikasi menampilkan pesan bahwa data belum tersedia. Sedangkan ketika terjadi error, aplikasi menampilkan pesan kesalahan dan menyediakan tombol coba lagi.

Saya juga menggunakan try-catch, pengecekan status response, dan timeout pada service agar aplikasi dapat menangani kegagalan komunikasi dengan API dengan lebih baik.

## 3. Pemisahan Service dan Widget

Menurut saya, pemisahan service layer dan widget sangat penting karena keduanya memiliki tugas yang berbeda.

Service digunakan untuk mengatur proses pengambilan, pengolahan, dan penggabungan data dari API. Sedangkan widget digunakan untuk menampilkan hasil data kepada pengguna.

Dengan pemisahan tersebut, kode menjadi lebih terstruktur, mudah dibaca, dan lebih mudah diperbaiki ketika terjadi kesalahan.

## 4. Hal yang Dipelajari

Dari tugas ini, saya mendapatkan pemahaman mengenai penggunaan REST API pada Flutter, proses parsing JSON menggunakan `fromJson`, penggunaan identifier untuk menghubungkan data, serta penerapan `Future.wait` untuk menjalankan beberapa request secara bersamaan.

Saya juga belajar bahwa aplikasi perlu menangani kondisi loading, success, empty, dan error agar pengguna mendapatkan informasi yang jelas.

## 5. Penggunaan AI

Dalam pengerjaan tugas ini, saya menggunakan AI sebagai alat bantu untuk memahami konsep integrasi REST API, membantu menyusun kode program, dan mencari solusi ketika terjadi error pada project Flutter.

Namun, saya tetap memeriksa dan menjalankan kode secara langsung untuk memastikan aplikasi dapat berjalan sesuai kebutuhan tugas.

## 6. Kesimpulan Refleksi

Secara keseluruhan, tugas ini memberikan pengalaman baru bagi saya dalam mengintegrasikan beberapa sumber data ke dalam aplikasi mobile. Saya menjadi lebih memahami bahwa proses integrasi data tidak hanya mengambil data dari API, tetapi juga perlu mengolah, menghubungkan, dan menampilkan data dengan benar.