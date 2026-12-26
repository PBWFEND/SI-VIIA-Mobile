# Tugas 12 - Validasi dan Keamanan Praktis

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  

## 1. Deskripsi Proyek

Aplikasi Penjualan Warung merupakan aplikasi Flutter untuk mengelola data barang. Aplikasi menyediakan fitur menampilkan daftar barang, menambahkan barang, mengedit barang, menghapus barang, dan memilih foto produk.

Pada Tugas 12, aplikasi dikembangkan dengan penambahan validasi input dan penanganan kesalahan untuk meningkatkan kualitas serta keamanan pengolahan data.

## 2. Fitur Aplikasi

- Menampilkan daftar barang.
- Menambahkan data barang.
- Mengedit data barang.
- Menghapus data barang.
- Memilih dan menampilkan foto produk.
- Memvalidasi nama barang dan kategori.
- Memvalidasi harga agar lebih dari 0.
- Memvalidasi stok agar tidak negatif.
- Membatasi panjang nama dan kategori.
- Menangani kesalahan pemilihan foto dengan pesan yang aman.

## 3. Teknologi dan Dependensi

- Flutter SDK.
- Dart.
- Material Design.
- image_picker untuk pemilihan foto produk.
- flutter/services.dart untuk input formatter dan kebutuhan layanan Flutter.

## 4. Cara Menjalankan Aplikasi

Pastikan Flutter sudah terpasang pada komputer.

Buka terminal pada folder proyek, kemudian jalankan:

```bash
flutter pub get
```

Untuk menjalankan aplikasi melalui browser Chrome:

```bash
flutter run -d chrome
```

Untuk memeriksa kode:

```bash
flutter analyze
```

## 5. Validasi Input

Validasi diterapkan pada beberapa kolom formulir:

- Nama barang wajib diisi dan maksimal 100 karakter.
- Kategori wajib diisi dan maksimal 50 karakter.
- Harga wajib diisi dan harus lebih dari 0.
- Stok wajib diisi dan minimal 0.
- Input harga dan stok dibatasi agar hanya menerima angka.

## 6. Penerapan Keamanan

Aplikasi menerapkan pemeriksaan input pada sisi klien menggunakan fitur Form dan validator Flutter.

Kesalahan pemilihan foto ditangani dengan pesan umum agar detail kesalahan internal tidak ditampilkan kepada pengguna.

Pemilihan foto dilakukan setelah pengguna menekan tombol Pilih Foto Produk, bukan langsung saat aplikasi dibuka.

## 7. Batasan Keamanan

- Aplikasi belum menggunakan backend atau API.
- Validasi saat ini hanya dilakukan pada sisi klien.
- Belum terdapat validasi sisi server.
- Aplikasi belum menggunakan autentikasi atau token.
- Belum diperlukan penyimpanan token karena fitur login belum tersedia.
- Aplikasi belum melakukan komunikasi jaringan sehingga penggunaan HTTPS belum diterapkan.
- Data barang dan foto disimpan sementara di memori aplikasi. Perubahan data dapat hilang ketika aplikasi dimulai ulang.
- Pemeriksaan jenis dan ukuran file foto di sisi server belum tersedia.

## 8. Hasil Pengujian

Pengujian dilakukan melalui Chrome dan menunjukkan bahwa validasi kolom wajib berjalan, harga 0 ditolak, stok 0 diterima, serta fitur tambah, pilih foto, edit, dan hapus barang berhasil digunakan.

## 9. Pernyataan Penggunaan AI

ChatGPT digunakan sebagai alat bantu dalam memahami materi, menyusun dan meninjau kode, serta membantu penyusunan dokumentasi. Kode dan hasil pengujian diperiksa serta dijalankan kembali oleh penulis.

## 10. Penutup

Pengembangan Tugas 12 berfokus pada penerapan validasi input dan penanganan kesalahan pada aplikasi Penjualan Warung. Pengembangan selanjutnya dapat mencakup backend, validasi sisi server, autentikasi, dan penyimpanan data secara permanen.
