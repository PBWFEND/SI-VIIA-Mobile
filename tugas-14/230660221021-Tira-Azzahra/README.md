# Tugas 14: Integrasi Project dan Candidate Release (v1.0.0-rc.1)

| | |
|:--|:--|
| **Nama** | Tira Azzahra |
| **NIM** | 230660221021 |
| **Kelas** | SI-VIIA |
| **Project** | SI Perpustakaan Kampus (Pengajuan Peminjaman Buku) |
| **Versi Rilis** | `1.0.0-rc.1` |

## Deskripsi Singkat

Candidate release `1.0.0-rc.1` menyatukan fitur pengajuan peminjaman buku, validasi input & sesi keamanan, daftar pengajuan, filter status, dan verifikasi detail menjadi satu alur terintegrasi pada **SI Perpustakaan Kampus**. Seluruh halaman berbagi satu kontrak model data (`PengajuanBuku` dan `enum StatusPengajuan`) serta satu sumber data (`PerpustakaanIntegrasiService`), dilengkapi tema Material 3, tata letak responsif `LayoutBuilder` (400 px dan 900 px), penanganan keadaan antarmuka (memuat, kosong, gagal), serta target sentuh minimal 48 piksel.

## Perintah Verifikasi & Cara Menjalankan

Salin folder `lib/`, `test/`, dan `pubspec.yaml` ke dalam workspace project Flutter yang memiliki konfigurasi platform (`web/`), lalu jalankan:

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
flutter build web --release