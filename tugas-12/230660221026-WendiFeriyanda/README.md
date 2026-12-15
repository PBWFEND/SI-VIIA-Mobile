# Tugas 12 — Security Checklist dan Validasi Project SI RAKUS

## 1. Ringkasan Project

SI RAKUS (Sistem Rak Kampus) adalah project latihan aplikasi bergerak untuk membantu mahasiswa melihat katalog buku dan melakukan pencarian berdasarkan judul, penulis, atau barcode. Paket ini melanjutkan modul Tugas 9–11: REST API katalog simulasi, integrasi data simulasi, dan pemindaian barcode.

**Catatan penting:** project menggunakan API publik untuk simulasi pembelajaran. Aplikasi ini belum terhubung dengan sistem Libsys atau katalog perpustakaan kampus.

## 2. Isi Folder

```text
Tugas-12-SI-RAKUS/
├── lib/
│   ├── main.dart
│   ├── halaman-api.dart
│   ├── service-api.dart
│   ├── halaman_integrasi.dart
│   ├── models/
│   ├── services/
│   ├── pages/
│   └── validators/validasi_buku.dart
├── test/
│   ├── validasi_buku_test.dart
│   └── widget_test.dart
├── security-checklist.md
├── validasi-input.md
├── PENGUJIAN-VALIDASI.md
├── README.md
└── refleksi.md
```

Screenshot penolakan izin kamera dari Tugas 11 tersedia di folder `bukti-tugas-11/`. Folder khusus `bukti-pengujian/` untuk Tugas 12 tidak dibuat karena tidak diwajibkan; hasil test dan uji manual dicatat pada `PENGUJIAN-VALIDASI.md`.

## 3. Dependency

Pertahankan `pubspec.yaml` project utama. Pastikan dependency berikut tersedia; jangan mengganti seluruh file `pubspec.yaml` jika terdapat konfigurasi lain yang masih digunakan.

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  http: ^1.2.0
  mobile_scanner: ^7.5.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

`http` digunakan untuk request REST API, `mobile_scanner` untuk pemindaian barcode/QR, dan `flutter_test` untuk pengujian otomatis.

## 4. Cara Menjalankan

Jalankan dari root project, yaitu folder yang memiliki `pubspec.yaml`:

```bash
flutter pub get
flutter test
flutter analyze
flutter run -d chrome
```

## 5. Validasi Input

Validasi form berada pada `lib/validators/validasi_buku.dart` dan digunakan oleh form tambah buku di `lib/halaman-api.dart`.

- Judul: wajib, 2–120 karakter.
- Penulis: wajib, 2–80 karakter.
- Penerbit: wajib, 2–80 karakter.
- Tahun terbit: bilangan bulat 1000–2100.
- Kategori: wajib, 2–40 karakter.
- Ringkasan: wajib, 10–500 karakter.
- Stok: bilangan bulat 0–9999.
- Barcode: opsional; jika diisi, 3–40 karakter alfanumerik atau tanda hubung.

Test otomatis tersedia pada `test/validasi_buku_test.dart` dan `test/widget_test.dart`.

## 6. Hasil Verifikasi yang Dilaporkan

- `flutter pub get`: berhasil.
- `flutter test`: **13 pengujian lulus** (`All tests passed!`).
- `flutter analyze`: tidak ada error atau warning; terdapat dua pesan `info` terkait gaya penamaan `halaman-api.dart` dan `service-api.dart`.
- Uji manual form dan pemeriksaan modul katalog, integrasi, serta pemindai telah dikonfirmasi selesai oleh mahasiswa dan berjalan sesuai harapan.

Rincian hasil dicatat pada `PENGUJIAN-VALIDASI.md`. Hasil tersebut berasal dari output terminal dan konfirmasi pengujian mahasiswa, bukan klaim bahwa paket ini dijalankan ulang di komputer pembuat dokumentasi.

## 7. Keputusan Keamanan dan Batasan

- Endpoint API katalog memakai HTTPS: `https://api.restful-api.dev/objects`.
- Endpoint integrasi memakai HTTPS: `https://jsonplaceholder.typicode.com`.
- Project belum memiliki autentikasi, token, atau proses logout. Karena itu secure storage dan penghapusan token saat logout belum diterapkan; jangan menambahkan token palsu atau menaruh kredensial pada source code.
- Kamera hanya diperlukan oleh halaman pemindai barcode. Penanganan permission ditolak berada pada `lib/pages/halaman_pindai_buku.dart`.
- Pesan error service dibuat umum dan tidak menampilkan token/password atau isi request sensitif.
- API simulasi tidak menjamin validasi server-side untuk aturan domain buku. Backend nyata harus memvalidasi ulang field wajib, rentang tahun/stok, kategori, serta keunikan barcode.
- API simulasi tidak boleh digunakan untuk menyimpan data pribadi atau kredensial nyata.
- Checklist bukan audit keamanan formal dan tidak menyatakan aplikasi bebas risiko.

## 8. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: ChatGPT digunakan untuk membantu menyusun rancangan validator, dokumentasi checklist keamanan, dan skenario pengujian. Penulis memeriksa aturan, menjalankan `flutter test` dan `flutter analyze`, mencoba aplikasi, serta memperbarui status berdasarkan hasil pengujian yang diperoleh.
