# Tugas 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  

## 1. Deskripsi Proyek

Aplikasi Flutter ini merupakan implementasi integrasi data dari dua endpoint API menggunakan bahasa pemrograman Dart. Data pengguna dan data pengajuan simulasi diambil dari API, kemudian diintegrasikan berdasarkan identitas pengguna (`userId`).

Aplikasi menampilkan daftar pengajuan beserta nama pemohon, judul, deskripsi, dan ID pengajuan.

## 2. API yang Digunakan

API yang digunakan adalah JSONPlaceholder sebagai API simulasi.

| Endpoint | Data | Fungsi |
|---|---|---|
| `https://jsonplaceholder.typicode.com/users` | Pengguna | Mengambil informasi pengguna |
| `https://jsonplaceholder.typicode.com/posts` | Posts | Digunakan sebagai simulasi data pengajuan |

Metode HTTP yang digunakan adalah **GET**.

## 3. Model Data

Aplikasi menggunakan tiga model:

| Model | Fungsi |
|---|---|
| `DataPengguna` | Menampung data pengguna dari endpoint `/users` |
| `DataPengajuan` | Menampung data simulasi pengajuan dari endpoint `/posts` |
| `DataPengajuanRingkas` | Menampung hasil integrasi data pengguna dan pengajuan |

Setiap model menggunakan `factory fromJson()` untuk mengubah data JSON menjadi objek Dart.

## 4. Proses Integrasi Data

Integrasi data dilakukan menggunakan identitas pengguna.

- Data pengguna memiliki field `id`.
- Data pengajuan memiliki field `userId`.
- `userId` pada data pengajuan dicocokkan dengan `id` pada data pengguna.
- Data yang memiliki pasangan pengguna kemudian digabungkan menjadi `DataPengajuanRingkas`.

Pengambilan data dari kedua endpoint dilakukan secara bersamaan menggunakan `Future.wait()`.

## 5. Alur Proses

1. Aplikasi dijalankan.
2. Widget memanggil service untuk mengambil data.
3. Service melakukan request GET ke endpoint `/users` dan `/posts`.
4. Data JSON diperiksa berdasarkan status respons HTTP.
5. Data JSON diubah menjadi objek Dart menggunakan `fromJson()`.
6. Kedua data diintegrasikan berdasarkan `userId` dan `id`.
7. Data hasil integrasi ditampilkan pada halaman Flutter.

## 6. Penanganan Kondisi Aplikasi

Aplikasi memiliki beberapa kondisi tampilan:

- **Loading:** Menampilkan indikator proses pengambilan data.
- **Success:** Menampilkan jumlah dan daftar data hasil integrasi.
- **Empty:** Menampilkan pesan bahwa data pengajuan tidak ditemukan.
- **Error:** Menampilkan pesan kesalahan dan tombol coba lagi.
- **Retry:** Pengguna dapat mengulangi permintaan data melalui tombol refresh atau coba lagi.

Request API juga menggunakan timeout 15 detik dan pemeriksaan status HTTP.

## 7. Struktur Folder

```text
230660221127-AmeliaOktaviani/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── data_pengguna.dart
│   │   ├── data_pengajuan.dart
│   │   └── data_pengajuan_ringkas.dart
│   └── services/
│       └── integrasi_service.dart
├── test/
├── web/
├── pubspec.yaml
├── README.md
└── refleksi.md
```

## 8. Cara Menjalankan Aplikasi

Pastikan Flutter telah terinstal.

Jalankan perintah berikut pada terminal di folder proyek:

```bash
flutter pub get
flutter analyze
flutter run -d chrome
```

## 9. Keterbatasan API

JSONPlaceholder merupakan API simulasi sehingga data yang digunakan bukan data pengajuan pada sistem informasi nyata. Endpoint `/posts` dimanfaatkan sebagai ilustrasi data pengajuan, sedangkan endpoint `/users` digunakan sebagai data pemohon.

API ini tidak menyediakan proses bisnis pengajuan nyata, seperti pengiriman pengajuan, perubahan status, atau persetujuan pengajuan. Aplikasi berfokus pada pengambilan, parsing, dan integrasi data.

## 10. Kesimpulan

Aplikasi berhasil menerapkan integrasi dua endpoint API menggunakan Flutter dan Dart. Data dari endpoint pengguna dan pengajuan berhasil diambil, diubah menjadi model Dart, serta digabungkan berdasarkan identitas pengguna. Aplikasi juga menyediakan penanganan loading, success, empty, error, dan retry.
