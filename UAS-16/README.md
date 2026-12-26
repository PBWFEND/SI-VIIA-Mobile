# UAS-16 — Project Akhir Aplikasi Penjualan Warung

**Nama:** Amelia Oktaviani
**NIM:** 230660221127
**Kelas:** SI-VIIA
**Program Studi:** Sistem Informasi
**Mata Kuliah:** Pemrograman Berbasis Framework

## Deskripsi Project

Aplikasi Penjualan Warung merupakan aplikasi berbasis Flutter untuk membantu pengelolaan data barang pada usaha warung. Aplikasi menyediakan fitur pengelolaan barang, validasi input, pengelolaan foto produk, dan penyimpanan data secara lokal.

## Fitur Aplikasi

1. Menampilkan daftar barang.
2. Menambahkan barang baru.
3. Mengedit data barang.
4. Menghapus barang dengan konfirmasi.
5. Memvalidasi nama, kategori, harga, dan stok barang.
6. Menambahkan foto produk dari galeri.
7. Menampilkan status stok: Habis, Stok Menipis, dan Tersedia.
8. Menyimpan data menggunakan SharedPreferences agar tetap tersedia setelah aplikasi dibuka kembali.

## Teknologi

- Flutter
- Bahasa pemrograman Dart
- SharedPreferences
- Image Picker

## Struktur Project

```text
UAS-16/
├── README.md
├── laporan-project.md
├── bukti-pengujian/
└── final-app/
    ├── lib/
    ├── test/
    ├── pubspec.yaml
    └── pubspec.lock
```

## Cara Menjalankan Aplikasi

1. Pastikan Flutter dan Dart sudah terpasang.
2. Buka terminal pada folder `final-app`.
3. Jalankan perintah:

```bash
flutter pub get
flutter run
```

## Pemeriksaan dan Pengujian

Pemeriksaan kode dilakukan menggunakan:

```bash
flutter analyze
```

Hasil: **No issues found!**

Pengujian otomatis dilakukan menggunakan:

```bash
flutter test
```

Hasil: **2 pengujian berhasil (All tests passed).**

## Keterbatasan

- Data disimpan secara lokal pada perangkat menggunakan SharedPreferences.
- Data belum tersinkronisasi dengan server atau layanan cloud.
- Fitur pemilihan foto memerlukan izin akses galeri pada perangkat.

## Pernyataan Penggunaan AI

ChatGPT digunakan sebagai alat bantu untuk memahami konsep, menyusun dokumentasi, dan membantu proses pemeriksaan serta pengujian. Implementasi, penyesuaian, dan verifikasi akhir dilakukan oleh mahasiswa.
