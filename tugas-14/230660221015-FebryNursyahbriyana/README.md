# Tugas 14: Integrasi Project dan Candidate Release (KampusFood)

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA |

## 1. Cara Menjalankan Aplikasi
1. Buka terminal di folder project.
2. Jalankan `flutter pub get`.
3. Jalankan `flutter analyze` (pastikan tidak ada error).
4. Jalankan `flutter run -d chrome` untuk melihat aplikasi di Web.

## 2. Batasan Pengujian
Aplikasi ini belum diuji pada perangkat Android/Emulator karena keterbatasan *environment* (Android SDK belum terinstal). Pengujian difokuskan pada target Web (Chrome) yang mencakup uji fungsionalitas dan responsivitas layar.

## 3. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka tata letak responsif menggunakan `LayoutBuilder` (dua kolom pada layar lebar dan satu kolom pada layar sempit), menyatukan *state* antara daftar pesanan dan form agar data langsung ter-*refresh* setelah POST, serta merapikan konsistensi tema menggunakan `ColorScheme`. AI juga membantu menyusun draf dokumen catatan rilis dan skenario pengujian. Pengujian manual pada layar Web (Chrome) dengan berbagai ukuran lebar jendela, eksekusi `flutter build apk` (dan pencatatan error Android SDK), serta verifikasi alur kode dilakukan secara langsung oleh penulis.