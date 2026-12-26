# Security Checklist SI-FASKAM

Checklist ini digunakan untuk memeriksa penerapan keamanan praktis pada aplikasi SI-FASKAM.

Keterangan:
- Selesai: sudah diterapkan atau diperiksa.
- Sebagian: sudah diterapkan, tetapi masih membutuhkan pengujian atau pengembangan.
- Belum: belum tersedia pada project saat ini.

| No. | Pemeriksaan Keamanan | Status | Bukti atau Lokasi |
|---|---|---|---|
| 1 | Validasi kategori pengaduan | Selesai | `lib/main.dart`, validator kategori |
| 2 | Validasi lokasi wajib dan maksimal 100 karakter | Selesai | `lib/main.dart`, form lokasi |
| 3 | Validasi deskripsi minimal 10 dan maksimal 500 karakter | Selesai | `lib/main.dart`, form deskripsi |
| 4 | Pembatasan pilihan status pengaduan | Selesai | `lib/main.dart`, fungsi `ubahStatus()` |
| 5 | Pemeriksaan format foto | Selesai | `lib/services/foto-service.dart` |
| 6 | Pembatasan ukuran foto maksimal 5 MB | Selesai | `lib/services/foto-service.dart` |
| 7 | Penggunaan koneksi HTTPS untuk API | Selesai | `lib/service-api.dart` dan `lib/services/service-integrasi.dart` |
| 8 | Pembatasan waktu request API (timeout) | Selesai | Service API dan service integrasi |
| 9 | Penanganan error tanpa menampilkan detail teknis | Selesai | `lib/main.dart` dan `lib/services/service-integrasi.dart` |
| 10 | Pemeriksaan format respons JSON API | Selesai | `lib/services/service-integrasi.dart` |
| 11 | Pengujian kode menggunakan Flutter Analyze | Selesai | Hasil `flutter analyze`, 0 error dan 7 info |
| 12 | Pengujian otomatis menggunakan Flutter Test | Selesai | Hasil `flutter test`, All tests passed |
| 13 | Pengujian penolakan izin kamera dan galeri pada perangkat | Sebagian | `lib/services/foto-service.dart`, perlu pengujian langsung pada perangkat |
| 14 | Validasi input oleh backend milik aplikasi | Belum | Backend khusus belum tersedia |
| 15 | Autentikasi dan otorisasi pengguna | Belum | Fitur login belum tersedia |
| 16 | Penyimpanan token secara aman dan penghapusan saat logout | Belum | Belum menggunakan token autentikasi |
| 17 | Penyimpanan data pengaduan secara permanen di server sendiri | Belum | API yang digunakan masih berupa JSONPlaceholder |

## Catatan Keamanan

1. Validasi pada aplikasi membantu mencegah input yang tidak sesuai, tetapi backend tetap harus melakukan validasi ulang.
2. Koneksi API sudah menggunakan HTTPS.
3. Aplikasi belum menggunakan autentikasi dan token sehingga penyimpanan token serta proses logout belum diterapkan.
4. JSONPlaceholder digunakan sebagai API simulasi, bukan backend produksi.
5. Pengujian izin kamera dan galeri tetap perlu dilakukan pada perangkat yang mendukung fitur tersebut.

## Kesimpulan

Sebagian besar pemeriksaan keamanan dasar pada sisi aplikasi telah diterapkan. Pengembangan selanjutnya perlu berfokus pada backend sendiri, autentikasi, otorisasi, dan pengujian izin perangkat.
