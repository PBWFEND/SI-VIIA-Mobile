# Security Checklist

Checklist keamanan dan validasi aplikasi Pengelolaan Surat Masuk UKM.

| No | Pemeriksaan | Status | Bukti / Keterangan |
|---|---|---|---|
| 1 | Judul surat wajib diisi | Selesai | Validator pada `lib/validators/surat_validator.dart` dan sudah diuji |
| 2 | Pengirim wajib diisi | Selesai | Validator pada `lib/validators/surat_validator.dart` dan sudah diuji |
| 3 | Judul surat maksimal 100 karakter | Selesai | Validator dan pengujian input lebih dari 100 karakter |
| 4 | Nama pengirim maksimal 100 karakter | Selesai | Validator dan pengujian input lebih dari 100 karakter |
| 5 | Status surat harus sesuai pilihan | Selesai | Validator dan pengujian unit |
| 6 | Form tidak disimpan jika validasi gagal | Selesai | Pengujian validasi formulir di Chrome |
| 7 | Komunikasi API menggunakan HTTPS | Selesai | Base URL JSONPlaceholder menggunakan HTTPS |
| 8 | Permintaan API memiliki batas waktu | Selesai | Timeout 10 detik pada service API |
| 9 | Token autentikasi disimpan secara aman | Tidak diperlukan | Aplikasi belum menggunakan autentikasi atau token |
| 10 | Password tidak ditulis di dalam kode | Selesai | Aplikasi tidak menggunakan password |
| 11 | Penanganan kesalahan pengambilan foto | Sebagian | Pengujian kamera berhasil, tetapi kondisi gagal atau akses ditolak belum diuji pada Tugas 12 |
| 12 | Izin kamera digunakan sesuai kebutuhan | Selesai | Kamera digunakan ketika pengguna memilih fitur pengambilan foto |
| 13 | Ukuran foto maksimal 5 MB | Sebagian | Pemeriksaan ukuran foto tersedia pada `lib/services/foto_service.dart`, tetapi belum diuji |

## Catatan Keamanan

- Aplikasi menggunakan JSONPlaceholder sebagai API demonstrasi.
- Validasi yang diterapkan saat ini merupakan validasi pada sisi client.
- Backend produksi dengan validasi server belum tersedia.
- Aplikasi belum menggunakan login, password, atau token autentikasi.
- Pengujian penolakan izin kamera dan foto berukuran lebih dari 5 MB belum dilakukan.
- Pengujian kamera dilakukan melalui Chrome dan berhasil menampilkan preview foto.
