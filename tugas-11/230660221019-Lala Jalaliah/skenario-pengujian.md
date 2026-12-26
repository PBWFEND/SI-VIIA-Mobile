# Skenario Pengujian Tugas 11 — Integrasi Fitur Perangkat

Pengujian dilakukan pada aplikasi Pengelolaan Surat Masuk UKM menggunakan Google Chrome (Web).

| No. | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| 1 | Pengambilan foto berhasil | Foto berhasil diambil dan ditampilkan sebagai preview. | Foto berhasil diambil dan preview tampil pada halaman aplikasi. | Berhasil |
| 2 | Pengguna membatalkan pengambilan foto | Aplikasi kembali ke kondisi sebelumnya tanpa mengubah foto yang sudah ada. | Aplikasi tetap pada kondisi sebelumnya setelah pengambilan foto dibatalkan. | Berhasil |
| 3 | Izin kamera ditolak | Aplikasi menampilkan informasi kesalahan dan pengguna dapat mencoba kembali setelah memberikan izin. | Penolakan izin kamera ditangani dan aplikasi menampilkan pesan kesalahan. | Berhasil |
| 4 | Terjadi kesalahan saat mengakses kamera | Aplikasi menampilkan pesan kesalahan dan menyediakan kesempatan untuk mencoba kembali. | Kesalahan pengambilan foto ditangani dan aplikasi menampilkan pesan kesalahan. | Berhasil |

## Lingkungan Pengujian

- Framework: Flutter
- Package: image_picker
- Platform: Web
- Browser: Google Chrome

## Kesimpulan

Berdasarkan empat skenario pengujian, fitur kamera dapat menangani kondisi berhasil, pembatalan, penolakan izin, dan kesalahan akses kamera. Aplikasi juga menyediakan respons yang sesuai terhadap setiap kondisi tersebut.
