# Security Checklist — SI RAKUS (Tugas 12)

Project SI RAKUS menggunakan API simulasi untuk latihan katalog dan integrasi. Checklist ini menilai kode yang disertakan dalam project, bukan menyatakan bahwa aplikasi sudah siap produksi.

| No. | Risiko atau pemeriksaan | Status | Bukti |
|:---:|:------------------------|:------:|:------|
| 1 | Input wajib divalidasi | **Selesai** | `lib/validators/validasi_buku.dart`; validator digunakan pada form di `lib/halaman-api.dart`; 12 pengujian validator termasuk dalam hasil `flutter test` yang dilaporkan lulus. |
| 2 | Format input diperiksa | **Selesai** | Validator tahun, stok, panjang teks, dan barcode pada `lib/validators/validasi_buku.dart`; test otomatis pada `test/validasi_buku_test.dart`; hasil total `flutter test`: **13 passed**. Pengujian manual form juga dikonfirmasi berhasil. |
| 3 | HTTPS digunakan untuk data sensitif | **Selesai** | `lib/service-api.dart` menggunakan `https://api.restful-api.dev/objects`; `lib/services/integrasi_service.dart` menggunakan `https://jsonplaceholder.typicode.com`. Catatan: API ini dipakai untuk data simulasi, bukan mengirim kredensial atau data pribadi. |
| 4 | Token tidak ditulis pada source code | **Selesai** | Pemeriksaan source `lib/`: tidak ada token atau password API yang ditanam. Project belum menerapkan login/token. |
| 5 | Token tidak dicetak pada log | **Selesai** | Pemeriksaan source `lib/`: tidak ada proses pencetakan token. Fitur autentikasi/token belum digunakan. |
| 6 | Token dihapus saat logout | **Belum** | Project belum memiliki autentikasi, token, maupun proses logout. Penghapusan token belum dapat diuji dan belum diklaim sebagai fitur. |
| 7 | Permission sesuai fitur | **Selesai** | `lib/pages/halaman_pindai_buku.dart`; kamera digunakan pada fitur pemindai, bukan saat beranda pertama kali dibuka. Alur ini telah diuji manual oleh mahasiswa. |
| 8 | Permission ditolak ditangani | **Selesai** | Penanganan error pada `lib/pages/halaman_pindai_buku.dart`; bukti penolakan kamera dari Tugas 11 tersedia di `bukti-tugas-11/screenshot-izin-kamera-ditolak.png`. |
| 9 | Pesan error tidak membocorkan data | **Selesai** | Pemeriksaan pesan error pada `lib/service-api.dart` dan `lib/services/integrasi_service.dart`; pesan untuk pengguna tidak menampilkan token/password. |
| 10 | Dependency dan batasan didokumentasikan | **Selesai** | `README.md` dan `DEPENDENCY-TAMBAHAN.txt` mencatat dependency, cara menjalankan, target, keterbatasan API simulasi, permission, serta deklarasi AI. |

## Catatan hasil verifikasi

- `flutter test`: **lulus, 13 pengujian** (`All tests passed!`). Hasil ini berdasarkan output terminal project mahasiswa yang dibagikan.
- `flutter analyze`: tidak ada error atau warning; terdapat **2 pesan info** tentang nama file `halaman-api.dart` dan `service-api.dart` yang belum menggunakan gaya `lower_case_with_underscores`.
- Pengujian manual form dan pemeriksaan modul Tugas 9–11 telah dikonfirmasi selesai oleh mahasiswa dengan hasil sesuai harapan.
- Nomor 6 tetap `Belum` karena fitur token/logout memang belum ada pada project. Jangan mengubah status ini menjadi selesai tanpa implementasi dan pengujian.

Checklist ini bukan audit keamanan formal dan tidak menyatakan aplikasi bebas risiko. Backend nyata tetap perlu menerapkan validasi server-side, kontrol akses, serta pengelolaan sesi jika autentikasi ditambahkan.
