# Catatan Rilis Candidate Release

**Nama:** Ade Yusup Maulana  
**NIM:** 230660221009  
**Kelas:** SI-VIIA  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Project:** Aplikasi Flutter Penjualan Warung

## Informasi Rilis

| Bagian | Isi |
|:--|:--|
| Versi | `1.0.0-rc.1` |
| Tanggal build | 14 Desember 2026, pukul 14.20.45 |
| Target | Android Emulator |
| Fitur utama | Dashboard, Data Pengajuan, Data Barang, integrasi REST API GET dan POST |
| Perbaikan | Integrasi navigasi menggunakan NavigationBar dan IndexedStack, tampilan dashboard, status loading, error, kosong, serta validasi form |
| Batasan pengujian | Pengujian dilakukan pada emulator Android. Pengujian pada perangkat fisik dan seluruh variasi ukuran layar belum dapat dinyatakan terverifikasi |
| Cara menjalankan | `flutter run` |
| Versi Flutter | `3.47.4` |
| Versi Dart | `3.13.3` |

## Informasi APK

| Bagian | Hasil |
|:--|:--|
| Nama file | `app-release.apk` |
| Lokasi | `build/app/outputs/flutter-apk/app-release.apk` |
| Ukuran | 51.336.596 byte (sekitar 49 MB) |
| Tanggal modifikasi | 14 Desember 2026, pukul 14.20.45 |
| Build release | Berhasil |
| Instalasi emulator | Berhasil |

## Hasil Pemeriksaan

| Perintah | Hasil aktual | Catatan/bukti |
|:--|:--|:--|
| `flutter pub get` | Berhasil | Dependensi proyek tersedia |
| `flutter analyze` | Berhasil | No issues found |
| `flutter test` | Berhasil | 2 pengujian lulus |
| `flutter run -d chrome` | Belum diverifikasi | Belum ada hasil pengujian yang dikonfirmasi |
| `flutter build apk --release` | Berhasil | APK release berhasil dibuat |
| APK dipasang dan diuji di emulator | Berhasil | Aplikasi berhasil dibuka dan fitur utama diuji |

## Fitur yang Telah Diuji

1. Dashboard menampilkan informasi dan navigasi utama aplikasi.
2. Halaman Pengajuan berhasil menampilkan data dari REST API.
3. Halaman Barang berhasil menampilkan data dari REST API.
4. Form tambah barang dapat dibuka dan digunakan.
5. Penambahan data barang melalui metode POST berhasil ditampilkan pada daftar.
6. Validasi menolak penyimpanan ketika nama barang dan deskripsi masih kosong.
7. Tampilan aplikasi telah diperiksa pada orientasi Landscape.

## Batasan Aplikasi

1. REST API menggunakan JSONPlaceholder sebagai layanan simulasi.
2. Data yang dikirim melalui POST tidak tersimpan secara permanen pada server JSONPlaceholder.
3. Pengujian pada perangkat Android fisik belum dikonfirmasi.
4. Pengujian ukuran viewport tepat 400 piksel dan 900 piksel perlu dipastikan melalui pengukuran langsung.

## Perubahan Versi

- `1.0.0-rc.1`: Kandidat rilis pertama yang mencakup integrasi halaman utama, dashboard, Data Pengajuan, Data Barang, integrasi REST API, perbaikan UI/UX, pengujian, dan pembuatan APK release.

`rc` (release candidate) merupakan versi kandidat yang disiapkan untuk pengujian sebelum dinyatakan sebagai versi final.