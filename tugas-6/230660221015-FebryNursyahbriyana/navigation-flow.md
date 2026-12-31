# Navigation Flow — KampusFood

## 1. Daftar Route

| Nama Route | Layar | Kebutuhan yang Dipenuhi | Keterangan |
|:-----------|:------|:------------------------|:-----------|
| `/` | Halaman Beranda (Daftar Mitra) | F-01, F-02 | `initialRoute`. Titik masuk utama aplikasi. |
| `/detail` | Halaman Detail Toko | F-03, F-04 | Dibuka dengan mengirim data Mitra dari Beranda. |
| `/form` | Form Checkout Pesanan | F-04 | Dibuka dari Detail Toko untuk mengisi data pemesanan. |

## 2. Diagram Navigation Flow

```mermaid
flowchart TD
    A["Halaman Beranda<br>(/ — F-01, F-02)"] -->|"pushNamed('/detail')<br>+ arguments Mitra"| B["Halaman Detail Toko<br>(/detail — F-03, F-04)"]
    A -->|"Tap Ikon Keranjang"| A
    B -->|"pop() (Kembali)"| A
    B -->|"pushNamed('/form')<br>+ arguments Mitra"| C["Form Checkout<br>(/form — F-04)"]
    C -->|"Validasi Gagal"| C
    C -->|"Validasi Sukses + SnackBar<br>+ pop()"| B