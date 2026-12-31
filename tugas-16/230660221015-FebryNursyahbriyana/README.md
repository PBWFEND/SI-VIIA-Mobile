# UAS — Project Akhir Individu

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA |
| **Domain** | Kantin Kampus (KampusFood — Multi-Vendor Food Ordering) |
| **Versi final** | 1.0.0 |

## 1. Deskripsi Project
**KampusFood** adalah aplikasi mobile untuk mahasiswa dan dosen memesan makanan dari berbagai pedagang kantin kampus tanpa perlu mengantre. Aplikasi menampilkan daftar pesanan/mitra, form pemesanan yang tervalidasi, penanganan error koneksi, serta tata letak responsif untuk Web dan HP.

## 2. Prasyarat
- Flutter SDK 3.47.9 stable
- Dart 3.13.7
- Android SDK API 37, build-tools 36.0.0, NDK 28.2.13676358 (opsional untuk build APK)
- Akses internet ke `https://jsonplaceholder.typicode.com`

## 3. Cara Memasang Dependency
```bash
cd final-app
flutter pub get
```

## 4. Cara Menjalankan
```bash
flutter run -d chrome
```

Membuat build APK:
```bash
flutter build apk --release
```

## 5. Fitur Utama
- Daftar pesanan/mitra dari REST API (`GET /posts`)
- Form "Tambah Pesanan" dengan validasi field wajib
- Kirim pesanan baru via REST API (`POST /posts`)
- Penanganan error koneksi + tombol "Coba Lagi"
- Tata letak responsif (`LayoutBuilder` 2 kolom ↔ 1 kolom)

## 6. Versi dan Batasan
- **Versi:** `1.0.0` (final)
- **Target diuji:** Chrome (Web)
- **Batasan:**
  - Data berasal dari API simulasi JSONPlaceholder (bukan backend nyata).
  - Persistensi lokal masih in-memory.
  - Fitur CRUD lokal (Tugas 7), lampiran foto (Tugas 11), validasi HP (Tugas 12), dan pencegahan double submit (Tugas 13) tidak aktif di `main.dart` final yang diuji.
  - Pengujian emulator Android/perangkat fisik belum menyeluruh.

## 7. Bukti Pengujian
Lihat folder `bukti-pengujian/` (`tc01`–`tc05`) dan detail di `laporan-project.md`.

## 8. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka laporan, dokumentasi, dan skenario pengujian; seluruh pengujian, tangkapan layar, serta verifikasi kode dilakukan oleh penulis.