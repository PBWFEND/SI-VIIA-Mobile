# Tugas 14 - Integrasi Project dan Candidate Release

**Nama:** Ade Yusup Maulana  
**NIM:** 230660221009  
**Kelas:** SI-VIIA  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Project:** Aplikasi Flutter Penjualan Warung

## Tujuan

Mengintegrasikan fitur utama aplikasi Flutter ke dalam satu alur aplikasi, menyamakan model data dan status, meningkatkan kualitas UI/UX, menguji tampilan responsif, serta menyiapkan candidate release untuk Android.

## Fitur yang Diintegrasikan

1. Dashboard sebagai halaman utama aplikasi.
2. Halaman Pengajuan untuk menampilkan data dari REST API.
3. Halaman Barang untuk menampilkan dan menambahkan data melalui REST API.
4. Navigasi antarhalaman menggunakan NavigationBar dan IndexedStack.
5. Tampilan responsif untuk ukuran layar berbeda.
6. Penanganan kondisi loading, error, dan data kosong.

## Struktur Folder

```text
230660221009-Ade-Yusup-Maulana/
|-- ringkasan-integrasi.md
|-- checklist-uiux.md
|-- catatan-rilis.md
|-- skenario-uji-penerima.md
|-- bukti-build/
|-- README.md
|-- refleksi.md
```

## Dokumen Pendukung

- `ringkasan-integrasi.md`: penjelasan alur integrasi, model data, service, state, dan hasil integrasi.
- `checklist-uiux.md`: pemeriksaan dan peningkatan tampilan aplikasi.
- `catatan-rilis.md`: informasi versi candidate release dan hasil build.
- `skenario-uji-penerima.md`: langkah dan hasil pengujian aplikasi.
- `refleksi.md`: refleksi pengerjaan dan deklarasi penggunaan AI.
- `bukti-build/`: kumpulan screenshot hasil pemeriksaan dan file APK.

## Pemeriksaan dan Pengujian

Pemeriksaan dilakukan menggunakan perintah berikut dari folder utama project Flutter:

```powershell
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

Hasil pemeriksaan:
- `flutter analyze`: No issues found.
- `flutter test`: All tests passed, dengan 2 pengujian berhasil.
- `flutter build apk --release`: berhasil menghasilkan APK release.
- Instalasi APK pada emulator Android: berhasil.
- Pengujian aplikasi pada emulator: berhasil.
- Pengujian tampilan responsif pada lebar 400 px dan 900 px: telah dilakukan.

## Informasi APK

- Nama file: `app-release.apk`
- Versi: `1.0.0-rc.1`
- Ukuran: sekitar 49 MB
- Lokasi: `bukti-build/app-release.apk`

## Catatan

Aplikasi menggunakan JSONPlaceholder sebagai layanan REST API untuk pengujian integrasi. Data yang dikirim melalui metode POST merupakan simulasi sehingga tidak tersimpan secara permanen pada server.

## Kesimpulan

Integrasi aplikasi Flutter telah berhasil dilakukan. Fitur dashboard, pengajuan, dan barang dapat diakses melalui navigasi utama. Pengujian fungsi, validasi, tampilan responsif, serta pembuatan APK release telah dilakukan sebagai bagian dari persiapan candidate release.