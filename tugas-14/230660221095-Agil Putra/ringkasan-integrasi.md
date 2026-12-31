# Ringkasan Integrasi — RuangKita

| Bagian | Isi |
|:-------|:----|
| Nama alur | Pengajuan Peminjaman Ruangan |
| Halaman yang terlibat | Halaman Utama (daftar peminjaman) + Form Peminjaman |
| Model data yang dipakai | `Peminjaman`, `enum StatusPeminjaman` |
| Status yang dipakai | `Menunggu`, `Disetujui`, `Ditolak` |
| Fitur yang terintegrasi | GET daftar peminjaman, POST pengajuan, validasi form, penanganan error koneksi, layout responsif |
| Batasan yang masih ada | Data berasal dari API simulasi JSONPlaceholder; persistensi lokal belum permanen |

## Alur Integrasi

```mermaid
flowchart TD
    A["Buka aplikasi"] --> B["GET /posts"]
    B --> C{"Berhasil?"}
    C -->|Ya| D["Tampilkan daftar peminjaman"]
    C -->|Tidak| E["Tampilkan error + tombol Coba Lagi"]
    D --> F["Isi form peminjaman"]
    F --> G{"Validasi form"}
    G -->|Tidak valid| H["Tampilkan pesan error field"]
    G -->|Valid| I["POST /posts"]
    I --> J["SnackBar sukses + daftar diperbarui"]
