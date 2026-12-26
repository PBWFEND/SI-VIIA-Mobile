# SI-FASKAM – Project Akhir UAS

Aplikasi pengaduan fasilitas kampus berbasis Flutter.

## Struktur Folder
- `final-app/` – Source code aplikasi Flutter.
- `laporan-project.md` – Laporan project akhir.
- `bukti-pengujian/` – Dokumentasi hasil pengujian aplikasi.

## Persyaratan
- Flutter SDK
- Dart SDK
- Google Chrome

## Cara Menjalankan
1. Masuk ke folder aplikasi:
   `cd final-app`
2. Ambil dependency:
   `flutter pub get`
3. Jalankan aplikasi:
   `flutter run -d chrome`

## Fitur Utama
- Menampilkan daftar pengaduan.
- Menambah pengaduan melalui formulir.
- Validasi input formulir.
- Konfirmasi pengaduan.
- Mengubah dan menghapus data pengaduan.
- Menampilkan data melalui REST API.
- Integrasi data pengguna dan pengaduan.
- Memilih foto dari galeri.

## Dependency
- `http: ^1.6.0`
- `image_picker: ^1.1.2`

## Versi
1.0.0+1

## Keterbatasan
- Data pengaduan utama masih disimpan sementara di memori aplikasi.
- Pengujian dilakukan pada Chrome, belum pada perangkat Android.
- Pengujian kamera dan kondisi API offline belum dilakukan.
