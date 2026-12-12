# Dokumentasi Penggunaan SiLapor Kampus

Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA

Dokumen ini membantu orang lain menyiapkan dan menjalankan aplikasi tanpa bantuan penulis. Semua perintah di bawah pernah saya jalankan di mesin pengembangan saya (Windows, PowerShell), bukan di lingkungan yang masih bersih. Bagian yang belum teruji tertulis di bagian Batasan.

## 1. Ringkasan aplikasi

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | SiLapor Kampus |
| Masalah yang diselesaikan | Laporan kerusakan fasilitas kampus (proyektor, AC, keran, kursi) selama ini lewat pesan berantai atau lisan, mudah terlewat, sering ganda, dan pelapor tidak tahu perkembangannya |
| Pengguna utama | Dina (mahasiswa pelapor) dan Pak Asep (petugas sarana dan prasarana) |
| Fungsi utama pada versi ini | Melihat daftar laporan dengan status, memfilter menurut status, membuat laporan dengan validasi dan foto opsional, membuka detail, dan mengubah status (simulasi petugas) |
| Versi yang didokumentasikan | `1.0.0-rc.1` |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| Flutter SDK | 3.48.0-0.5.pre (channel beta) | `flutter --version` |
| Dart | 3.14.0 (build 3.14.0-95.2.beta). Pada `pubspec.yaml`: `>=3.0.0 <4.0.0` | `dart --version` |
| Android SDK | Terpasang lewat Android Studio, dan lisensi sudah diterima | `flutter doctor` |
| Emulator atau perangkat | Emulator Pixel 6, API 33 (diuji). Chrome untuk web | `flutter devices` |
| Akses API | Internet ke `jsonplaceholder.typicode.com` lewat HTTPS. Tidak memerlukan kunci | Buka alamat itu di peramban |
| Akun uji | Tidak ada. Aplikasi belum memakai login | - |

Project diuji pada Flutter channel beta. Hasil pada channel stable belum diketahui.

## 3. Cara menjalankan

Kode aplikasi berada di folder `tugas-14/230660221002-galih-permana-sidik/`. Folder `tugas-15/` hanya berisi dokumentasi dan bukti.

```powershell
git clone https://github.com/PBWFEND/SI-VIIA-Mobile.git
cd SI-VIIA-Mobile
git checkout 230660221002
cd tugas-14\230660221002-galih-permana-sidik
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
flutter run -d <id-emulator>
flutter build apk --release
```

Ganti `<id-emulator>` dengan id dari `flutter devices`, misalnya `emulator-5554`.

Hasil yang saya catat:

| Perintah | Hasil | Catatan |
|:---------|:------|:--------|
| `flutter pub get` | Berhasil | Mengunduh `http`, `image_picker`, dan dependensinya |
| `flutter analyze` | No issues found! | Sekitar 34 detik |
| `flutter test` | 77 tes lulus | Ditambah 3 tes aksesibilitas yang dijalankan terpisah |
| `flutter run -d chrome` | Berjalan | Alamat lokal ditampilkan di terminal |
| `flutter build web --release` | Berhasil | Sekitar 387 detik. Peringatan "Wasm dry run" bukan kegagalan |
| `flutter build apk --release` | Berhasil, 49,5 MB | Percobaan pertama gagal, Flutter mengulang otomatis dan berhasil. APK di `build\app\outputs\flutter-apk\app-release.apk` |

Memasang APK ke emulator: `flutter install -d <id-emulator>`. Cara menyeret APK ke jendela emulator pernah gagal dengan pesan "Failed to start adb", jadi gunakan `flutter install`.

Bila folder `android` atau `web` tidak ada setelah clone, buat dengan `flutter create . --platforms web,android`, lalu hapus `test/widget_test.dart` jika terbentuk (berkas itu menguji `MyApp` yang tidak ada), dan tambahkan izin internet seperti pada bagian 6.

## 4. Akun dan data uji

