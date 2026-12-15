# Bug Report — Tugas 13 SI RAKUS

## BUG-01 — Buku hasil POST tidak ditemukan setelah membuka ulang katalog dari alur scan barcode

| Bagian | Keterangan |
|:--|:--|
| ID bug | BUG-01 |
| Modul | Katalog Buku Tugas 9 dan Pemindai Barcode Tugas 11 |
| Prioritas | Sedang — mengganggu alur pencarian buku yang baru ditambahkan |
| Kondisi awal | Pengguna menambahkan buku melalui POST dan menerima ID dari API simulasi |
| Skenario reproduksi | (1) Buka Katalog Buku; (2) tambahkan buku dengan `kodeBarcode`; (3) kembali ke beranda; (4) pindai barcode buku yang sama; (5) buka katalog dari hasil scan |
| Expected result awal | Buku hasil POST tetap tersedia dalam pencarian barcode selama aplikasi masih berjalan |
| Actual result awal | Kolom pencarian terisi dengan kode hasil scan, tetapi buku tidak ditemukan pada halaman katalog baru |
| Penyebab | Data response POST sebelumnya hanya berada pada state halaman katalog yang lama. Ketika halaman katalog baru dibuat, aplikasi melakukan GET lagi. API latihan tidak selalu mengembalikan object POST tersebut pada daftar GET, sehingga data yang baru dibuat tidak ditemukan. |
| Perbaikan | `BukuApiService` menyimpan response POST ke cache in-memory tingkat service. Saat GET selesai, hasil GET digabungkan dengan cache sesi berdasarkan ID server. `kodeBarcode` disertakan pada model dan payload. |
| Lokasi perubahan | `lib/service-api.dart` dan `lib/halaman-api.dart` |
| Test otomatis | `test/data_buku_service_test.dart`: retensi hasil POST lintas instance service dan pencegahan duplikasi ID |
| Hasil test otomatis | Kedua skenario cache lulus sebagai bagian dari total 19 test yang lulus |
| Hasil regresi manual | Mahasiswa mengonfirmasi alur tambah buku, scan barcode, dan pencarian buku yang sesuai berhasil setelah perbaikan |
| Status perbaikan | **Diperbaiki dan lulus pengujian otomatis serta regresi manual** |

### Batasan perbaikan

Cache hanya menyelesaikan perpindahan halaman selama aplikasi masih berjalan. Cache hilang ketika aplikasi/browser dimulai ulang. API yang digunakan merupakan API simulasi pembelajaran, bukan Libsys atau backend perpustakaan. Untuk penggunaan nyata, data harus disimpan dan dibaca dari backend yang persisten.

## BUG-02 — Widget test memakai nama root widget yang tidak sesuai

| Bagian | Keterangan |
|:--|:--|
| ID bug | BUG-02 |
| Modul | Konfigurasi pengujian Flutter |
| Expected result awal | Widget test memasang root widget SI RAKUS dan memeriksa menu beranda |
| Actual result awal | Test gagal dikompilasi karena memanggil `MyApp`, sedangkan class aplikasi bernama `SiRakusApp`; sempat pula terdapat placeholder import `NAMA_PACKAGE` |
| Penyebab | Template widget test bawaan belum disesuaikan dengan nama class dan package project |
| Perbaikan | Import diarahkan ke `package:pab_p1_230660221026/main.dart` dan test menggunakan `const SiRakusApp()` |
| Test regresi | `test/widget_test.dart` |
| Hasil aktual | Widget test berhasil; termasuk dalam output akhir `19 tests passed` |
| Status | **Diperbaiki dan lulus** |

## Hasil Verifikasi Keseluruhan

- `flutter pub get`: berhasil.
- `flutter test`: **19 test lulus**.
- `flutter analyze`: tidak ada error; dua pesan `info` penamaan file masih muncul.
- Uji regresi manual untuk modul katalog, POST, scan barcode, validasi, permission, dan integrasi: mahasiswa mengonfirmasi hasil sesuai.

BUG-02 merupakan bug pada test harness, bukan kerusakan fungsi aplikasi saat runtime. BUG-01 merupakan bug alur data aplikasi dan menjadi fokus utama perbaikan Tugas 13.
