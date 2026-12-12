# Tugas 14: Integrasi Project dan Candidate Release

| Bagian | Isi |
|:-------|:----|
| Nama | Galih Permana Sidik |
| NIM | 230660221002 |
| Kelas | SI-VIIA |
| Mata kuliah | Pemrograman Aplikasi Bergerak |
| Project | SiLapor Kampus |
| Versi | 1.0.0-rc.1 |
| Dasar kode | Tugas 9 sampai 13 (daftar API, form, foto, validasi, pengujian) |

## Isi folder

| Berkas | Fungsi |
|:-------|:-------|
| `ringkasan-integrasi.md` | Alur, model, status, dan batasan |
| `checklist-uiux.md` | Tujuh pemeriksaan UI/UX, sebelum dan sesudah |
| `catatan-rilis.md` | Catatan versi 1.0.0-rc.1 |
| `skenario-uji-penerima.md` | Delapan langkah uji untuk penerima |
| `bukti-build/` | Tempat hasil analyze, test, build, dan tangkapan layar |
| `refleksi.md` | Refleksi |
| `lib/`, `test/`, `pubspec.yaml` | Kode dan tes |



## Cara menjalankan dan memverifikasi

Dari folder ini, di PowerShell. Bila folder belum berisi platform Flutter, jalankan `flutter create .` lebih dulu, lalu hapus `test/widget_test.dart` bawaan karena menguji `MyApp` yang tidak ada.

```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

## Hasil verifikasi (dijalankan 7 Desember 2026)

| Pemeriksaan | Hasil |
|:------------|:------|
| `flutter analyze` | No issues found! |
| `flutter test` | 77 tes lulus |
| `flutter build web --release` | Berhasil |
| `flutter build apk --release` | Berhasil (49,5 MB). Percobaan pertama gagal karena Gradle tidak bisa menulis berkas di folder `build\` (resource merger dan cache inkremental Kotlin), lalu Flutter mengulang otomatis dan berhasil |
| `flutter test test/aksesibilitas_test.dart` | 3 tes lulus: target sentuh 48 dp, label target sentuh, dan kontras teks pada daftar, detail, dan form |
| Lingkungan | Flutter 3.48.0-0.5.pre (beta), Dart 3.14.0 |

Keluaran lengkap dan tangkapan layar ada di `bukti-build/`. Bagian skenario uji yang belum dijalankan secara manual ditandai "Belum diuji" pada `skenario-uji-penerima.md`.

Saat uji manual saya menemukan bahwa tombol "Buat Laporan" awalnya tidak membuka form (tipe route tidak cocok). Bug itu sudah diperbaiki di `lib/main.dart` dan dicatat di `catatan-rilis.md`.

## Deklarasi penggunaan AI

Claude saya pakai untuk merancang cara menyatukan potongan tugas sebelumnya: pemisahan model Laporan dan LaporanBaru, repository sebagai satu sumber data, serta kerangka tes dan dokumen rilis. Saya yang menentukan alur Dina ke Pak Asep dan batas fiturnya, lalu membaca ulang kode dan dokumen. Pernyataan tentang hasil uji, build, dan emulator hanya saya tulis setelah saya menjalankannya sendiri, dan bagian yang belum dijalankan dibiarkan kosong atau bertanda belum.
