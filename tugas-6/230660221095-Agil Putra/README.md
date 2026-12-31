# Tugas 6 — Navigation Flow dan Interaksi

## Identitas
| | |
|:--|:--|
| **Nama:** | Agil Putra |
| **NIM:** | 230660221095 |
| **Kelas:** | SI-VIIA |
| **Domain** | RuangKita (Peminjaman Ruang/Laboratorium Kampus) |

## Deskripsi Tugas
Tugas ini berisi implementasi alur navigasi (navigation flow) dan interaksi pada aplikasi RuangKita. Proyek ini menghubungkan Halaman Beranda, Halaman Detail Ruangan, dan Form Pengajuan menggunakan route bernama (`Navigator.pushNamed` dan `pop`). Data ruangan dikirim antarlayar menggunakan arguments, dan form pengajuan dilengkapi dengan validasi input serta feedback `SnackBar` setelah pesanan dikirim.

## Refleksi
Bagian tersulit adalah memastikan objek `Map` yang dikirim melalui arguments dapat dibaca dengan aman di layar selanjutnya tanpa menyebabkan error. Saya harus menggunakan pemeriksaan tipe data (`is`) dan menyediakan cabang `null` agar aplikasi tidak crash jika data tidak sengaja kosong. Selain itu, memastikan urutan aksi kirim (validasi -> tampilkan SnackBar -> pop) berjalan sesuai standar membutuhkan ketelitian agar tidak terjadi kesalahan alur.

## Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun struktur kode navigasi (route bernama), logika validasi form, dan dokumentasi; hasilnya dirumuskan ulang dan diverifikasi oleh penulis.