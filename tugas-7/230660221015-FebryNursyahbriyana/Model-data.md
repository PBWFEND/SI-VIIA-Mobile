# Model Data — KampusFood

## 1. Daftar Entitas dan Field

| Entitas | Field | Tipe Data | Kebutuhan yang Dipenuhi | Sumber Nilai |
|:--------|:------|:----------|:------------------------|:-------------|
| **Pesanan** | `id` | String | F-05 | Dibuat oleh sistem (timestamp unik) |
| **Pesanan** | `namaPemesan` | String | F-04 | Diisi oleh pengguna melalui form input |
| **Pesanan** | `totalHarga` | int | F-04 | Dihitung oleh sistem dari total keranjang |
| **Pesanan** | `metode` | String | F-04 | Dipilih oleh pengguna melalui Radio Button (Take Away/Diantar) |
| **Pesanan** | `status` | String | F-05 | Diatur oleh sistem (default: "Menunggu") dan dapat diubah pengguna/admin |

## 2. Penjelasan Field
- **`id`**: Sangat penting untuk membedakan satu pesanan dengan pesanan lain (kunci unik untuk proses Update dan Delete).
- **`namaPemesan`**: Agar mitra pedagang tahu atas nama siapa pesanan tersebut dibuat.
- **`totalHarga`**: Untuk keperluan transaksi dan pembayaran.
- **`metode`**: Untuk menentukan apakah mahasiswa akan mengambil sendiri atau meminta diantar ke kelas.
- **`status`**: Agar mahasiswa tahu progres pesanannya (misal: dari "Menunggu" menjadi "Selesai").