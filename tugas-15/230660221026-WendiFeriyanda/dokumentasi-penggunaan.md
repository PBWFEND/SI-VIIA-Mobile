# Dokumentasi Penggunaan SI RAKUS

## 1. Ringkasan aplikasi

SI RAKUS (Sistem Rak Kampus) merupakan aplikasi mobile pembelajaran yang menggabungkan modul katalog REST API, integrasi data pengguna dan aktivitas simulasi, serta pemindaian barcode/QR untuk membantu pencarian buku berdasarkan kode.

| Informasi | Keterangan |
|---|---|
| Nama aplikasi | SI RAKUS — Sistem Rak Kampus |
| Versi yang ditampilkan pada informasi aplikasi | 1.0.0 |
| Platform | Android |
| Framework | Flutter |
| Bahasa | Dart |
| Pengguna utama | Mahasiswa/pengguna aplikasi untuk mencoba fitur katalog dan pemindaian |
| Ruang lingkup data | Data simulasi API, bukan katalog atau transaksi Libsys yang sebenarnya |

## 2. Prasyarat

### Untuk memasang APK Release

- Perangkat Android yang mendukung minimum Android API 24 (sesuai `minSdk` yang tercatat pada APK).
- Ruang penyimpanan yang cukup untuk APK sekitar 64,3 MB dan data aplikasi.
- Izin kamera untuk menggunakan pemindaian barcode/QR.
- Koneksi internet untuk mengambil data dari layanan API eksternal.

### Untuk menjalankan dari source code

Lingkungan pengembangan yang digunakan saat project dibangun:

| Komponen | Versi/keterangan |
|---|---|
| OS pengembangan | Windows 11 64-bit |
| Flutter | 3.47.5 stable |
| Dart | 3.13.4 |
| Java dari Android Studio JBR | 25.0.3 |
| Gradle Wrapper | 9.3.1 (`bin`) |
| Android SDK | API/platform 36 yang terpasang pada komputer pengembang; build juga menggunakan konfigurasi project untuk SDK Flutter |
| Android SDK Platform-Tools | 37.0.3 |
| NDK | 28.2.13676358 (dibutuhkan oleh konfigurasi build yang tercatat) |
| Package pemindai | `mobile_scanner` 7.5.0 pada dependency yang tercatat |
| HTTP client | `http` 1.6.0 pada dependency yang tercatat |

Versi di atas adalah lingkungan pengembang yang digunakan dalam proses build, bukan berarti semua versi tersebut harus dipasang pada HP pengguna akhir.

## 3. Layanan dan konfigurasi data

| Modul | Layanan/konfigurasi | Keterangan |
|---|---|---|
| Katalog REST API | `https://api.restful-api.dev/objects` | Digunakan untuk latihan GET dan POST data objek buku. Ini layanan simulasi publik, bukan database perpustakaan resmi. |
| Integrasi data | `https://jsonplaceholder.typicode.com/users` dan `https://jsonplaceholder.typicode.com/posts` | Data pengguna dan posting simulasi digabungkan berdasarkan `userId`. Bukan data peminjaman nyata. |
| Pemindai | Kamera perangkat dan package `mobile_scanner` | Hasil barcode/QR diteruskan ke pencarian katalog. |

Tidak ada token atau kata sandi yang perlu dicantumkan pada dokumentasi ini. Jangan memasukkan kredensial pribadi atau token ke repository.

## 4. Instalasi dependency dan menjalankan dari source

Buka terminal pada folder root project Flutter (folder yang berisi `pubspec.yaml`). Jalankan:

```bash
flutter --version
flutter pub get
flutter analyze
flutter test
```

Untuk menjalankan pada HP Android melalui USB:

1. Aktifkan Developer Options dan USB debugging pada HP.
2. Hubungkan HP ke laptop dengan kabel USB dan setujui dialog otorisasi debugging pada HP.
3. Periksa perangkat yang terdeteksi:

```bash
flutter devices
```

4. Jalankan aplikasi menggunakan ID perangkat yang ditampilkan:

```bash
flutter run -d <device_id>
```

Ganti `<device_id>` dengan ID HP yang muncul dari `flutter devices`. Pengujian akhir project ini menggunakan HP Android fisik. Emulator Android tidak digunakan sebagai target pengujian akhir karena keterbatasan sumber daya laptop dan performa image emulator API 37.

## 5. Cara membuat dan memasang APK Release

Dari folder root project, jalankan:

```bash
flutter build apk --release
```

File hasil build berada pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Salin APK ke HP melalui kabel USB atau media pemindahan file, lalu buka file APK dari File Manager untuk memasangnya. Perangkat mungkin meminta izin instalasi dari sumber tersebut. Pastikan APK berasal dari build project sendiri.

Build Release yang tercatat berhasil menghasilkan file sekitar 64,3 MB. Pengguna mengonfirmasi APK Release berhasil dipasang pada HP fisik.

