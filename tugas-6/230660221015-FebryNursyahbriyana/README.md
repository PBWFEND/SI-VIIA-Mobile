# Tugas 6 — Navigation Flow dan Interaksi KampusFood

## Identitas

| | |
|:--|:--|
| **Nama:** | Feby Nursyahbriyana |
| **NIM:** | 230660221015 |
| **Kelas:** | SI-VIIA |
| **Mata Kuliah:** | Pemrograman Aplikasi Bergerak |

## Deskripsi Tugas

Tugas ini berisi implementasi alur navigasi (navigation flow) dan interaksi pada aplikasi KampusFood. Proyek ini menghubungkan Halaman Beranda, Halaman Detail Toko, dan Form Checkout menggunakan route bernama (`Navigator.pushNamed` dan `pop`). Data toko dikirim antarlayar menggunakan arguments, dan form checkout dilengkapi dengan validasi input serta feedback `SnackBar` setelah pesanan dikirim.

## Daftar File

- `navigation-flow.md` — daftar route dan diagram alur navigasi.
- `form-interaksi.dart` — kode implementasi navigasi, form, dan validasi.
- `screenshot-alur.png` — tangkapan layar halaman detail (bukti arguments berhasil).
- `screenshot-feedback.png` — tangkapan layar SnackBar (bukti feedback berhasil).
- `catatan-keputusan-navigasi.md` — dokumentasi keputusan navigasi dan alasannya.
- `README.md` — deskripsi tugas, refleksi, dan deklarasi AI.

## Refleksi

Bagian tersulit adalah memastikan objek `Mitra` yang dikirim melalui arguments dapat dibaca dengan aman di layar selanjutnya tanpa menyebabkan error. Saya harus menggunakan pemeriksaan tipe data (`is`) dan menyediakan cabang `null` agar aplikasi tidak crash jika data tidak sengaja kosong. Selain itu, memastikan urutan aksi kirim (validasi -> tampilkan SnackBar -> pop) berjalan sesuai standar membutuhkan ketelitian agar tidak terjadi kesalahan alur.

## Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Chat GPT — membantu menyusun struktur kode navigasi, validasi form, dan dokumentasi; hasilnya dirumuskan ulang oleh penulis.