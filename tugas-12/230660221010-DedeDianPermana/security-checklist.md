# Security Checklist - SiRuang Kampus

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Tugas:** 12 - Security Checklist dan Validasi Project  
**Nama:** Dede Dian Permana  
**NIM:** 230660221010  
**Kelas:** SI-VIIA  

## 1. Daftar Pemeriksaan Keamanan

| No. | Pemeriksaan Keamanan | Status | Bukti dan Keterangan |
|---|---|---|---|
| 1 | Input wajib divalidasi | Selesai | `lib/crud_lokal.dart` menggunakan validator untuk nama ruangan, kategori, tanggal, waktu, dan tujuan. Pengujian kolom kosong berhasil. |
| 2 | Format input diperiksa | Selesai | Format tanggal, waktu, panjang teks, ekstensi dokumen, dan ukuran file diperiksa. Pengujian input tidak valid berhasil ditolak. |
| 3 | HTTPS digunakan untuk komunikasi data | Sebagian | `lib/services/integrasi_service.dart` menggunakan HTTPS untuk mengakses JSONPlaceholder. Backend khusus SiRuang Kampus belum tersedia. |
| 4 | Token tidak ditulis pada source code | Selesai | Tidak ditemukan token autentikasi pada kode yang diperiksa. Aplikasi belum menggunakan autentikasi berbasis token. |
| 5 | Token tidak dicetak pada log | Selesai | Tidak ditemukan pencetakan token pada kode yang diperiksa. Saat ini belum terdapat penggunaan token autentikasi. |
| 6 | Token dihapus saat logout | Belum | Fitur login, logout, dan pengelolaan token belum tersedia. |
| 7 | Permission sesuai kebutuhan fitur | Sebagian | File Picker digunakan melalui tindakan pengguna. Pengujian dilakukan pada Chrome dan belum mencakup audit permission Android. |
| 8 | Permission ditolak ditangani | Sebagian | Kegagalan pemilihan file ditangani menggunakan try-catch. Pembatalan pemilihan berhasil diuji, tetapi penolakan permission Android belum diuji. |
| 9 | Pesan error tidak membocorkan data teknis | Selesai | `lib/main.dart` menggunakan pesan umum ketika API gagal. File Picker juga menggunakan pesan kesalahan yang telah ditentukan aplikasi. |
| 10 | Dependency dan keterbatasan keamanan didokumentasikan | Selesai | Dependency dan keterbatasan keamanan telah dicantumkan pada README.md. |
| 11 | Validasi input dilakukan di server | Belum | CRUD peminjaman masih menggunakan penyimpanan sementara dalam memori dan belum memiliki endpoint backend khusus. |
| 12 | Dokumen diverifikasi sebelum diunggah ke server | Belum | File Picker memeriksa ekstensi dan ukuran dokumen di sisi aplikasi. Fitur unggah dan pemeriksaan dokumen di server belum tersedia. |

## 2. Hasil Pengujian Keamanan

Pengujian yang telah dilakukan pada aplikasi SiRuang Kampus:

1. Kolom formulir kosong berhasil ditolak.
2. Tanggal 31-02-2026 berhasil ditolak.
3. Waktu 15.00 - 13.00 berhasil ditolak.
4. Nama ruangan dengan satu karakter berhasil ditolak.
5. Tujuan dengan tiga karakter berhasil ditolak.
6. Data peminjaman dengan input valid berhasil disimpan dan diperbarui selama aplikasi berjalan.
7. Dokumen PDF berukuran 900 KB berhasil dipilih.
8. Dokumen berukuran lebih dari 5 MB berhasil ditolak.
9. Pembatalan pemilihan dokumen berhasil ditangani.
10. File TXT tidak tersedia sebagai pilihan karena filter ekstensi dokumen.

## 3. Keterbatasan Keamanan

Beberapa aspek keamanan masih perlu dikembangkan:

- Aplikasi belum memiliki autentikasi pengguna dan pengelolaan token.
- Backend khusus untuk peminjaman ruangan belum tersedia.
- Validasi saat ini dilakukan di sisi aplikasi (client-side).
- Dokumen belum diunggah dan disimpan pada server.
- Pengujian permission perangkat Android belum dilakukan.
- Penyimpanan data CRUD masih bersifat sementara di memori aplikasi.

## 4. Kesimpulan

Penerapan keamanan pada SiRuang Kampus telah dilakukan melalui validasi input, pembatasan format dan ukuran dokumen, penggunaan HTTPS untuk integrasi API, serta penanganan pesan kesalahan. Beberapa aspek masih memerlukan pengembangan, terutama autentikasi, validasi server, penyimpanan data permanen, dan keamanan unggah dokumen.

