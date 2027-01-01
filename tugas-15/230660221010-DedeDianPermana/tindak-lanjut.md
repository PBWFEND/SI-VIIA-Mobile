# Tindak Lanjut Pengembangan SiRuang Kampus

## 1. Daftar Temuan dan Tindak Lanjut

| No. | Temuan atau Kekurangan | Prioritas | Tindak Lanjut | Status |
|---|---|---|---|---|
| 1 | Source project Flutter lengkap belum tersedia di repository pengumpulan. | Tinggi | Menentukan penempatan source project sesuai ketentuan dosen, kemudian memastikan project dapat dijalankan setelah repository di-clone. | Belum selesai |
| 2 | Dokumentasi penggunaan belum dicoba oleh orang lain selain penulis. | Tinggi | Meminta orang lain mengikuti dokumentasi dari awal dan mencatat kesulitan yang ditemukan. | Belum dilakukan |
| 3 | Data CRUD peminjaman masih disimpan dalam memori aplikasi. | Sedang | Mengembangkan penyimpanan permanen menggunakan database agar data tidak hilang ketika aplikasi dimulai ulang. | Rencana pengembangan |
| 4 | Pemeriksaan jadwal dan ketersediaan ruang belum tersedia secara khusus. | Sedang | Mengembangkan fitur jadwal ruangan dan pemeriksaan benturan waktu peminjaman. | Rencana pengembangan |
| 5 | Aplikasi belum memiliki autentikasi dan hak akses mahasiswa maupun petugas. | Sedang | Menambahkan mekanisme login dan pembatasan fitur berdasarkan peran pengguna. | Rencana pengembangan |
| 6 | File Picker hanya memilih dokumen dan menampilkan informasinya. | Sedang | Mengembangkan layanan backend untuk mengunggah dan menyimpan dokumen secara permanen apabila diperlukan. | Rencana pengembangan |
| 7 | Pengujian khusus edit dan hapus data belum dilakukan pada rangkaian pengujian Tugas 15. | Sedang | Menjalankan skenario pengujian perubahan dan penghapusan data serta mencatat hasilnya. | Belum diuji |
| 8 | Pengujian kondisi API gagal atau tanpa koneksi internet belum dilakukan secara khusus. | Sedang | Menguji respons aplikasi ketika koneksi internet terputus dan memastikan pesan kesalahan serta fungsi coba lagi bekerja. | Belum diuji |
| 9 | Pengujian pada platform selain Chrome belum dilakukan pada rangkaian Tugas 15. | Rendah | Melakukan pengujian tambahan pada Android, Windows Desktop, dan Microsoft Edge. | Belum dilakukan pada rangkaian ini |

## 2. Rencana Penyelesaian Berdasarkan Prioritas

### Prioritas Tinggi

1. Memastikan source project Flutter lengkap tersedia pada lokasi repository yang sesuai dengan instruksi dosen.
2. Memastikan dokumentasi penggunaan dapat diikuti dari lingkungan baru setelah source project tersedia.
3. Meminta orang lain mencoba dokumentasi dan mencatat hasilnya sebelum dokumentasi dinyatakan terverifikasi.

### Prioritas Sedang

1. Menambahkan database untuk menyimpan data peminjaman secara permanen.
2. Mengembangkan fitur jadwal serta pemeriksaan ketersediaan ruang.
3. Menambahkan autentikasi dan hak akses mahasiswa maupun petugas.
4. Mengembangkan proses pengunggahan dokumen ke server.
5. Melengkapi pengujian edit, hapus, dan penanganan kegagalan koneksi API.

### Prioritas Rendah

1. Melakukan pengujian tambahan pada Windows Desktop dan Microsoft Edge.
2. Melakukan pengujian ulang pada perangkat Android.
3. Memeriksa konsistensi tampilan dan interaksi pada berbagai ukuran layar.

## 3. Kesimpulan

Berdasarkan pengembangan dan pengujian, aplikasi SiRuang Kampus telah memiliki fitur dasar pengelolaan peminjaman lokal, validasi formulir, integrasi REST API demonstrasi, navigasi, dan pemilihan dokumen.

Tindak lanjut paling penting adalah memastikan source project dapat diakses dan dijalankan dari repository pengumpulan, serta melengkapi pengujian dokumentasi oleh orang lain. Pengembangan berikutnya diarahkan pada penyimpanan permanen, pemeriksaan jadwal ruang, autentikasi pengguna, dan peningkatan integrasi backend.
