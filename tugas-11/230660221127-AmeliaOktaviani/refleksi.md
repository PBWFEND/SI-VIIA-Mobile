# Refleksi Pengerjaan Tugas 11
## Fitur Perangkat Sesuai Kebutuhan

### 1. Tujuan Pengerjaan

Pada Tugas 11, saya mengembangkan aplikasi Penjualan Warung menggunakan Flutter. Aplikasi ini merupakan pengembangan dari aplikasi CRUD lokal pada tugas sebelumnya dengan penambahan fitur pemilihan foto produk.

Tujuan pengembangan ini adalah memahami cara memanfaatkan fitur perangkat untuk mendukung kebutuhan aplikasi, khususnya dalam memilih dan menampilkan gambar produk.

### 2. Fitur yang Dikembangkan

Fitur yang berhasil dikembangkan meliputi:

1. Menampilkan daftar barang.
2. Menambahkan barang baru.
3. Mengubah informasi barang.
4. Menghapus barang melalui konfirmasi.
5. Memilih foto produk melalui galeri atau pemilih file.
6. Menampilkan foto produk pada daftar barang dan formulir.

### 3. Teknologi yang Digunakan

Dalam pengerjaan aplikasi, saya menggunakan beberapa komponen berikut:

- **Flutter:** framework untuk membangun antarmuka aplikasi.
- **Dart:** bahasa pemrograman yang digunakan.
- **image_picker:** package untuk memilih gambar.
- **ImagePicker:** komponen yang digunakan untuk membuka pemilih gambar.
- **Uint8List:** tipe data untuk menampung gambar dalam bentuk byte.
- **Image.memory():** widget untuk menampilkan gambar dari data byte.
- **setState():** mekanisme untuk memperbarui tampilan setelah data berubah.

### 4. Hasil Pengujian

Pengujian dilakukan melalui Google Chrome. Berdasarkan pengujian yang telah dilakukan, fitur-fitur berikut dapat berjalan:

| No. | Fitur | Hasil |
|---|---|---|
| 1 | Menampilkan daftar barang | Berhasil |
| 2 | Menambahkan barang | Berhasil |
| 3 | Memilih foto produk | Berhasil |
| 4 | Menampilkan foto produk | Berhasil |
| 5 | Mengedit barang | Berhasil |
| 6 | Menghapus barang | Berhasil |

Selain pengujian fungsi, pemeriksaan kode menggunakan perintah `flutter analyze` juga telah dilakukan dan menghasilkan keterangan `No issues found!`.

### 5. Kendala dan Pembelajaran

Salah satu hal yang perlu diperhatikan dalam pengembangan fitur foto adalah proses membaca gambar agar dapat ditampilkan pada aplikasi. Gambar yang dipilih tidak langsung ditampilkan sebagai teks atau nama file, tetapi perlu dibaca menjadi data byte menggunakan `readAsBytes()`.

Data tersebut kemudian ditampung menggunakan `Uint8List` dan ditampilkan melalui `Image.memory()`.

Dari proses ini, saya memahami bahwa penggunaan fitur perangkat perlu disesuaikan dengan kebutuhan aplikasi. Pada aplikasi Penjualan Warung, pemilihan foto membantu pengguna mengenali barang yang dikelola.

### 6. Keterbatasan Aplikasi

Pada implementasi saat ini, data barang dan foto produk masih disimpan sementara di dalam memori aplikasi. Aplikasi belum menggunakan database atau penyimpanan permanen. Dengan demikian, data dapat kembali ke kondisi awal ketika aplikasi dijalankan ulang.

### 7. Kesimpulan

Melalui Tugas 11, saya memperoleh pemahaman mengenai penerapan fitur perangkat pada aplikasi Flutter. Saya dapat mengembangkan aplikasi CRUD lokal dengan menambahkan fitur pemilihan dan penampilan foto produk.

Pengerjaan ini juga membantu saya memahami penggunaan package `image_picker`, pengolahan data gambar menggunakan `Uint8List`, serta pembaruan tampilan aplikasi menggunakan `setState()`.