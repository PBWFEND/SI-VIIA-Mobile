# Security Checklist — KampusFood

| No. | Risiko atau pemeriksaan | Status | Bukti |
|:---:|:------------------------|:------:|:------|
| 1 | Input wajib divalidasi | Selesai | `halaman-validasi.dart` (validator `isEmpty`) |
| 2 | Format input diperiksa | Selesai | `halaman-validasi.dart` (validator No HP dan Nominal) |
| 3 | HTTPS digunakan untuk data sensitif | Selesai | Endpoint yang dipakai di Tugas 9 & 10 menggunakan `https://` |
| 4 | Token tidak ditulis pada source code | Selesai | Tidak ada hardcoded token, autentikasi diserahkan ke backend (Pertemuan 12) |
| 5 | Token tidak dicetak pada log | Selesai | Tidak ada `print(token)` di dalam `service-api.dart` |
| 6 | Token dihapus saat logout | Belum | Fitur login/logout belum diimplementasikan di UI tugas ini |
| 7 | Permission sesuai fitur | Selesai | `image_picker` hanya meminta izin kamera/galeri saat tombol ditekan |
| 8 | Permission ditolak ditangani | Selesai | `halaman-fitur.dart` menangkap error permission (Tugas 11) |
| 9 | Pesan error tidak membocorkan data | Selesai | Pesan error di UI hanya menampilkan teks umum, bukan *stacktrace* server |
| 10 | Dependency dan batasan didokumentasikan | Selesai | Terdapat di `README.md` |