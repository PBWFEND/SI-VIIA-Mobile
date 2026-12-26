# Aplikasi Pengelolaan Surat Masuk UKM

## 1. Deskripsi Project

Aplikasi Pengelolaan Surat Masuk UKM merupakan aplikasi berbasis Flutter yang digunakan untuk membantu pencatatan dan pengelolaan surat masuk pada organisasi UKM.

Aplikasi ini menyediakan fitur pengelolaan data surat, pencarian, perubahan status pemeriksaan, pengambilan foto surat melalui kamera, serta integrasi data menggunakan API.

## 2. Teknologi dan Versi

| Komponen | Versi atau Keterangan |
|---|---|
| Flutter | 3.47.4 |
| Dart | 3.13.3 |
| Android SDK | Platform 36 |
| Versi aplikasi | 1.0.0+1 |
| HTTP | ^1.6.0 |
| Image Picker | ^1.2.4 |
| API | JSONPlaceholder |

## 3. Persyaratan

Sebelum menjalankan aplikasi, pastikan perangkat telah memiliki:
- Flutter SDK.
- Dart SDK yang sesuai dengan Flutter.
- Android SDK jika menjalankan aplikasi pada Android.
- Google Chrome jika menjalankan aplikasi pada Web.
- Visual Studio Code atau editor lain yang mendukung Flutter.

## 4. Cara Menjalankan Aplikasi

Buka terminal pada folder `final-app`, kemudian jalankan perintah berikut.

### Mengunduh Dependensi

```bash
flutter pub get
```

### Menjalankan Aplikasi pada Chrome

```bash
flutter run -d chrome
```

### Menjalankan Aplikasi pada Android

```bash
flutter devices
flutter run
```

## 5. Fitur Utama

1. Menampilkan daftar surat masuk.
2. Menambahkan data surat masuk.
3. Mengubah data surat masuk.
4. Menghapus data surat masuk.
5. Mencari surat berdasarkan judul atau pengirim.
6. Mengubah status pemeriksaan surat.
7. Mengambil foto surat menggunakan kamera.
8. Mengambil data melalui API menggunakan HTTP GET.
9. Mengirim data melalui API menggunakan HTTP POST.
10. Menggabungkan data dari beberapa endpoint API.
11. Menampilkan kondisi loading, error, dan empty state pada halaman integrasi.

## 6. Struktur Folder

```text
final-app/
├── android/
├── ios/
├── lib/
├── linux/
├── macos/
├── test/
├── web/
├── windows/
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 7. Pengujian

Pengujian aplikasi telah dilakukan pada:
- Google Chrome.
- Perangkat Samsung Galaxy A03s dengan Android 13.
- Flutter Analyze dengan hasil `No issues found!`.
- Lima widget test berhasil.
- Pembuatan dan pemasangan APK release.

Bukti pengujian disertakan pada folder `bukti-pengujian`.

## 8. Keterbatasan Aplikasi

1. Data surat pada repository masih disimpan sementara di memori aplikasi sehingga tidak bertahan setelah aplikasi dimulai ulang.
2. API yang digunakan adalah JSONPlaceholder untuk simulasi. Data POST tidak tersimpan secara permanen pada server.
3. Pengujian aksesibilitas khusus, seperti pengukuran ukuran target sentuh dan rasio kontras, belum dilakukan.
4. Pengujian Android dilakukan pada perangkat Samsung Galaxy A03s dan belum mencakup berbagai perangkat.

## 9. Pemanfaatan AI

ChatGPT digunakan sebagai alat bantu untuk memahami materi Flutter, mencari solusi ketika mengalami kendala, memberikan arahan pengerjaan, serta membantu penyusunan dokumentasi. Hasil bantuan diperiksa dan disesuaikan dengan kondisi project serta hasil pengujian yang sebenarnya.
