# Glazent.pro — PAB (pab_p1_230660221093)

Project Flutter mata kuliah Pengembangan Aplikasi Bergerak (PAB) dengan domain **Glazent.pro** (jasa glass cleaning & nanocoating). Aplikasi menampilkan pesanan terintegrasi dari API simulasi, bukti pekerjaan (kamera/galeri), serta form pengajuan dengan validasi dan prinsip keamanan praktis (Pertemuan 12).

## Fitur utama
- Daftar pesanan terintegrasi (pelanggan, pesanan, progres) dengan kondisi loading/sukses/kosong/error.
- Bukti pekerjaan teknisi: foto sebelum/sesudah via galeri/kamera (`image_picker`), validasi format/ukuran, penanganan izin ditolak/pembatalan, dan syarat penandaan selesai.
- **Form validasi & keamanan** (ikon perisai di AppBar): validator input (nama, email, tanggal, catatan), sanitasi, pesan error aman, serta catatan HTTPS/token/permission.

## Dependency
- Flutter SDK (^3.13.4)
- `cupertino_icons`
- `http` — konsumsi REST API (HTTPS)
- `image_picker` — akses kamera/galeri (permission sesuai fitur)
- Dev: `flutter_test`, `flutter_lints`

## Cara menjalankan
```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

## Target pengujian & batasan keamanan
- Target utama pengembangan: **Web (Chrome)**. Uji fitur kamera/galeri/permission native pada **Android/iOS** bila diperlukan.
- Menggunakan **API simulasi** (`https://jsonplaceholder.typicode.com`); tidak ada backend/autentikasi production, token nyata, atau penyimpanan data permanen.
- Endpoint data sensitif harus memakai **HTTPS**; token (jika ada) tidak boleh disimpan di source/log dan sebaiknya dikelola via secure storage serta dihapus saat logout. Validasi server tetap diperlukan.
- Tidak ada kredensial, token, password, atau data pribadi nyata dalam repository.

## Tugas 12
Dokumen dan artefak pengumpulan tersedia di folder [`tugas-12/`](tugas-12/) (`security-checklist.md`, `validasi-input.md`, `README.md`, `refleksi.md`, dan salinan kode yang diperbarui).

## Deklarasi penggunaan AI
Pengembangan dibantu AI coding assistant; perubahan ditinjau agar sesuai kebutuhan project dan materi perkuliahan.
