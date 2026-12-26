# Tugas 11 — Integrasi Fitur Perangkat

## Identitas

- **Nama:** Lala Jalaliah
- **NIM:** 230660221019
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## Deskripsi Aplikasi

Aplikasi ini merupakan penerapan fitur kamera pada aplikasi Pengelolaan Surat Masuk UKM. Kamera digunakan untuk mengambil foto surat fisik sebagai dokumentasi atau lampiran surat.

Fitur ini dibuat menggunakan Flutter dan package `image_picker`. Hasil foto dapat ditampilkan dalam bentuk preview sebelum digunakan.

## Dependency

Dependency yang digunakan pada `pubspec.yaml`:

```yaml
image_picker: ^1.2.4
```

Package `image_picker` digunakan untuk mengakses fitur pengambilan gambar dari kamera perangkat dan memperoleh hasil foto dalam bentuk `XFile`.

## Struktur Folder

```text
lib/
├── main.dart
└── services/
    └── foto_service.dart
```

- `main.dart`: menampilkan halaman pengambilan foto, loading, preview foto, dan pesan error.
- `foto_service.dart`: mengelola proses pemanggilan fitur kamera dan mengembalikan hasil foto.

## Konfigurasi Permission

Fitur kamera menggunakan package `image_picker` untuk meminta akses pengambilan foto melalui mekanisme platform yang digunakan.

Pada platform Web, akses kamera mengikuti izin browser dan dukungan perangkat. Jika pengambilan foto dibatalkan, aplikasi mempertahankan kondisi sebelumnya. Jika terjadi kesalahan, aplikasi menampilkan pesan agar pengguna dapat mencoba kembali.

## Target Verifikasi

Target pengujian adalah **Chrome/Web**.

Pengujian dilakukan menggunakan browser Google Chrome. Implementasi menggunakan `Uint8List` dan `Image.memory` untuk membaca serta menampilkan hasil foto agar kompatibel dengan platform Web.

## Cara Menjalankan

Pastikan Flutter SDK sudah terpasang. Dari folder proyek ini, jalankan perintah:

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

Aplikasi akan dijalankan melalui browser Google Chrome.

## Skenario Fitur

Aplikasi menangani beberapa kondisi berikut:

- Loading saat proses pengambilan foto berlangsung.
- Preview foto ketika pengambilan foto berhasil.
- Pembatalan pengambilan foto tanpa mengubah foto sebelumnya.
- Pesan error jika foto gagal diambil.
- Tombol untuk mencoba mengambil foto kembali.

## Batasan

Aplikasi ini merupakan demonstrasi integrasi fitur kamera. Foto hanya ditampilkan sebagai preview dan disimpan sementara dalam memori aplikasi. Foto belum disimpan secara permanen ke database atau diunggah ke server.
