# Bukti Build

Folder ini menampung hasil pemeriksaan dan tangkapan layar Tugas 14. Tidak ada token, kredensial, atau data pribadi di dalamnya.

## Berkas teks (keluaran terminal)

| Berkas | Isi | Hasil |
|:-------|:----|:------|
| `analyze.txt` | `flutter analyze` | No issues found! |
| `test.txt` | `flutter test` | 77 tes lulus (All tests passed!), dijalankan sebelum tes aksesibilitas ditambahkan |
| `build-web.txt` | `flutter build web --release` | Built `build\web` |
| `build-apk.txt` | `flutter build apk --release` | Built `app-release.apk` (49,5 MB). Percobaan pertama gagal (Gradle tidak menemukan jalur berkas di folder `build`, cache Kotlin `image_picker_android` gagal ditutup), lalu berhasil pada percobaan ulang otomatis. Flutter menamai pesannya "error while downloading artifacts", tetapi isi log menunjukkan masalah berkas di folder `build` |
| `aksesibilitas.txt` | `flutter test test/aksesibilitas_test.dart` | 3 tes lulus (target sentuh, label, kontras) |
| `versi-flutter.txt` | `flutter --version` | Flutter 3.48.0-0.5.pre (beta), Dart 3.14.0 |

Pada `build-web.txt`, teks merah di PowerShell berasal dari peringatan "Wasm dry run" yang lewat `2>&1`. Itu bukan kegagalan, baris akhirnya `Built build\web`.

## Tangkapan layar

| Berkas | Isi |
|:-------|:----|
| `daftar-400.png` | Daftar pada lebar sekitar 400 px: satu kolom, filter status dengan jumlah, judul panjang dipotong dengan elipsis |
| `daftar-900.png` | Daftar pada lebar sekitar 900 px: dua kolom |
| `detail.png` | Halaman detail dengan pilihan "Ubah status (simulasi petugas)" |
| `form.png` | Form Buat Laporan kosong |
| `form-validasi.png` | Form dikirim kosong: pesan wajib muncul pada lokasi, kategori, tanggal, dan deskripsi |
| `daftar-error.png` | Daftar tanpa internet (di perangkat Android): ikon awan tercoret, pesan "Tidak dapat terhubung ke server. Periksa koneksi internet Anda.", dan tombol "Coba Lagi" |
| `kondisi-error.png` | Kirim laporan tanpa internet: pesan "Laporan belum terkirim. Tidak dapat terhubung ke server." tampil dan isian form tetap terisi |
| `kondisi-kosong.png` | Form dengan semua isian kosong, termasuk keadaan foto kosong ("Belum ada foto. Foto membantu petugas menilai kerusakan.") dan tombol Kamera dan Galeri |
| `emulator-apk.png` | Aplikasi berjalan di emulator Android Pixel 6 (API 33): daftar terisi dari API, "Semua (10)", Menunggu (4), Diproses (4), Selesai (2). |


