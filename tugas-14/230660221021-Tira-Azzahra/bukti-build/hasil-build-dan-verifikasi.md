# Bukti Build dan Pemeriksaan — Candidate Release 1.0.0-rc.1

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA

## Daftar Periksa Verifikasi Build

- [x] `flutter pub get` dijalankan dan berhasil mengunduh seluruh dependency.
- [x] `flutter analyze` dijalankan dengan hasil **`No issues found!`** (0 error, 0 warning).
- [x] `flutter test` dijalankan dengan hasil **`All tests passed!`** (3 skenario widget test integrasi & responsif lulus).
- [x] `flutter build web --release` dijalankan dan menghasilkan artefak release pada `build/web/`.
- [ ] Emulator Android & `flutter build apk --release` belum dijalankan karena Android SDK / Android Studio emulator belum terpasang pada lingkungan laptop pengembangan (pengujian difokuskan pada target Web Chrome).

## Catatan Output Verifikasi
1. **Static Analysis (`flutter analyze`):** `Analyzing app_uji... No issues found!`
2. **Automated Integration & Responsive Test (`flutter test`):** `00:03 +3: All tests passed!`
3. **Web Release Build (`flutter build web --release`):** `Compiling lib\main.dart for the Web... ✓ Built build\web`