## 6. Alur penggunaan fitur

### A. Beranda

1. Buka aplikasi SI RAKUS.
2. Beranda menampilkan tiga modul: Katalog Buku — Tugas 9, Integrasi Data — Tugas 10, dan Pindai Barcode — Tugas 11.
3. Pilih tombol pada kartu modul untuk membuka halaman yang diperlukan.

### B. Katalog Buku — Tugas 9

1. Buka menu **Buka Katalog**.
2. Aplikasi mengambil data latihan dari REST API dan menampilkan daftar buku/objek.
3. Gunakan kolom pencarian untuk mencari berdasarkan judul, penulis, atau kode barcode.
4. Gunakan tombol **Kirim Buku (POST)** untuk membuka formulir data buku.
5. Isi kolom data yang diperlukan dan kirim untuk mencoba operasi POST.
6. Perhatikan bahwa data berasal dari API simulasi. Data yang ditambahkan ke cache sesi aplikasi tidak dijamin tetap ada setelah aplikasi dimulai ulang.

### C. Integrasi Data — Tugas 10

1. Buka menu **Buka Integrasi**.
2. Aplikasi mengambil data pengguna (`users`) dan aktivitas simulasi (`posts`) dari JSONPlaceholder.
3. Data ditampilkan setelah digabungkan menggunakan nilai `userId`.
4. Keterangan pada halaman menyatakan bahwa data ini bukan riwayat peminjaman sebenarnya atau data Libsys.

### D. Pindai Barcode — Tugas 11

1. Buka menu **Buka Pemindai**.
2. Izinkan akses kamera jika diminta.
3. Arahkan kamera ke barcode/QR.
4. Setelah kode terdeteksi, periksa hasil kode pada layar.
5. Tekan **Gunakan untuk Pencarian** untuk meneruskan kode ke halaman katalog.
6. Agar buku ditemukan, data katalog simulasi harus memiliki nilai kode barcode yang sama.

Kode uji yang pernah berhasil dipindai: `DEMO-RAKUS-BOOK-001`.

## 7. Keadaan tampilan

Katalog memiliki keadaan tampilan yang perlu dibedakan:

- **Loading:** ketika data sedang diminta dari API.
- **Empty:** ketika permintaan berhasil tetapi daftar tidak memiliki data. Aplikasi menampilkan petunjuk bahwa data buku simulasi belum tersedia.
- **Error:** ketika permintaan gagal. Halaman menyediakan pesan kegagalan dan tindakan mencoba kembali sesuai implementasi.

## 8. Batasan penggunaan

1. API katalog merupakan layanan simulasi publik, bukan database Libsys atau katalog resmi perpustakaan kampus.
2. Modul integrasi memakai JSONPlaceholder. Aktivitas yang ditampilkan adalah data simulasi, bukan transaksi peminjaman.
3. Koneksi internet diperlukan untuk mengakses endpoint eksternal.
4. Data POST yang ditahan pada cache sesi aplikasi tidak dijamin bertahan setelah aplikasi ditutup/dibuka ulang.
5. Pencarian barcode hanya dapat menemukan data yang memiliki kode barcode yang sesuai.
6. Pengujian akhir dilakukan pada HP fisik. Emulator API 37 pada laptop pengembang tidak digunakan untuk pengujian akhir karena keterbatasan RAM/performa.
7. Pengujian semua kondisi jaringan gagal dan validasi setiap variasi formulir belum didokumentasikan sebagai pengujian lengkap.

## 9. Pemecahan masalah

| Gejala | Pemeriksaan/tindakan |
|---|---|
| Katalog tidak memuat data | Periksa koneksi internet dan coba muat ulang. Periksa apakah layanan REST API sedang dapat diakses. |
| Integrasi tidak menampilkan data | Periksa koneksi internet dan endpoint JSONPlaceholder. Coba muat ulang halaman. |
| Barcode tidak terdeteksi | Pastikan izin kamera diberikan, pencahayaan cukup, dan barcode berada dalam area kamera. |
| Barcode terbaca tetapi buku tidak ditemukan | Pastikan kode hasil pemindaian sama persis dengan `kodeBarcode` pada data buku. |
| Android tidak meminta kamera | Periksa izin aplikasi melalui Settings > Apps > SI RAKUS > Permissions. |
| APK tidak dapat dipasang | Pastikan file APK selesai disalin, ruang penyimpanan mencukupi, dan versi Android memenuhi minimum API 24. |

## 10. Catatan versi dan target uji

- Aplikasi: 1.0.0.
- Flutter saat build: 3.47.5 stable.
- Target uji utama: HP Android fisik.
- APK Debug berhasil dibuat.
- APK Release berhasil dibuat dan pengguna mengonfirmasi instalasi berhasil pada HP fisik.
- Pengujian emulator bukan target akhir yang digunakan.
