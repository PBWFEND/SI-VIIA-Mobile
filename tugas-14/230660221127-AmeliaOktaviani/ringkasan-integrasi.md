# Ringkasan Integrasi Project

**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  
**Project:** Aplikasi Penjualan Warung

## 1. Deskripsi Project

Aplikasi Penjualan Warung merupakan aplikasi berbasis Flutter yang dikembangkan secara bertahap dari Tugas 1 sampai Tugas 14. Pada tahap ini, fitur pengelolaan barang dirangkum dalam satu alur penggunaan yang saling terhubung.

## 2. Fitur yang Terintegrasi

1. Menampilkan dashboard dan daftar barang.
2. Menambahkan barang melalui formulir.
3. Mengubah data barang yang sudah tersimpan dalam daftar.
4. Menghapus barang dengan konfirmasi.
5. Memvalidasi nama, kategori, harga, dan stok.
6. Memilih dan menghapus foto produk.
7. Menampilkan status stok berdasarkan jumlah persediaan.

## 3. Model Data

Aplikasi menggunakan model `Barang` sebagai model data bersama. Model ini memuat ID, nama, kategori, harga, stok, batas stok minimum, dan foto produk.

ID barang digunakan sebagai identitas untuk mengenali data ketika proses pengubahan dan penghapusan dilakukan. Penggunaan model yang sama membantu menjaga konsistensi data pada fitur-fitur aplikasi.

## 4. Alur Integrasi

```text
Dashboard
    |
    v
Daftar Barang
    |
    +----> Tambah Barang
    |          |
    |          v
    |      Formulir Barang
    |          |
    |          v
    |       Validasi
    |          |
    |          v
    |        Simpan
    |
    +----> Ubah Barang
    |          |
    |          v
    |      Formulir Barang
    |          |
    |          v
    |       Perbarui Data
    |
    +----> Hapus Barang
    |          |
    |          v
    |       Konfirmasi
    |          |
    |          v
    |       Hapus Data
    |
    v
Daftar Barang Diperbarui
```

## 5. Status Barang

Status barang ditentukan berdasarkan jumlah stok:

- **Habis:** stok sama dengan 0.
- **Stok Menipis:** stok berada di bawah batas minimum.
- **Tersedia:** stok berada pada atau di atas batas minimum.

## 6. Data yang Berpindah Antarfitur

Data barang yang dipilih dari daftar digunakan untuk membuka formulir pengubahan. Identitas berupa ID digunakan untuk memastikan barang yang diperbarui atau dihapus merupakan barang yang benar.

Setelah proses tambah, ubah, atau hapus selesai, daftar barang diperbarui agar menampilkan kondisi data terbaru.

## 7. Batasan Integrasi

Project masih memiliki keterbatasan pada pengujian responsivitas dan aksesibilitas yang perlu didokumentasikan lebih lanjut. Pengujian pada emulator Android dan build APK release juga belum dapat dilakukan pada laptop pengembang karena Android SDK belum tersedia.