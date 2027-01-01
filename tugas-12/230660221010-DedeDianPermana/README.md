# Tugas 12 - Security Checklist dan Validasi Project

## Identitas Mahasiswa

- **Nama:** Dede Dian Permana
- **NIM:** 230660221010
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Project:** SiRuang Kampus - Sistem Informasi Peminjaman Ruang Kelas

## 1. Deskripsi Project

SiRuang Kampus merupakan aplikasi untuk mendukung proses peminjaman ruang kelas dan ruangan kampus. Pada Tugas 12, project diperbarui dengan menambahkan validasi input peminjaman, pembatasan dokumen pendukung, dan perbaikan penanganan pesan kesalahan.

## 2. Struktur Pengumpulan

```text
tugas-12/
└── 230660221010-DedeDianPermana/
    ├── security-checklist.md
    ├── validasi-input.md
    ├── jawaban-quiz-pertemuan-12.md
    ├── kode project yang diperbarui/
    │   └── lib/
    │       ├── crud_lokal.dart
    │       ├── main.dart
    │       └── services/
    │           └── file_service.dart
    ├── README.md
    └── refleksi.md
```

## 3. Perubahan Project

### Validasi Formulir Peminjaman

File `lib/crud_lokal.dart` diperbarui dengan validator untuk:
- Input wajib diisi.
- Panjang nama ruangan, kategori, dan tujuan.
- Format dan validitas tanggal.
- Format serta rentang waktu peminjaman.

### Keamanan Dokumen

File `lib/services/file_service.dart` diperbarui dengan:
- Pembatasan ekstensi PDF, DOC, dan DOCX.
- Ukuran maksimal dokumen 5 MB.
- Penanganan pembatalan pemilihan dokumen.
- Pesan kesalahan yang lebih aman.

### Penanganan Error API

File `lib/main.dart` diperbarui agar pesan kegagalan pengambilan data tidak menampilkan detail teknis exception secara langsung kepada pengguna.

## 4. Dependency

Dependency yang digunakan dalam project utama:

| Dependency | Versi |
|---|---|
| Flutter SDK | 3.47.4 |
| Dart SDK | 3.13.3 |
| http | ^1.6.0 |
| file_picker | ^13.4.1 |

## 5. Cara Menjalankan Project

Folder `kode project yang diperbarui` berisi file sumber yang telah diperbarui, bukan project Flutter lengkap.

Untuk menjalankan aplikasi, gunakan project utama SiRuang Kampus yang memiliki `pubspec.yaml` dan dependency yang diperlukan.

Jalankan perintah berikut dari folder project utama:

```powershell
flutter analyze
flutter run -d chrome
```

Untuk menjalankan halaman CRUD peminjaman secara terpisah:

```powershell
flutter run -t lib/crud_lokal.dart -d chrome
```

## 6. Target dan Hasil Pengujian

Target pengujian adalah Google Chrome.

Pengujian manual meliputi:
- Validasi kolom kosong.
- Validasi tanggal yang tidak valid.
- Validasi urutan waktu.
- Validasi panjang karakter.
- Pengujian penyimpanan data dengan input valid.
- Pembatasan format dan ukuran dokumen.
- Penanganan pembatalan pemilihan dokumen.

Hasil pemeriksaan kode menggunakan `flutter analyze`:

**No issues found!**

## 7. Keterbatasan Keamanan

Beberapa keterbatasan project saat ini:
- Belum terdapat sistem autentikasi dan pengelolaan token.
- Backend khusus peminjaman ruangan belum tersedia.
- Validasi input masih dilakukan pada sisi aplikasi.
- Data CRUD masih tersimpan sementara dalam memori aplikasi.
- Dokumen belum diunggah ke server.
- Pengujian permission Android belum dilakukan.

Pemeriksaan ekstensi dan ukuran dokumen pada aplikasi belum menggantikan pemeriksaan keamanan file di sisi server.

## 8. Pernyataan Penggunaan AI

Pengerjaan Tugas 12 dibantu ChatGPT untuk memahami penerapan validasi input, menyusun kode, meninjau hasil pemeriksaan, dan membantu dokumentasi. Kode dijalankan dan diperiksa menggunakan Flutter Analyze serta diuji secara manual pada Google Chrome.

