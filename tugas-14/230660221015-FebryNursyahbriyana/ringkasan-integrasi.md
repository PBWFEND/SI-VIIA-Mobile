# Ringkasan Integrasi KampusFood

| Bagian | Isi |
|:-------|:----|
| Nama alur | Alur Pemesanan dan Daftar Pesanan |
| Halaman yang terlibat | Halaman Utama (menggabungkan List Pesanan dan Form) |
| Model data yang dipakai | `Pesanan` dan `enum StatusPesanan` |
| Status yang dipakai | `menunggu`, `diproses`, `selesai` |
| Fitur yang terintegrasi | GET API (Tugas 9), POST API (Tugas 9), Validasi Form (Tugas 12), Cegah Double Submit (Tugas 13), Layout Responsif (Tugas 14) |
| Batasan yang masih ada | Data yang dikirim ke API masih menggunakan simulasi JSONPlaceholder sehingga status tidak benar-benar berubah di server. |

**Alur Sistem:**
1. Aplikasi dibuka, memanggil fungsi `GET` untuk mengambil daftar pesanan dari API.
2. Jika berhasil, daftar ditampilkan. Jika gagal, muncul pesan error dan tombol coba lagi.
3. Pengguna mengisi form pesanan (Nama Mitra & Item).
4. Saat tombol "Kirim Pesanan" ditekan, form divalidasi (tidak boleh kosong).
5. Jika valid, fungsi `POST` dipanggil. Selama proses, tombol dinonaktifkan.
6. Jika sukses, daftar di sebelah kiri/atas otomatis diperbarui (refresh).