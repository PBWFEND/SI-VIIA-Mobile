# UAS — Project Akhir Individu

| | |
|:--|:--|
| **Nama** | Agil Putra Perdiana |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita — Peminjaman Ruang/Laboratorium Kampus |
| **Versi final** | 1.0.0 |

## 1. Gambaran Umum
RuangKita membantu mahasiswa mengajukan peminjaman ruang kelas atau laboratorium tanpa harus datang ke loket, sekaligus memantau status pengajuan. Aplikasi menampilkan daftar peminjaman dari layanan REST, menyediakan form pengajuan tervalidasi, menangani gangguan koneksi, dan menyesuaikan tata letak dengan lebar layar.

## 2. Kesiapan Lingkungan
- Flutter 3.47.9 stable, Dart 3.13.7
- Android SDK API 37, build-tools 36.0.0, NDK 28.2.13676358
- Akses internet menuju `https://jsonplaceholder.typicode.com`
- Target pengujian utama: Chrome (Web)

## 3. Memasang Dependency
```bash
cd final-app
flutter pub get
```

## 4. Menjalankan Aplikasi
```bash
flutter run -d chrome
```

Membuat APK release (bila diperlukan):
```bash
flutter build apk --release
```

## 5. Fitur Utama
- Menampilkan daftar peminjaman dari REST API (`GET /posts`)
- Form "Tambah Peminjaman" dengan validasi kolom wajib
- Mengirim pengajuan baru melalui REST API (`POST /posts`)
- Menampilkan pesan kesalahan koneksi beserta tombol "Coba Lagi"
- Tata letak responsif melalui `LayoutBuilder` (dua kolom ↔ satu kolom)

## 6. Versi dan Keterbatasan
- **Versi:** `1.0.0` (final)
- **Target diuji:** Chrome (Web)
- **Keterbatasan:**
  - Sumber data masih memakai JSONPlaceholder, belum backend RuangKita sebenarnya.
  - Penyimpanan lokal bersifat sementara (in-memory).
  - Fitur dari Tugas 7, 11, 12, dan 13 tersedia di berkas terpisah tetapi belum dipanggil oleh `main.dart` final.
  - Pengujian pada emulator/perangkat Android fisik belum menyeluruh.

## 7. Bukti Pengujian
Tersimpan di `bukti-pengujian/` (`tc01`–`tc05`) dan dirinci pada `laporan-project.md`.

## 8. Pernyataan Penggunaan AI
ChatGPT digunakan sebagai alat bantu menyusun kerangka laporan dan dokumentasi. Pengujian, tangkapan layar, serta verifikasi kode dilakukan sendiri oleh penulis.