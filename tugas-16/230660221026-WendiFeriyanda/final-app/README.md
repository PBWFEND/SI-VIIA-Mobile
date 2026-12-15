# SI RAKUS — Sistem Rak Kampus

Aplikasi mobile Flutter untuk mengintegrasikan tiga modul praktikum: katalog REST API, integrasi data JSONPlaceholder, dan pemindaian barcode/QR.

## Fitur

1. **Katalog REST API:** GET data katalog latihan, pencarian judul/penulis/kode barcode, dan POST data buku contoh.
2. **Integrasi JSONPlaceholder:** mengambil `users` dan `posts`, lalu mencocokkan relasi melalui `userId`.
3. **Pemindai barcode/QR:** menggunakan kamera melalui package `mobile_scanner` dan meneruskan hasil scan sebagai kata kunci awal pencarian katalog.
4. **Tampilan responsif:** beranda dan halaman katalog menyesuaikan ruang layar.

> Aplikasi ini merupakan prototipe pembelajaran dan tidak terhubung ke Libsys atau database perpustakaan kampus. Seluruh data pada endpoint yang digunakan adalah data simulasi.

## Teknologi

- Flutter 3.47.5 stable
- Dart 3.13.4
- HTTP client (`http`)
- `mobile_scanner`
- Material 3

Versi dependency yang terkunci dapat dilihat pada `pubspec.lock`.

## Menjalankan project

Jalankan dari direktori yang memuat `pubspec.yaml`:

```bash
flutter pub get
flutter run
```

Untuk memilih perangkat tertentu:

```bash
flutter devices
flutter run -d <device_id>
```

## Pemeriksaan kualitas

```bash
flutter analyze
flutter test
```

Hasil pengujian yang tercatat pada finalisasi: 19 test lulus. `flutter analyze` tidak menemukan error, dengan dua pesan `info` tentang konvensi nama file `halaman-api.dart` dan `service-api.dart`.

## Build Android Release

```bash
flutter build apk --release
```

APK dihasilkan pada `build/app/outputs/flutter-apk/app-release.apk`.

## Catatan penggunaan

- Modul katalog dan integrasi memerlukan koneksi internet.
- Pemindai memerlukan kamera serta izin akses kamera.
- Contoh kode uji barcode/QR: `DEMO-RAKUS-BOOK-001`.
- Data POST merupakan data latihan dan bukan penyimpanan katalog perpustakaan permanen.
