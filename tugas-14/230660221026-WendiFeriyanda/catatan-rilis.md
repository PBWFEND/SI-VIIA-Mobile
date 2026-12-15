# Catatan Rilis SI RAKUS — Versi 1.0.0

**Tanggal:** 14 Desember 2026  
**Platform:** Android  
**Framework:** Flutter 3.47.5 stable  
**Dart:** 3.13.4

## 1. Ringkasan rilis

Versi 1.0.0 merupakan versi integrasi SI RAKUS yang menyatukan modul katalog REST API (Tugas 9), integrasi data JSONPlaceholder (Tugas 10), dan pemindaian barcode/QR (Tugas 11) ke dalam satu aplikasi Flutter.

## 2. Fitur yang tersedia

### 2.1 Katalog REST API
- Mengambil data katalog latihan melalui GET.
- Mengirim data buku contoh melalui POST.
- Mencari berdasarkan judul, penulis, atau kode barcode.
- Menampilkan keadaan loading, error, katalog kosong, dan hasil pencarian kosong.
- Menyediakan refresh dan validasi formulir.

### 2.2 Integrasi JSONPlaceholder
- Mengambil data dari endpoint `/users` dan `/posts`.
- Menggabungkan data menggunakan relasi `userId`.
- Menampilkan hasil sebagai aktivitas simulasi.
- Menyatakan dengan jelas bahwa data bukan riwayat peminjaman asli atau data Libsys.

### 2.3 Pemindaian barcode/QR
- Menggunakan kamera perangkat Android.
- Membaca barcode atau QR Code.
- Menampilkan kode hasil scan.
- Meneruskan kode ke pencarian katalog.

### 2.4 Penyempurnaan UI/UX
- Satu halaman beranda sebagai akses ke tiga modul.
- Konsistensi tema, kartu, tombol, input, dan ikon.
- Responsivitas pada beranda dan katalog.
- Formulir katalog yang dapat digulir dan menyesuaikan area layar.
- Umpan balik loading, error, retry, empty state, dan hasil pencarian kosong.

## 3. Informasi lingkungan dan build

| Item | Hasil |
|---|---|
| Flutter | 3.47.5 stable |
| Dart | 3.13.4 |
| Gradle Wrapper | 9.3.1-bin |
| Android SDK Platform-Tools | 37.0.3 |
| Paket pemindai | `mobile_scanner` 7.5.0 |
| APK Debug | Berhasil dibuat; 169.632.422 byte berdasarkan pemeriksaan `dir` |
| APK Release | Berhasil dibuat; output Flutter menampilkan 64,3 MB |
| Instalasi APK Release | Berhasil dipasang di HP Android menurut konfirmasi pengguna |

Lokasi file hasil build di komputer:

```text
build\app\outputs\flutter-apk\app-debug.apk
build\app\outputs\flutter-apk\app-release.apk
```

## 4. Validasi kualitas

- `flutter analyze`: tidak ditemukan error; terdapat dua info lint terkait nama file `halaman-api.dart` dan `service-api.dart` yang belum menggunakan format `snake_case`.
- `flutter test`: 19 tes lulus.
- Build APK Debug: berhasil.
- Build APK Release: berhasil.
- Instalasi APK Release pada HP Android: berhasil menurut konfirmasi pengguna.
- Pengujian fungsional pada HP fisik, termasuk pemindaian kode contoh, dilaporkan berhasil.

## 5. Batasan yang diketahui

1. API katalog yang digunakan merupakan API simulasi, bukan Libsys.
2. JSONPlaceholder merupakan sumber data simulasi, bukan transaksi peminjaman perpustakaan sesungguhnya.
3. Cache data POST pada katalog bersifat sementara selama aplikasi berjalan dan bukan penyimpanan permanen setelah aplikasi ditutup.
4. Emulator Pixel 7 API 37 sangat lambat pada laptop dengan RAM sekitar 3,8 GB. Pengujian fungsional akhir karena itu dilakukan pada HP Android fisik.
5. APK Release dibuat dan dikonfirmasi berhasil dipasang di HP. APK tidak disertakan dalam ZIP dokumentasi ini; salin file APK dari lokasi build apabila dosen meminta file tersebut.

## 6. Catatan penggunaan

Aplikasi ini merupakan hasil pembelajaran dan simulasi integrasi API. Aplikasi tidak boleh dipresentasikan sebagai sistem perpustakaan Libsys atau sistem transaksi peminjaman yang sesungguhnya.
