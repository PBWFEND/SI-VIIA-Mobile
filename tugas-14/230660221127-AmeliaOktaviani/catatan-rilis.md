# Catatan Rilis — Candidate Release

## 1. Informasi Versi

- Nama aplikasi: Penjualan Warung
- Versi: 1.0.0-rc.1
- Tanggal dokumentasi: 25 Desember 2026
- Pengembang: Amelia Oktaviani
- NIM: 230660221127
- Kelas: SI-VIIA
- Framework: Flutter 3.47.5
- Bahasa: Dart 3.13.4
- Target project: Web dan Android

## 2. Fitur Utama

1. Menampilkan dashboard dan daftar barang.
2. Menambahkan barang.
3. Mengubah data barang.
4. Menghapus barang dengan konfirmasi.
5. Memvalidasi input formulir.
6. Memilih dan menghapus foto produk.
7. Menampilkan status stok barang.

## 3. Perbaikan dan Penyempurnaan

- Menggunakan tema Material 3.
- Menyusun hierarki informasi pada daftar barang.
- Menambahkan validasi formulir.
- Menambahkan konfirmasi sebelum penghapusan barang.
- Menyediakan fitur pemilihan dan penghapusan foto produk.
- Menambahkan pengujian widget aplikasi.

## 4. Hasil Pemeriksaan

| Pemeriksaan | Hasil |
|---|---|
| `flutter pub get` | Berhasil |
| `flutter analyze` | No issues found |
| `flutter test` | 9 tes berhasil |
| Build APK Android | Belum dilakukan pada laptop pengembang |
| Pengujian emulator Android | Belum dilakukan |

## 5. Batasan yang Diketahui

- Build APK Android belum dapat dilakukan pada laptop pengembang karena Android SDK belum tersedia.
- Pengujian pada emulator Android masih memerlukan perangkat dengan Android SDK.
- Pengujian responsivitas pada lebar 400 piksel dan 900 piksel belum didokumentasikan.
- Pemeriksaan aksesibilitas secara menyeluruh masih diperlukan.
- Pengujian penerima aplikasi belum selesai.

## 6. Cara Menjalankan Project

Pastikan Flutter sudah terpasang, kemudian jalankan:

```powershell
flutter pub get
flutter run -d chrome
```

## 7. Perintah Pengujian dan Build

```powershell
flutter analyze
flutter test
flutter build apk --release
```

Jika build Android berhasil, file APK akan tersedia pada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 8. Keterangan Candidate Release

Versi `1.0.0-rc.1` merupakan kandidat rilis yang disiapkan untuk pemeriksaan sebelum dinyatakan sebagai versi final.

Pengujian oleh pihak lain diperlukan untuk mengetahui apakah fitur berjalan sesuai harapan, menemukan kesalahan yang mungkin belum ditemukan pengembang, dan memastikan aplikasi dapat digunakan pada lingkungan perangkat yang berbeda.

Aplikasi belum dinyatakan sebagai rilis final karena pengujian Android dan pengujian penerima masih perlu dilakukan.