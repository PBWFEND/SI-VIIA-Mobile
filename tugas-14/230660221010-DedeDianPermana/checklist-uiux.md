# Checklist UI/UX SiRuang Kampus

- **Nama:** Dede Dian Permana
- **NIM:** 230660221010
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Tugas:** 14 — Integrasi Project dan Candidate Release

## 1. Pemeriksaan UI/UX

| No. | Aspek yang Diperiksa | Kondisi Aplikasi | Hasil |
|---|---|---|---|
| 1 | Tema warna | Menggunakan Material 3 dengan warna utama biru melalui ColorScheme.fromSeed. | Sesuai |
| 2 | Tipografi | Menggunakan tipografi standar Material 3 dan teks judul tebal pada kartu peminjaman. | Sesuai |
| 3 | Hierarki visual | AppBar, judul halaman, kartu data, tombol aksi, dan navigasi bawah memiliki fungsi visual yang jelas. | Sesuai |
| 4 | Responsivitas 400 px | Tampilan diuji pada ukuran lebar 400 px dan tinggi 800 px. | Diuji |
| 5 | Responsivitas 900 px | Tampilan diuji pada ukuran lebar 900 px dan tinggi 800 px. | Diuji |
| 6 | Loading API | Halaman API menampilkan CircularProgressIndicator ketika proses pemuatan berlangsung. | Sesuai |
| 7 | Empty state API | Halaman API menampilkan ikon inbox dan pesan ketika belum ada data. | Sesuai |
| 8 | Error state API | Halaman API menampilkan pesan kesalahan dan tombol Coba Lagi ketika pengambilan data gagal. | Sesuai |
| 9 | Target sentuh | Menggunakan komponen interaktif Material seperti NavigationBar, IconButton, ElevatedButton, OutlinedButton, dan PopupMenuButton. Pemeriksaan ukuran setiap target 48 x 48 px secara terukur masih perlu dilakukan. | Perlu pemeriksaan detail |
| 10 | Ikon dan label | Navigasi bawah menggunakan ikon dan label Peminjaman serta Data API. Tombol penting juga menggunakan teks dan tooltip. | Sesuai |
| 11 | Kontras teks | AppBar CRUD menggunakan teks putih pada latar biru, sedangkan halaman lain menggunakan skema warna Material 3. | Sesuai |

## 2. Perbaikan UI/UX yang Dilakukan

### Perbaikan 1 — Integrasi Navigasi Utama

**Sebelum:**
- Halaman utama aplikasi langsung menampilkan halaman integrasi API.
- Fitur CRUD peminjaman masih memiliki entry point aplikasi tersendiri.
- Pengguna belum mempunyai navigasi utama untuk berpindah antara kedua fitur.

**Sesudah:**
- Halaman utama menggunakan NavigationBar dengan menu Peminjaman dan Data API.
- Kedua halaman dapat diakses dalam satu aplikasi.
- IndexedStack digunakan untuk mempertahankan keadaan halaman ketika pengguna berpindah menu.

**Hasil:** Navigasi aplikasi menjadi lebih terstruktur dan fitur utama lebih mudah diakses.

### Perbaikan 2 — Integrasi File Picker ke Form Peminjaman

**Sebelum:**
- Fitur File Picker dapat digunakan melalui halaman tersendiri.
- Pemilihan lampiran belum menjadi bagian langsung dari proses tambah dan edit peminjaman.

**Sesudah:**
- Tombol Pilih Lampiran tersedia langsung pada form peminjaman.
- Nama dan ukuran dokumen ditampilkan setelah file dipilih.
- Lampiran sebelumnya tetap ditampilkan ketika pengguna membuka form Edit.

**Hasil:** Proses pemilihan lampiran menjadi lebih praktis dan terhubung dengan pengelolaan data peminjaman.

### Perbaikan 3 — Identitas Aplikasi Android

**Sebelum:**
- Nama aplikasi pada perangkat Android masih menggunakan nama proyek pab_p1_230660221010.

**Sesudah:**
- Label aplikasi pada AndroidManifest.xml diubah menjadi SiRuang Kampus.
- Identitas aplikasi yang tampil pada perangkat Android menjadi sesuai dengan nama proyek.

**Hasil:** Nama aplikasi lebih mudah dikenali oleh pengguna.

## 3. Hasil Pengujian Responsivitas

| Ukuran Layar | Pengujian | Hasil |
|---|---|---|
| 400 x 800 px | Tampilan aplikasi pada ukuran layar kecil | Sudah diuji |
| 900 x 800 px | Tampilan aplikasi pada ukuran layar lebih lebar | Sudah diuji |

Pengujian responsivitas dilakukan melalui fitur Device Toolbar pada Google Chrome. Bukti tangkapan layar akan disertakan pada folder bukti-build.

## 4. Pemeriksaan State Aplikasi

### Loading
Halaman Data API menampilkan indikator CircularProgressIndicator saat menunggu hasil permintaan API.

### Empty
Jika daftar pengajuan kosong, aplikasi menampilkan ikon inbox dan keterangan bahwa belum ada pengajuan peminjaman.

### Error
Jika pengambilan data API gagal, aplikasi menampilkan pesan kesalahan dan tombol Coba Lagi untuk mengulangi permintaan.

### Interaksi Pengguna
Pengguna dapat berpindah menu, menambahkan peminjaman, mengedit data, menghapus data, memilih lampiran, dan memperbarui data API.

## 5. Catatan Evaluasi

Secara umum, tampilan aplikasi sudah menggunakan komponen Material 3 dan navigasi utama sudah terintegrasi.

Pemeriksaan ukuran layar 400 px dan 900 px telah dilakukan. Audit ukuran seluruh target sentuh secara terukur masih perlu diselesaikan. Screenshot hasil pemeriksaan akan disimpan pada folder bukti-build.

## 6. Kesimpulan

Perbaikan UI/UX Tugas 14 berfokus pada kemudahan navigasi, integrasi pemilihan lampiran dalam form peminjaman, dan konsistensi identitas aplikasi Android.

Aplikasi telah diuji pada browser dan perangkat Android Realme 5 Pro. Evaluasi lanjutan tetap diperlukan pada ukuran target sentuh dan penyempurnaan tampilan.
