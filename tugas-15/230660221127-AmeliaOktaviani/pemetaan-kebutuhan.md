# Pemetaan Kebutuhan Aplikasi Penjualan Warung

**Nama:** Amelia Oktaviani
**NIM:** 230660221127
**Kelas:** SI-VIIA
**Project:** Aplikasi Penjualan Warung

## 1. Tujuan Pemetaan

Pemetaan kebutuhan dilakukan untuk menghubungkan kebutuhan pengguna dengan fitur yang telah diterapkan pada aplikasi Penjualan Warung. Pemetaan ini juga digunakan untuk mengetahui status implementasi dan alasan pemilihan keputusan teknis.

## 2. Daftar Kebutuhan dan Implementasi

| No. | Kebutuhan | Fitur atau Halaman | Status | Keterangan |
|---|---|---|---|---|
| 1 | Pengguna dapat melihat data barang | Dashboard dan daftar barang | Selesai | Menampilkan daftar barang beserta informasi produk. |
| 2 | Pengguna dapat menambahkan barang | Formulir barang | Selesai | Data baru ditambahkan melalui formulir. |
| 3 | Pengguna dapat mengubah data barang | Formulir pengubahan barang | Selesai | Data barang yang dipilih dapat diperbarui. |
| 4 | Pengguna dapat menghapus barang | Dialog konfirmasi penghapusan | Selesai | Penghapusan memerlukan konfirmasi pengguna. |
| 5 | Sistem memvalidasi input | Formulir barang | Selesai | Memeriksa kelengkapan dan ketentuan nilai input. |
| 6 | Pengguna dapat memilih foto produk | Formulir barang dan layanan foto | Selesai | Menggunakan package `image_picker`. |
| 7 | Pengguna dapat mengetahui kondisi stok | Daftar barang | Selesai | Menampilkan status Habis, Stok Menipis, dan Tersedia. |
| 8 | Data dapat tersimpan secara permanen | Penyimpanan data | Belum tersedia | Aplikasi belum menggunakan database atau penyimpanan permanen. |
| 9 | Tampilan dapat digunakan pada berbagai ukuran layar | Antarmuka aplikasi | Perlu penyempurnaan | Responsivitas masih perlu diperiksa lebih lanjut. |

## 3. Pemetaan Model Data

Aplikasi menggunakan model `Barang` sebagai struktur data utama. Model tersebut memiliki atribut:

| Atribut | Fungsi |
|---|---|
| `id` | Identitas unik barang. |
| `nama` | Nama produk. |
| `kategori` | Kategori produk. |
| `harga` | Harga produk. |
| `stok` | Jumlah persediaan barang. |
| `batasStokMinimum` | Batas untuk menentukan kondisi stok menipis. |
| `fotoBytes` | Menyimpan data foto produk dalam bentuk byte. |

Model `Barang` digunakan bersama dalam proses penampilan, penambahan, pengubahan, dan penghapusan data.

## 4. Pemetaan Alur Aplikasi

```text
             Dashboard
                 |
                 v
            Daftar Barang
                 |
       +---------+---------+
       |         |         |
       v         v         v
     Tambah     Ubah      Hapus
       |         |         |
       v         v         v
     Form      Form     Konfirmasi
       |         |         |
       v         v         v
    Validasi  Perbarui   Hapus Data
       |         |         |
       +---------+---------+
                 |
                 v
          Daftar Diperbarui
```

## 5. Keputusan Teknis

### A. Menggunakan Flutter dan Dart

Flutter dipilih sebagai framework pengembangan antarmuka aplikasi, sedangkan Dart digunakan sebagai bahasa pemrograman. Kombinasi ini memungkinkan pengembangan aplikasi dalam satu basis kode.

### B. Menggunakan Model Barang

Model `Barang` digunakan agar struktur data produk konsisten pada setiap fitur. Identitas barang membantu proses pengubahan dan penghapusan data yang tepat.

### C. Menggunakan StatefulWidget dan setState

Pengelolaan perubahan tampilan menggunakan `StatefulWidget` dan `setState`. Pendekatan ini digunakan untuk memperbarui daftar barang setelah proses penambahan, pengubahan, atau penghapusan.

### D. Menggunakan Dialog Formulir

Formulir barang ditampilkan melalui dialog agar proses tambah dan ubah dapat dilakukan tanpa berpindah ke halaman terpisah.

### E. Menggunakan image_picker

Package `image_picker` digunakan untuk membantu pengguna memilih foto produk dari galeri perangkat.

### F. Menggunakan Validasi Input

Validasi diterapkan untuk mencegah data yang tidak sesuai, seperti nama kosong dan harga nol. Stok nol tetap diperbolehkan karena digunakan untuk menunjukkan kondisi barang habis.

### G. Belum Menggunakan Database

Pada versi aplikasi yang didokumentasikan, data barang masih dikelola dalam memori aplikasi. Penyimpanan permanen belum diterapkan sehingga data dapat kembali ke kondisi awal ketika aplikasi dijalankan ulang. Penggunaan database menjadi salah satu rencana pengembangan berikutnya agar data barang dapat tersimpan secara permanen.
