# Panduan Penggunaan Aplikasi RuangKita

## 1. Identitas Singkat Aplikasi

| Unsur | Keterangan |
|:--|:--|
| Nama | RuangKita |
| Persoalan yang hendak ditangani | Proses pengajuan peminjaman ruang atau laboratorium masih manual sehingga mahasiswa sulit memantau status dan sering terjadi bentrok jadwal. |
| Sasaran pengguna | Mahasiswa kampus |
| Kemampuan inti | Menampilkan daftar peminjaman, menerima pengajuan baru melalui REST API, memperlihatkan status, dan menyesuaikan tata letak dengan lebar layar. |
| Versi dokumen | 1.0.0-rc.1 |

## 2. Kesiapan Lingkungan

| Komponen | Ketentuan | Cara memastikan |
|:--|:--|:--|
| Flutter | 3.47.9 stable | `flutter --version` |
| Dart | 3.13.7 | `dart --version` |
| Android SDK | API 37, build-tools 36.0.0, NDK 28.2.13676358 | `flutter doctor -v` |
| Perangkat uji | Chrome atau emulator Medium_Phone_API_37.0 | `flutter devices` |
| Koneksi | Dapat menjangkau `https://jsonplaceholder.typicode.com` | Buka endpoint lewat peramban |
| Akun | Tidak dibutuhkan karena memakai API terbuka | — |

## 3. Langkah Menjalankan

```bash
cd "C:\New folder\pab_p1_230660221095"
flutter pub get
flutter analyze
flutter run -d chrome
```

Bila ingin membuat berkas pemasangan Android:

```bash
flutter build apk --release
```

Catatan hasil:
- `flutter pub get` selesai dengan pesan `Got dependencies!`.
- `flutter analyze` tidak menemukan error; ada 10 catatan informatif mengenai nama berkas dan pemakaian API lama.
- `flutter run -d chrome` menampilkan aplikasi RuangKita.
- `flutter build apk --release` pernah berhasil pada tahap Tugas 14 dan menghasilkan `app-release.apk` berukuran sekitar 45,6 MB.

## 4. Data dan Akun Pengujian

| Unsur | Nilai | Keterangan |
|:--|:--|:--|
| Akun | Tidak ada | Endpoint bersifat terbuka |
| Kredensial | Tidak dicantumkan | Tidak ada token maupun sandi nyata |
| Sumber data awal | `GET https://jsonplaceholder.typicode.com/posts` | Dapat diulang dengan memuat ulang halaman |

## 5. Skenario Penggunaan Utama

| Urutan | Yang dilakukan | Yang terlihat di layar | Berkas bukti |
|:--|:--|:--|:--|
| 1 | Membuka aplikasi | Daftar peminjaman muncul dari sumber API | `bukti-pengujian/tc01-daftar.png` |
| 2 | Membiarkan form kosong lalu menekan Kirim Peminjaman | Muncul peringatan "Ruang wajib diisi" dan "Peminjam wajib diisi" | `bukti-pengujian/tc02-validasi.png` |
| 3 | Mengisi form dengan benar lalu menekan Kirim Peminjaman | Notifikasi "Pengajuan berhasil ditambahkan!" muncul | `bukti-pengujian/tc03-sukses.png` |
| 4 | Menyempitkan jendela Chrome di bawah 720px | Tampilan berubah menjadi satu kolom | `bukti-pengujian/tc04-responsif.png` |
| 5 | Memakai alamat endpoint yang salah lalu menjalankan ulang | Pesan kesalahan dan tombol "Coba Lagi" tampil | `bukti-pengujian/tc05-error.png` |

## 6. Pengaturan Penting

| Pengaturan | Letak | Nilai | Catatan |
|:--|:--|:--|:--|
| Alamat layanan | `lib/services/peminjaman_service.dart` pada konstanta `_baseUrl` | `https://jsonplaceholder.typicode.com` | Endpoint simulasi |
| Izin perangkat | Paket `image_picker` (Tugas 11) | Kamera/galeri hanya saat tombol ditekan | Tidak diminta sejak aplikasi dibuka |

## 7. Keterbatasan

| Keterbatasan | Penjelasan | Sudah diuji pada | Belum diuji pada |
|:--|:--|:--|:--|
| Layanan tiruan | Isi data berasal dari JSONPlaceholder | Chrome | Backend RuangKita sebenarnya |
| Penyimpanan | Data lokal hanya tersimpan di memori | Chrome | Penyimpanan menetap |
| Autentikasi | Belum disediakan | — | Belum |

## 8. Penanganan Masalah Sederhana

| Gejala | Dugaan penyebab | Langkah yang disarankan |
|:--|:--|:--|
| Data tidak muncul | Jaringan tidak stabil | Periksa koneksi lalu tekan tombol "Coba Lagi" |
| Peringatan `RenderFlex overflowed` | Ukuran jendela terlalu sempit | Gunakan `Expanded` atau `LayoutBuilder` |
| Pesan `No pubspec.yaml` | Perintah dijalankan pada folder keliru | Pindah ke folder yang memiliki `pubspec.yaml` |

## 9. Riwayat Versi

| Komponen | Versi |
|:--|:--|
| Aplikasi | 1.0.0-rc.1 |
| Flutter | 3.47.9 stable |
| Dart | 3.13.7 |
| Tanggal penyusunan | 17 Desember 2026 |

## 10. Daftar Pemeriksaan Dokumen

- [x] Perintah dapat diikuti dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder sudah sesuai repositori.
- [x] Data uji dijelaskan tanpa membuka kredensial sebenarnya.
- [x] Tangkapan layar berasal dari versi aplikasi yang diuji.
- [x] Keterbatasan pengujian ditulis apa adanya.
- [x] Tidak ada token, sandi, maupun data pribadi.