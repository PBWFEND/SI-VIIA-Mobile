# UAS Pertemuan 16 — Project Akhir SI RAKUS

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama:** Wendi Feriyanda  
**NIM:** 230660221026  
**Kelas:** SI-VIIA  
**Project:** SI RAKUS (Sistem Rak Kampus)  
**Versi aplikasi:** 1.0.0  
**Framework:** Flutter 3.47.5 stable  
**Dart:** 3.13.4  
**Pembaruan dokumentasi:** 15 Desember 2026

## 1. Deskripsi

SI RAKUS adalah aplikasi mobile berbasis Flutter yang mengintegrasikan tiga modul pembelajaran Pemrograman Aplikasi Bergerak ke dalam satu aplikasi. Pengguna dapat membuka katalog buku latihan yang menggunakan REST API, melihat integrasi data simulasi dari JSONPlaceholder, serta memindai barcode/QR untuk meneruskan kode ke pencarian katalog.

Aplikasi ini merupakan prototipe pembelajaran. Aplikasi **belum terhubung ke Libsys atau database perpustakaan kampus**, dan data yang ditampilkan pada modul API bukan data koleksi maupun transaksi perpustakaan yang sebenarnya.

## 2. Fitur

| Modul | Fungsi |
|---|---|
| Beranda SI RAKUS | Menjadi halaman awal dan navigasi menuju tiga modul. |
| Katalog Buku — Tugas 9 | Mengambil data dengan HTTP GET, menampilkan informasi buku, mencari berdasarkan judul/penulis/kode barcode, dan mengirim data latihan melalui POST. |
| Integrasi Data — Tugas 10 | Mengambil data `users` dan `posts` dari JSONPlaceholder, kemudian menggabungkannya berdasarkan `userId`. |
| Pindai Barcode — Tugas 11 | Membaca barcode/QR menggunakan kamera perangkat melalui `mobile_scanner`, lalu meneruskan kode ke halaman katalog. |
| UI responsif — Tugas 14 | Menyesuaikan susunan beranda dan katalog dengan lebar ruang yang tersedia. |

### Catatan tentang data

- Katalog menggunakan endpoint latihan `https://api.restful-api.dev/objects`.
- Modul integrasi menggunakan `https://jsonplaceholder.typicode.com/users` dan `https://jsonplaceholder.typicode.com/posts`.
- Data `posts` adalah aktivitas/post simulasi, bukan riwayat peminjaman atau pengembalian buku.
- Data yang dikirim melalui POST merupakan latihan API. Cache di aplikasi tidak boleh dianggap sebagai penyimpanan permanen perpustakaan.

## 3. Struktur pengumpulan

Folder ini mengikuti struktur pengumpulan UAS-16:

```text
UAS-16/
├── README.md
├── final-app/
│   ├── README.md
│   ├── pubspec.yaml
│   ├── pubspec.lock
│   ├── lib/
│   ├── test/
│   ├── android/
│   └── berkas project Flutter lainnya
├── laporan-project.md
└── bukti-pengujian/
    ├── README.md
    ├── ringkasan-hasil-pemeriksaan.md
    ├── skenario-pengujian.md
    └── tangkapan layar dan output pengujian
```

`final-app/` pada folder pengumpulan harus berisi source code Flutter lengkap. Paket dokumentasi ini hanya menyertakan `final-app/README.md`; source code final yang sudah kamu siapkan tetap dipertahankan dan diletakkan di folder `final-app/` yang sama.

## 4. Prasyarat

Lingkungan yang digunakan dalam pengembangan dan pengujian:

- Windows 11 64-bit.
- Flutter 3.47.5 stable dan Dart 3.13.4.
- Android Studio/Android SDK untuk build Android.
- Perangkat Android fisik dan izin kamera untuk menguji pemindai barcode.
- Koneksi internet untuk mengakses API latihan.

Versi paket yang tercatat ketika dependency diselesaikan antara lain `http 1.6.0`, `mobile_scanner 7.5.0`, dan `cupertino_icons 1.0.9`. Versi yang digunakan project tetap mengikuti `pubspec.yaml` dan `pubspec.lock` di `final-app/`.

## 5. Instalasi dan menjalankan aplikasi

