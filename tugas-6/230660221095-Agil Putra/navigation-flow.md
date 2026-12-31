# Navigation Flow — RuangKita

## 1. Daftar Route
| Nama Route | Layar | Kebutuhan yang Dipenuhi | Initial Route? |
|:-----------|:------|:------------------------|:---------------|
| `/` | Halaman Utama (Daftar Ruangan) | F-01 (Melihat daftar ruang) | Ya |
| `/form` | Form Pengajuan | F-02 (Mengajukan peminjaman) | Tidak |
| `/detail` | Detail Ruangan | F-06 (Melihat status/detail) | Tidak |

## 2. Diagram Navigation Flow
```mermaid
flowchart TD
    A["Halaman Utama<br>(/ — F-01)"] -->|"Tekan Tombol + Ajukan"| B["Form Pengajuan<br>(/form — F-02)"]
    B -->|"Validasi Sukses → SnackBar → pop"| A
    A -->|"Ketuk Kartu Ruangan<br>(Kirim Arguments)"| C["Detail Ruangan<br>(/detail — F-06)"]
    C -->|"Tekan Tombol Kembali → pop"| A