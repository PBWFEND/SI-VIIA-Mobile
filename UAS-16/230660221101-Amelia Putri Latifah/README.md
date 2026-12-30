# UAS — Project Akhir Individu: PresenGo (Final Release M10)

- **Nama:** Amelia Putri Latifah
- **NIM:** 230660221101
- **Kelas:** SI-VIIA
- **Repository:** `SI-VIIA-Mobile` (`branch`: `230660221101`)
- **Folder Pengumpulan:** `UAS-16/`

## Deskripsi Project
**PresenGo** adalah aplikasi pengelolaan daftar, pengajuan, kehadiran, bukti kehadiran, dan pemantauan status kegiatan organisasi berbasis Flutter. Aplikasi ini menggabungkan satu model data bersama (`PengajuanPresensi`, `StatusPengajuan`, `StatusKehadiran`, `KeadaanData`, `LampiranBukti`), satu repository terpusat (`PresenGoRepository`), validasi input & keamanan praktis (`ValidasiPresensi`, `PenyimpananTokenAman`), tata letak responsif dengan `LayoutBuilder` (titik henti `>= 720 px`), pemisahan keadaan antarmuka, serta tombol aksi dengan ukuran sentuh minimal 48 dp.

## Prasyarat & Dependency
- **Flutter SDK:** Flutter 3.50.1 (channel `stable`) dan Dart SDK bawaan (`flutter --version`, `dart --version`).
- **Target & Toolchain:** Web (`chrome`) tersedia; Android SDK dan emulator AVD belum terpasang pada lingkungan pengujian saat ini (`flutter doctor`, `flutter emulators`).
- **Dependency utama:** `image_picker` (terdaftar pada `final-app/pubspec.yaml`).

## Cara Menjalankan
1. Ambil repositori dan pindah ke branch NIM:
   ```cmd
   git clone [https://github.com/PBWFEND/SI-VIIA-Mobile.git](https://github.com/PBWFEND/SI-VIIA-Mobile.git)
   cd SI-VIIA-Mobile
   git checkout 230660221101