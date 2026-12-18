# Diagram Alur Aplikasi Penjualan Warung

## 1. Gambaran Umum

Aplikasi Penjualan Warung merupakan aplikasi Flutter yang digunakan untuk mengelola data barang. Aplikasi menyediakan fitur tambah, tampil, edit, dan hapus barang (CRUD), serta pemilihan foto produk melalui galeri atau pemilih file yang tersedia pada perangkat.

## 2. Diagram Alur Utama

```mermaid
flowchart TD
    A([Mulai]) --> B[Pengguna membuka aplikasi]
    B --> C[Dashboard Penjualan Warung]
    C --> D[Menampilkan daftar barang]
    D --> E{Pilih tindakan}

    E -->|Tambah| F[Form tambah barang]
    E -->|Edit| G[Form edit barang]
    E -->|Hapus| H[Konfirmasi hapus barang]
    E -->|Selesai| I([Selesai])

    F --> J[Isi data barang]
    G --> J

    J --> K{Pilih foto produk?}
    K -->|Ya| L[FotoProdukService]
    L --> M[ImagePicker]
    M --> N{Foto dipilih?}
    N -->|Ya| O[Baca foto dengan readAsBytes]
    N -->|Tidak| P[Lanjut tanpa foto baru]

    O --> Q[Simpan data barang]
    P --> Q

    Q --> R[Perbarui daftar barang]
    R --> D

    H --> S{Konfirmasi penghapusan?}
    S -->|Ya| T[Hapus barang]
    S -->|Tidak| D
    T --> R
```

## 3. Penjelasan Komponen

| Komponen | Fungsi |
|---|---|
| Dashboard Penjualan Warung | Menampilkan daftar barang dan pilihan tindakan. |
| Form Barang | Mengelola input nama, kategori, harga, dan stok barang. |
| FotoProdukService | Menangani proses pemilihan foto produk. |
| ImagePicker | Membuka galeri atau pemilih file untuk memilih gambar. |
| readAsBytes() | Membaca gambar menjadi data berbentuk byte. |
| Uint8List | Menampung data gambar yang dipilih. |
| Image.memory() | Menampilkan gambar berdasarkan data byte. |
| setState() | Memperbarui tampilan setelah data barang berubah. |

## 4. Alur Pengelolaan Foto Produk

1. Pengguna membuka form tambah atau edit barang.
2. Pengguna memilih tombol pilih foto.
3. `FotoProdukService` memanggil `ImagePicker`.
4. Pengguna memilih gambar dari galeri atau pemilih file.
5. Gambar dibaca menggunakan `readAsBytes()`.
6. Data gambar disimpan sementara dalam bentuk `Uint8List`.
7. Gambar ditampilkan menggunakan `Image.memory()`.

## 5. Alur Pengelolaan Data Barang

Aplikasi menerapkan empat operasi CRUD:

- **Create:** menambahkan barang baru melalui form.
- **Read:** menampilkan daftar barang pada dashboard.
- **Update:** mengubah informasi barang yang sudah tersedia.
- **Delete:** menghapus barang setelah pengguna memberikan konfirmasi.

## 6. Keterangan Penyimpanan

Data barang dan foto produk pada implementasi saat ini dikelola menggunakan memori aplikasi. Data belum disimpan secara permanen ke database atau penyimpanan lokal. Oleh karena itu, data dapat kembali ke kondisi awal ketika aplikasi dijalankan ulang.