Buka terminal pada folder `UAS-16/final-app/` yang berisi `pubspec.yaml`, lalu jalankan:

```bash
flutter --version
flutter pub get
flutter analyze
flutter test
flutter devices
```

Untuk menjalankan aplikasi pada perangkat yang terdeteksi:

```bash
flutter run -d <device_id>
```

Ganti `<device_id>` dengan ID yang ditampilkan oleh `flutter devices`. Untuk membuat APK Release:

```bash
flutter build apk --release
```

Hasil build Flutter berada di:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Untuk menggunakan pemindai, jalankan aplikasi pada perangkat Android yang mempunyai kamera dan berikan izin kamera saat diminta. Untuk modul katalog dan integrasi data, pastikan perangkat terhubung ke internet.

## 6. Ringkasan hasil verifikasi

Hasil yang telah tercatat selama finalisasi project:

| Pemeriksaan | Hasil |
|---|---|
| `flutter pub get` | Berhasil. Terminal menampilkan `Got dependencies!`. |
| `flutter analyze` | Tidak ada error. Terdapat dua pesan `info` mengenai penamaan file `halaman-api.dart` dan `service-api.dart` agar mengikuti `lower_case_with_underscores`. |
| `flutter test` | 19 test lulus (`All tests passed!`). |
| Build APK Debug | Berhasil; ukuran file yang tercatat sekitar 169.632.422 byte. |
| Build APK Release | Berhasil; output Flutter mencatat ukuran sekitar 64,3 MB. |
| Instalasi APK Release | Berhasil dipasang pada HP Android fisik; versi aplikasi yang tampil adalah 1.0.0. |
| Pemindaian barcode/QR | Berhasil membaca kode uji `DEMO-RAKUS-BOOK-001` pada HP fisik. |
| Responsif | Diperiksa pada lebar 400 px dan 900 px. Lebar 400 px menggunakan susunan satu kolom, sedangkan 900 px menggunakan dua kolom. |

Rincian skenario dan bukti visual tersedia di folder `bukti-pengujian/`. Dua pesan `info` pada analyzer merupakan saran konvensi penamaan file, bukan error analisis. Hasil pemeriksaan lengkap tetap dapat diulang dari source code final.

## 7. Batasan aplikasi

1. Katalog belum terhubung ke API atau database Libsys.
2. JSONPlaceholder berisi data simulasi sehingga tidak mewakili transaksi perpustakaan.
3. POST digunakan untuk latihan pengiriman data. Data/cache pada sisi aplikasi tidak dijadikan database persisten.
4. Pemindaian membutuhkan perangkat dengan kamera dan izin kamera.
5. Pengujian ketahanan ketika jaringan/API tidak tersedia belum dilakukan dan dicatat sebagai belum diuji.
6. Emulator Android pada laptop pengembang mengalami kendala performa; karena itu pengujian fungsional dan instalasi APK Release dilakukan menggunakan HP Android fisik.

## 8. Deklarasi Penggunaan AI

Dalam pengerjaan project SI RAKUS, saya menggunakan ChatGPT dan OpenCode sebagai alat bantu pembelajaran dan pengembangan aplikasi.

ChatGPT digunakan untuk membantu memahami instruksi tugas, membahas rancangan dan alur fitur, memberikan penjelasan serta saran kode, membantu proses troubleshooting, dan menyusun serta meninjau dokumentasi project. OpenCode digunakan untuk membantu menelusuri struktur dan kode program, memeriksa konfigurasi project, memberikan bantuan dalam proses perbaikan kode, serta menganalisis log ketika terjadi kendala.

Hasil bantuan AI tidak langsung dianggap benar atau digunakan tanpa pemeriksaan. Saya tetap bertanggung jawab memahami kode yang digunakan, meninjau perubahan, menjalankan aplikasi dan pengujian, serta memastikan seluruh informasi dalam dokumentasi sesuai dengan hasil pengerjaan yang sebenarnya.

## 9. Pengumpulan

Simpan folder `UAS-16/` pada root repository kelas `PBWFEND/SI-VIIA-Mobile`, pada branch NIM `230660221026`. Pastikan folder `final-app/` berisi source Flutter lengkap, seluruh bukti dapat dibuka, lalu lakukan commit, push, dan buat Pull Request sesuai instruksi UAS-16.
