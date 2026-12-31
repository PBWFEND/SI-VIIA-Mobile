# Information Architecture — KampusFood

## 1. Inventaris Layar (Berdasarkan Tugas 4)
| Nama Layar | ID Kebutuhan yang Dipenuhi | Deskripsi Singkat |
|:-----------|:---------------------------|:------------------|
| **Halaman Beranda (Daftar Mitra)** | F-01, F-02, F-03 | Menampilkan daftar toko/warung di sekitar kampus beserta fitur pencarian dan ikon keranjang. |
| **Halaman Detail Toko** | F-03, F-04 | Menampilkan daftar menu dari toko terpilih, opsi pengambilan (Take Away/Diantar), dan tombol checkout. |
| **Halaman Status Pesanan** | F-05 | Menampilkan pelacakan status pesanan (Disiapkan / Siap / Selesai). |

## 2. Diagram IA
```mermaid
flowchart TD
    H["Halaman Beranda:<br>Daftar Mitra & Pencarian (F-01, F-02)"] --> D["Halaman Detail Toko:<br>Menu, Take Away/Antar, Checkout (F-03, F-04)"]
    H --> C["Ikon Keranjang:<br>Pesanan Belum Checkout (F-03)"]
    H --> S["Halaman Status Pesanan:<br>Pelacakan (F-05)"]
    D --> S