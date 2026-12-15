# Tugas 14 — Integrasi dan Penyempurnaan SI RAKUS

**Nama:** Wendi Feriyanda  
**NIM:** 230660221026  
**Kelas:** SI-VIIA  
**Mata kuliah:** Pengembangan Aplikasi Bergerak  
**Nama aplikasi:** SI RAKUS (Sistem Rak Kampus)  
**Versi aplikasi:** 1.0.0

## 1. Ringkasan

Tugas ini menyatukan tiga modul pembelajaran SI RAKUS ke dalam satu aplikasi Flutter, yaitu katalog REST API (Tugas 9), integrasi data JSONPlaceholder (Tugas 10), dan pemindaian barcode/QR (Tugas 11). Pengguna mengakses ketiga modul melalui satu halaman beranda.

Penyempurnaan Tugas 14 berfokus pada integrasi alur antarmodul, konsistensi tampilan, umpan balik antarmuka, dan responsivitas halaman. Pengujian fungsional akhir dilakukan menggunakan HP Android fisik. APK Debug dan APK Release berhasil dibangun, dan APK Release telah dikonfirmasi berhasil dipasang pada HP.

## 2. Isi folder

```text
tugas-14/
├── README.md
├── ringkasan-integrasi.md
├── checklist-uiux.md
├── catatan-rilis.md
├── skenario-uji-penerima.md
├── refleksi.md
├── panduan-pengumpulan.md
└── bukti-build/
    ├── README-bukti.md
    ├── ringkasan-hasil-build.md
    ├── dokumentasi-tampilan-hp-asli.docx
    └── screenshot-hp/
        ├── 01-pemindai-barcode-preview.jpg
        ├── 02-integrasi-jsonplaceholder.jpg
        ├── 03-katalog-rest-api.jpg
        ├── 04-form-post-buku.jpg
        ├── 05-empty-state-katalog.jpg
        ├── 06-beranda-modul.jpg
        ├── 07-beranda-sistem-rak-kampus.jpg
        ├── 08-installer-keamanan-ponsel.jpg
        └── 09-barcode-berhasil-dipindai.jpg
```

## 3. Teknologi yang digunakan

- Flutter 3.47.5 stable dan Dart 3.13.4.
- Android SDK Platform-Tools 37.0.3.
- Gradle Wrapper 9.3.1 (`bin`).
- `http` untuk komunikasi REST API.
- `mobile_scanner` 7.5.0 untuk pemindaian barcode/QR.
- API katalog latihan: `https://api.restful-api.dev/objects`.
- API integrasi simulasi: JSONPlaceholder (`/users` dan `/posts`).

## 4. Hasil pemeriksaan dan build

- `flutter analyze`: tidak ditemukan error; terdapat dua info lint terkait penamaan file yang belum menggunakan format `snake_case`.
- `flutter test`: 19 tes lulus.
- `flutter build apk --debug`: berhasil; ukuran APK yang diperiksa adalah 169.632.422 byte.
- `flutter build apk --release`: berhasil; Flutter menampilkan ukuran 64,3 MB.
- Instalasi APK Release pada HP Android: berhasil menurut konfirmasi pengguna.
- Pemindaian kode `DEMO-RAKUS-BOOK-001` pada HP fisik: berhasil dan memiliki screenshot bukti.

Rincian pemeriksaan tersedia pada `bukti-build/ringkasan-hasil-build.md`.

## 5. Perangkat pengujian dan catatan emulator

Pengujian fungsional akhir dilakukan pada HP Android fisik. Emulator Android pada laptop sempat berhasil terhubung, tetapi kinerjanya sangat lambat dan layanan sistem Android beberapa kali tidak stabil. Diagnosis menunjukkan keterbatasan sumber daya host: RAM fisik sekitar 3,8 GB, sedangkan system image AVD menggunakan memori guest sekitar 4 GB. Oleh karena itu, dokumentasi ini tidak menyatakan bahwa seluruh pengujian fungsional akhir telah dilakukan pada emulator.

Apabila instruksi dosen secara eksplisit mewajibkan pengujian akhir di emulator, sampaikan kondisi perangkat dan minta persetujuan penggunaan HP fisik sebagai perangkat pengujian pengganti.

## 6. File APK

APK dibuat di komputer pada lokasi berikut:

```text
build\app\outputs\flutter-apk\app-debug.apk
build\app\outputs\flutter-apk\app-release.apk
```

**APK tidak disertakan dalam ZIP dokumentasi ini.** Salin `app-release.apk` dari folder proyek ke paket pengumpulan apabila dosen meminta file APK. Source code Flutter juga dikumpulkan dari folder proyek utama, bukan dari ZIP dokumentasi ini.

## 7. Sebelum dikumpulkan

1. Periksa nama, NIM, dan kelas.
2. Sertakan folder source code proyek Flutter yang berisi `lib/`, `android/`, `test/` (jika ada), `pubspec.yaml`, dan `pubspec.lock`.
3. Sertakan APK Release dari lokasi pada bagian 6 apabila diminta.
4. Simpan screenshot terminal build dan screenshot aplikasi Release di HP apabila tersedia.
5. Pastikan isi paket sesuai format dan aturan pengumpulan dari dosen.

Lihat `panduan-pengumpulan.md` untuk daftar berkas yang harus diserahkan.
