# Model Data — RuangKita

## 1. Daftar Entitas: Peminjaman
Berdasarkan tabel pemetaan Tugas 4, berikut adalah struktur data untuk entitas `Peminjaman`:

| Field | Tipe Data | Kebutuhan yang Dipenuhi | Sumber Nilai |
|:------|:----------|:------------------------|:-------------|
| id | String | Sebagai kunci unik (Primary Key) | Dibuat sistem (menggunakan timestamp) |
| namaRuang | String | F-01 (Mengajukan peminjaman) | Input form (dari daftar ruang) |
| namaPeminjam | String | F-01 (Mengajukan peminjaman) | Input form (diisi mahasiswa) |
| tanggal | String | F-01 (Mengajukan peminjaman) | Input form (diisi mahasiswa) |
| status | String | F-06 (Melihat status pengajuan) | Dibuat sistem (default: "Menunggu") |

## 2. Penjelasan Field
*   **id**: Dibutuhkan agar sistem dapat mengidentifikasi setiap data secara unik, terutama saat melakukan operasi *Update* (mengubah status) dan *Delete* (menghapus data).
*   **namaRuang & namaPeminjam**: Diambil dari form input (F-01) untuk mencatat siapa yang meminjam dan ruangan mana yang dipinjam.
*   **tanggal**: Diambil dari form input (F-01) untuk mencatat waktu penggunaan ruangan.
*   **status**: Dihasilkan oleh sistem (F-06). Saat data dibuat, status otomatis "Menunggu", dan bisa diubah oleh Laboran menjadi "Disetujui" atau "Ditolak".