# Dokumentasi Penggunaan SI-FASKAM

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|---|---|
| Nama aplikasi | SI-FASKAM |
| Masalah yang diselesaikan | Membantu pengguna menyampaikan pengaduan fasilitas. |
| Pengguna utama | Pengguna fasilitas yang ingin menyampaikan pengaduan. |
| Fungsi utama | Membuat, melihat, mengubah, dan menghapus pengaduan; melihat detail; memilih foto; REST API; dan integrasi data. |
| Versi yang didokumentasikan | 1.0.0+1 |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|---|---|---|
| Flutter SDK | 3.47.3 stable | `flutter --version` |
| Dart | 3.13.3 stable | `dart --version` |
| Android SDK | Belum diverifikasi | `flutter doctor` |
| Emulator atau perangkat | Chrome pada Windows | `flutter devices` |
| Akses API | Koneksi internet | `https://jsonplaceholder.typicode.com` |
| Akun uji | Tidak diperlukan | Aplikasi tidak menggunakan login |

## 3. Cara Menjalankan

Pastikan Flutter dan Git sudah terpasang. Buka terminal pada folder repository.

Masuk ke folder project:
- `cd si_faskam_app`

Instal dependency:
- `flutter pub get`

Periksa kode:
- `flutter analyze`
- `flutter test`

Jalankan aplikasi di Chrome:
- `flutter run -d chrome`

Hasil pengujian pada 26 Desember 2026:
- `flutter pub get`: berhasil.
- `flutter analyze`: tidak ada error, terdapat 7 info penamaan file.
- `flutter test`: 7 test berhasil.
- `flutter run -d chrome`: aplikasi berhasil dibuka.

Perintah Android `flutter run -d <id_perangkat>` dan build `flutter build apk --release` belum diuji.


## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|---|---|---|
| Akun uji | Tidak diperlukan | Aplikasi tidak menggunakan login. |
| Kredensial uji | Tidak ada | Tidak menggunakan token atau kata sandi. |
| Data awal | Data contoh pengaduan | Ditampilkan pada halaman utama. |
| Data API | JSONPlaceholder | Digunakan sebagai data demonstrasi. |

Catatan: data pengaduan utama masih dikelola dalam memori aplikasi dan belum menggunakan penyimpanan permanen.

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang terlihat | Tangkapan layar |
|---|---|---|---|
| 1 | Buka aplikasi SI-FASKAM. | Halaman utama tampil. | 01-halaman-utama.png |
| 2 | Pilih Buat Pengaduan. | Form pengaduan tampil. | 02-form-pengaduan.png |
| 3 | Isi data dan kirim pengaduan. | Halaman konfirmasi muncul. | 03-konfirmasi.png |
| 4 | Kirim form dalam keadaan kosong. | Validasi tampil dan pengiriman ditolak. | 04-validasi-kosong.png |
| 5 | Buka halaman Integrasi Data. | Data API berhasil ditampilkan. | 05-integrasi-data.png |
| 6 | Buka halaman REST API. | Data API berhasil ditampilkan. | 06-rest-api.png |
| 7 | Pilih foto dari galeri. | Foto tampil pada form. | 07-pilih-foto.png |

Catatan: screenshot akan ditambahkan setelah dokumentasi selesai.


## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai contoh | Keterangan |
|---|---|---|---|
| Alamat API REST | `lib/service-api.dart` | `https://jsonplaceholder.typicode.com` | Digunakan untuk komunikasi REST API. |
| Alamat API integrasi | `lib/services/service-integrasi.dart` | `https://jsonplaceholder.typicode.com` | Digunakan untuk mengambil data pengguna dan pengaduan. |
| Permission foto | `image_picker` | Akses galeri atau kamera | Mengikuti izin platform yang digunakan. |
| Dependency | `pubspec.yaml` | `http`, `image_picker` | Library pendukung aplikasi. |

Tidak ada token atau kredensial rahasia yang perlu dicantumkan.

## 7. Batasan

| Batasan | Penjelasan | Target yang sudah diuji | Target yang belum diuji |
|---|---|---|---|
| Platform | Pengujian aplikasi dilakukan melalui Chrome pada Windows. | Chrome | Android dan iOS |
| Penyimpanan | Data pengaduan utama masih dikelola dalam memori aplikasi. | Alur pengaduan di Chrome | Penyimpanan setelah aplikasi dimulai ulang |
| REST API | Menggunakan data demonstrasi JSONPlaceholder. | Chrome | Kondisi API gagal |
| Foto | Pemilihan foto berhasil dicoba. | Chrome | Kamera secara terpisah dan Android |
| Build | APK release belum diuji. | Belum ada | Android APK release |

## 8. Pemecahan Masalah

| Gejala | Kemungkinan penyebab | Tindakan |
|---|---|---|
| `flutter pub get` gagal | Koneksi internet atau dependency bermasalah. | Periksa koneksi internet dan jalankan kembali `flutter pub get`. |
| Perangkat tidak terdeteksi | Perangkat belum terhubung atau Android SDK belum lengkap. | Periksa `flutter doctor` dan `flutter devices`. |
| Data API tidak muncul | Koneksi internet atau layanan API bermasalah. | Periksa koneksi dan coba muat ulang halaman. |
| Foto tidak dapat dipilih | Izin akses atau dukungan platform bermasalah. | Periksa izin galeri atau kamera. |
| Aplikasi tidak berjalan di Chrome | Konfigurasi Flutter atau Chrome bermasalah. | Periksa `flutter doctor`, lalu coba `flutter run -d chrome`. |


## 9. Versi

| Komponen | Versi |
|---|---|
| Aplikasi | 1.0.0+1 |
| Flutter | 3.47.3 stable |
| Dart | 3.13.3 stable |
| Tanggal dokumentasi | 26 Desember 2026 |

## 10. Daftar Periksa Dokumentasi

- [x] Perintah instalasi dependency dan pemeriksaan project telah dijalankan.
- [x] Nama berkas dan folder sesuai project.
- [x] Data uji dijelaskan tanpa kredensial rahasia.
- [ ] Tangkapan layar sesuai versi aplikasi yang diuji.
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi, atau data pribadi.
- [ ] Dokumentasi telah dicoba oleh orang selain penulis.

Catatan: tangkapan layar dan uji dokumentasi oleh orang lain akan dilengkapi kemudian.

