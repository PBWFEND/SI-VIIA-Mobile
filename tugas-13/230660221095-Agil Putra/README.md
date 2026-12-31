# Tugas 13: Testing dan Bug Fixes (RuangKita)

| | |
|:--|:--|
| **Nama** | Agil Putra Perdiana |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita (Peminjaman Ruang/Laboratorium Kampus) |

## 1. Cara Menjalankan Verifikasi
Buka terminal di folder project Flutter, lalu jalankan:
1. `flutter pub get`
2. `flutter analyze` (Memastikan tidak ada error statis)
3. `flutter test` (Menjalankan 2 widget test otomatis)
4. `flutter run -d chrome` (Menjalankan aplikasi secara manual)

## 2. Batasan Pengujian
Pengujian otomatis difokuskan pada form validasi `HalamanValidasi` menggunakan `flutter_test`. Fitur yang membutuhkan hardware asli (seperti Kamera pada Tugas 11) tidak diuji secara otomatis di sini karena membutuhkan *emulator* atau *mock plugin*.

## 3. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun skenario *Widget Test* menggunakan `tester.enterText` dan `tester.tap`, serta membantu memahami penanganan *state* untuk mencegah *double submission*. Kode dan hasil test diverifikasi secara manual oleh penulis.