| Jenis | Nilai | Keterangan |
|:------|:------|:-----------|
| Akun uji | Tidak ada | Belum ada login |
| Kredensial uji | Tidak ada | Tidak ada token, kata sandi, atau kunci API pada source |
| Data awal | 10 laporan dari `/posts?_limit=10`, nama pelapor dari `/users` | Status disimulasikan dari id laporan: kelipatan 5 Selesai, kelipatan 2 Diproses, sisanya Menunggu. Hasil awal: Menunggu 4, Diproses 4, Selesai 2 |
| Mengatur ulang data | Tutup dan buka lagi aplikasi | Laporan baru dan status yang diubah hanya hidup selama aplikasi berjalan |

Data uji untuk form: lokasi `Ruang 6A`, kategori `AC`, tanggal hari ini, deskripsi `AC ruang 6A bocor`.

## 5. Alur penggunaan

| Langkah | Tindakan | Hasil yang terlihat | Tangkapan layar |
|:--------|:---------|:--------------------|:----------------|
| 1 | Buka aplikasi | Daftar laporan dengan chip filter "Semua (10)", Menunggu, Diproses, Selesai | `bukti-pengujian/daftar-400.png`, `emulator-apk.png` |
| 2 | Pada layar lebar | Daftar menjadi dua kolom (mulai lebar 720 px) | `bukti-pengujian/daftar-900.png` |
| 3 | Tekan tombol Buat Laporan | Form terbuka dengan lokasi, kategori, tanggal, deskripsi, email opsional, dan bagian foto | `bukti-pengujian/form.png`, `kondisi-kosong.png` |
| 4 | Tekan Kirim laporan tanpa mengisi | Pesan wajib muncul pada empat kolom | `bukti-pengujian/form-validasi.png` |
| 5 | Isi form lengkap dan kirim | Kembali ke daftar, pesan "Laporan berhasil dikirim.", laporan baru di urutan teratas berstatus Menunggu | Tidak ada tangkapan layar |
| 6 | Ketuk laporan, pilih status baru pada "Ubah status (simulasi petugas)" | Chip status di detail berubah. Setelah kembali, daftar ikut berubah | `bukti-pengujian/detail.png` |
| 7 | Tanpa internet, buka aplikasi | Pesan gagal terhubung dan tombol Coba Lagi | `bukti-pengujian/daftar-error.png` |
| 8 | Tanpa internet, kirim form terisi | Pesan "Laporan belum terkirim...", isian tetap terisi | `bukti-pengujian/kondisi-error.png` |

Tarik daftar ke bawah untuk memuat ulang. Laporan baru dan status yang diubah tetap ada setelah itu.

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai | Keterangan |
|:------------|:-------|:------|:-----------|
| Alamat API | `lib/services/sumber_data.dart` (konstanta `_host`) | `jsonplaceholder.typicode.com` | Diakses lewat HTTPS. Tes keamanan memastikan tidak ada `http://` |
| Batas waktu permintaan | `lib/services/sumber_data.dart` | 10 detik | Lewat batas ini muncul pesan server terlalu lama merespons |
| Permission internet | `android/app/src/main/AndroidManifest.xml` | `<uses-permission android:name="android.permission.INTERNET"/>` di atas tag `<application` | Wajib untuk APK rilis. Tanpa ini daftar selalu gagal dimuat di APK |
| Pemilihan foto | Paket `image_picker` | Kamera dan galeri | Saya tidak menambah konfigurasi izin khusus. Kamera dan galeri sudah dicoba (TC-10, laporan penulis), tetapi tanpa tangkapan layar |
| Titik henti tata letak | `lib/ui/halaman_daftar.dart` | 720 px | Di atas itu daftar menjadi dua kolom |
| Versi aplikasi | `pubspec.yaml` | `1.0.0-rc.1+1` | |

## 7. Batasan

