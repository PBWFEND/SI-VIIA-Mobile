# Information Architecture — RuangKita

## 1. Inventaris Layar
Berdasarkan tabel pemetaan Tugas 4, berikut adalah daftar layar aplikasi RuangKita:

| Nama Layar | ID Kebutuhan | Deskripsi |
|:-----------|:-------------|:----------|
| Halaman Utama (Peminjaman Saya) | F-06 | Menampilkan daftar riwayat dan status peminjaman pengguna. |
| Form Pengajuan | F-02 | Halaman untuk mengisi data tanggal, jam, dan ruangan. |
| Halaman Dashboard Laboran | F-04, F-05 | Halaman khusus admin untuk menyetujui pengajuan. |

## 2. Diagram IA
```mermaid
flowchart TD
    H["Halaman Utama Mahasiswa:<br>Daftar Peminjaman Saya"] --> D["Form Pengajuan:<br>Isi Form Pinjam"]
    L["Halaman Dashboard Laboran:<br>Daftar Pengajuan Masuk"] --> V["Detail Persetujuan:<br>Setujui / Tolak"]