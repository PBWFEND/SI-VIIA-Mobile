# Dokumentasi Penggunaan — PresenGo (`1.0.0-rc.1`)

## 1. Ringkasan Aplikasi
| Bagian | Isi |
| :--- | :--- |
| Nama aplikasi | PresenGo |
| Masalah yang diselesaikan | Pengelolaan daftar, pengajuan, dan pemantauan status kegiatan/presensi organisasi secara terintegrasi dengan validasi input dan penanganan keadaan antarmuka |
| Pengguna utama | Anggota/pengaju kegiatan dan pengurus/peninjau status pengajuan organisasi |
| Fungsi utama | Melihat daftar pengajuan, memfilter berdasarkan status, membuka detail item, mengubah status pengajuan, serta menambah pengajuan baru dengan validasi form dan lampiran foto opsional |
| Versi yang didokumentasikan | `1.0.0-rc.1` |

## 2. Prasyarat
| Kebutuhan | Versi atau Ketentuan | Cara Memeriksa |
| :--- | :--- | :--- |
| Flutter SDK | Flutter 3.50.1 (Channel stable pada lingkungan uji) | `flutter --version` |
| Dart | Bundled dengan Flutter SDK | `dart --version` |
| Android SDK | Belum terpasang pada mesin pengujian saat ini | `flutter doctor` |
| Emulator atau perangkat | Belum tersedia AVD emulator; target web (`chrome`) tersedia | `flutter devices` / `flutter emulators` |
| Akses API | Menggunakan repository lokal dalam memori untuk skenario uji saat ini | Tidak memerlukan kredensial eksternal |
| Akun uji | Tidak memerlukan akun login eksternal pada mode repository lokal | Sesi dikelola melalui abstraksi penyimpanan sesi lokal |

## 3. Cara Menjalankan
Perintah berikut merujuk pada repositori dan proyek yang dikerjakan pada lingkungan pengembangan:

```cmd
git clone [https://github.com/PBWFEND/SI-VIIA-Mobile.git](https://github.com/PBWFEND/SI-VIIA-Mobile.git)
cd SI-VIIA-Mobile
git checkout 230660221101