| Batasan | Penjelasan | Target yang sudah diuji | Target yang belum diuji |
|:--------|:-----------|:------------------------|:------------------------|
| Data tidak permanen | JSONPlaceholder tidak menyimpan data. Laporan baru dan status disimpan di memori | Perilaku selama aplikasi berjalan (muat ulang tetap menjaga data) | Penyimpanan setelah aplikasi ditutup (memang belum ada) |
| Belum ada login dan peran | Siapa pun dapat mengubah status. Daftar menampilkan semua laporan | Ubah status di Chrome dan emulator | Pemisahan mahasiswa dan petugas |
| Platform | Pengujian manual terbatas | Chrome, emulator Pixel 6 API 33 | Ponsel fisik, iOS, desktop, Flutter channel stable |
| Foto | Pratinjau dan tampil di detail dibuat, foto tidak dikirim ke server | Bagian foto kosong | Pengambilan foto nyata dari kamera dan galeri, izin perangkat |
| Aksesibilitas | Diukur dengan pedoman Flutter pada lebar 400 dp | Target sentuh, label, kontras (tes otomatis) | TalkBack dan ukuran font terbesar (laporan penulis, TC-16, tanpa tangkapan layar) |
| Fitur belum ada | F-04 laporan serupa, F-07 pencarian, F-08 batal, F-09 filter kategori, F-10 notifikasi, status Ditolak, catatan penanganan | - | - |

## 8. Pemecahan masalah

Semua gejala di bawah pernah saya alami selama pengerjaan.

| Gejala | Kemungkinan penyebab | Tindakan |
|:-------|:---------------------|:---------|
| `Couldn't resolve the package 'http'` | Dependensi belum terpasang | `flutter pub get` di folder project yang benar. Bila perlu `flutter pub add http` |
| `This project is not configured for the web` | Folder `web` belum dibuat | `flutter create . --platforms web` |
| `Test directory "test" not found` | Perintah dijalankan di folder yang salah | Pindah ke folder yang berisi `pubspec.yaml` |
| `Tee-Object` gagal: `DirectoryNotFoundException` | Folder tujuan, misalnya `bukti-build`, belum ada | `mkdir` folder itu dulu |
| Tombol Buat Laporan tidak membuka form | Tipe route tidak cocok dengan `pushNamed<Laporan>` (sudah diperbaiki di rc.1) | Pastikan `MaterialPageRoute<Laporan>` pada route form di `lib/main.dart`, lalu hot restart (huruf R besar), bukan hot reload |
| Daftar selalu "Tidak dapat terhubung ke server" di APK | Izin INTERNET belum ada di `AndroidManifest.xml` | Tambahkan izin pada bagian 6, lalu build ulang APK |
| `flutter build apk` gagal pada percobaan pertama dengan galat jalur berkas di folder `build` | Dugaan: jalur project panjang atau folder terkunci proses lain | Biarkan Flutter mengulang. Bila berulang, pindahkan project ke jalur pendek seperti `C:\dev\silapor` |
| Menyeret APK ke emulator: "Failed to start adb" | Emulator tidak menemukan `adb` | Gunakan `flutter install -d <id-emulator>` |

## 9. Versi

| Komponen | Versi |
|:---------|:------|
| Aplikasi | 1.0.0-rc.1 |
| Flutter | 3.48.0-0.5.pre (beta) |
| Dart | 3.14.0 |
| Tanggal dokumentasi | 12 Desember 2026 |

## 10. Daftar periksa dokumentasi

- [x] Perintah ditulis dari awal sampai menjalankan aplikasi.
- [x] Nama berkas dan folder sesuai repository.
- [x] Tidak ada akun atau kredensial yang perlu dijelaskan, dan tidak ada yang tertulis.
- [x] Tangkapan layar berasal dari versi 1.0.0-rc.1 (kecuali langkah 5 yang tidak difoto).
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi asli, atau data pribadi.
- [x] Satu orang selain penulis mencoba mengikuti dokumentasi ini.
