# Tugas 11 — Fitur Perangkat Sesuai Kebutuhan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  

## 1. Deskripsi Proyek

Aplikasi Penjualan Warung merupakan aplikasi berbasis Flutter yang digunakan untuk mengelola data barang dan memantau kondisi stok pada sebuah warung.

Aplikasi ini dikembangkan dari aplikasi pengelolaan barang yang telah dibuat sebelumnya. Pada Tugas 11, aplikasi dilengkapi dengan fitur pemilihan foto produk melalui galeri perangkat menggunakan package `image_picker`.

Penambahan fitur tersebut bertujuan agar pengguna dapat memberikan gambar pada setiap barang sehingga informasi produk lebih mudah dikenali.

## 2. Fitur Aplikasi

Aplikasi memiliki beberapa fitur utama:

1. **Tambah Barang (Create):** Menambahkan data barang berupa nama, kategori, harga, stok, dan foto produk.
2. **Tampilkan Barang (Read):** Menampilkan daftar barang beserta informasi dan foto produk.
3. **Edit Barang (Update):** Mengubah informasi barang yang sudah tersedia, termasuk foto produk.
4. **Hapus Barang (Delete):** Menghapus barang melalui konfirmasi pengguna.
5. **Pilih Foto Produk:** Mengambil gambar dari galeri perangkat menggunakan fitur pemilihan gambar.
6. **Status Stok:** Menampilkan status barang berdasarkan jumlah stok, yaitu Tersedia, Stok Menipis, dan Habis.

## 3. Teknologi dan Package

| Teknologi | Fungsi |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| `image_picker` | Mengakses fitur pemilihan gambar dari galeri |
| `Uint8List` | Menampung data gambar dalam bentuk byte |
| `Image.memory()` | Menampilkan gambar dari data byte |

## 4. Implementasi Fitur Perangkat

Fitur perangkat yang diterapkan adalah pemilihan foto produk dari galeri.

Implementasi menggunakan package `image_picker` melalui class `FotoProdukService`. Proses pemilihan gambar dilakukan dengan memanggil method `pickImage()` menggunakan sumber `ImageSource.gallery`.

Gambar yang dipilih kemudian dibaca menggunakan `readAsBytes()` dan disimpan sementara dalam variabel bertipe `Uint8List`.

Data gambar tersebut digunakan untuk menampilkan pratinjau foto pada formulir barang dan gambar produk pada daftar barang menggunakan widget `Image.memory()`.

Apabila pengguna membatalkan pemilihan gambar, aplikasi tidak mengganti foto yang sudah tersedia.

## 5. Struktur Program

```text
230660221127-AmeliaOktaviani/
├── lib/
│   ├── main.dart
│   └── services/
│       └── foto_produk_service.dart
├── pubspec.yaml
├── pubspec.lock
├── README.md
├── diagram-integrasi.md
└── refleksi.md
```

Penjelasan file:

- `main.dart`: Berisi model Barang, tampilan dashboard, proses CRUD, formulir barang, dan penampilan foto produk.
- `foto_produk_service.dart`: Menangani proses pemilihan gambar dari galeri dan pembacaan data gambar.
- `pubspec.yaml`: Berisi konfigurasi proyek dan dependensi package.

## 6. Cara Menjalankan Aplikasi

Pastikan Flutter sudah terpasang dan proyek telah memiliki konfigurasi platform web.

Jalankan perintah berikut dari terminal pada folder proyek:

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

## 7. Pengujian Aplikasi

Pengujian dilakukan secara langsung melalui Google Chrome.

Berdasarkan pengujian yang telah dilakukan, hasilnya adalah:

| No. | Fitur yang Diuji | Hasil |
|---|---|---|
| 1 | Menampilkan daftar barang | Berhasil |
| 2 | Menambahkan barang | Berhasil |
| 3 | Memilih foto dari galeri | Berhasil |
| 4 | Menampilkan foto produk | Berhasil |
| 5 | Mengedit informasi barang | Berhasil |
| 6 | Menghapus barang | Berhasil |
| 7 | Analisis kode menggunakan `flutter analyze` | Tidak ditemukan masalah |

## 8. Keterbatasan Aplikasi

Data barang dan foto produk masih dikelola menggunakan list dan variabel sementara di dalam aplikasi. Oleh karena itu, data belum disimpan secara permanen menggunakan database atau penyimpanan lokal.

Fitur pemilihan gambar pada proyek ini berfokus pada pengambilan gambar dari galeri dan menampilkan hasilnya pada aplikasi.

## 9. Kesimpulan

Melalui Tugas 11, aplikasi Penjualan Warung berhasil dikembangkan dengan penambahan fitur perangkat berupa pemilihan foto produk dari galeri.

Aplikasi dapat menjalankan fungsi tambah, tampil, edit, dan hapus barang serta menampilkan foto produk yang dipilih pengguna. Pengembangan ini memberikan pemahaman mengenai penggunaan package `image_picker`, pengolahan data gambar menggunakan `Uint8List`, dan penampilan gambar menggunakan `Image.memory()`.

Hasil pemeriksaan menggunakan `flutter analyze` menunjukkan bahwa tidak ditemukan masalah analisis pada kode aplikasi.