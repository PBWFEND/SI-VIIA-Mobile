# Tugas 10 — Integrasi Data dan Proses Bisnis

## Identitas

- **Nama:** Lala Jalaliah
- **NIM:** 230660221019
- **Kelas:** SI-VIIA
- **Project:** Aplikasi Pengelolaan Surat Masuk UKM

## Deskripsi Aplikasi

Aplikasi ini merupakan simulasi pengelolaan surat masuk UKM yang mengintegrasikan data dari dua endpoint REST API.

Halaman menampilkan daftar surat beserta nama pengirimnya. Data surat dan data pengguna diambil dari endpoint berbeda, kemudian digabungkan berdasarkan ID pengguna. Backend aplikasi belum tersedia, sehingga JSONPlaceholder digunakan sebagai API simulasi.

## 1. Endpoint dan Metode HTTP

Base URL: `https://jsonplaceholder.typicode.com`

| Metode | Endpoint | Fungsi |
|---|---|---|
| GET | `/users` | Mengambil data pengguna sebagai pengirim surat |
| GET | `/posts` | Mengambil data surat simulasi |

Kedua request dijalankan menggunakan `Future.wait()` karena tidak saling bergantung, sehingga data dapat diambil secara bersamaan.

## 2. Pemetaan Data JSON ke Model Dart

| Endpoint | Key JSON | Field Model |
|---|---|---|
| `/users` | `id` | `DataPengguna.id` |
| `/users` | `name` | `DataPengguna.nama` |
| `/posts` | `id` | `DataSurat.id` |
| `/posts` | `userId` | `DataSurat.userId` |
| `/posts` | `title` | `DataSurat.judul` |
| `/posts` | `body` | `DataSurat.isi` |
| Tidak tersedia | — | `DataSurat.status` |

Field `status` tidak tersedia pada API, sehingga aplikasi menggunakan nilai default **Belum diperiksa**.

## 3. Proses Integrasi Data

Data surat dan pengguna digabungkan dengan mencocokkan:

`DataSurat.userId == DataPengguna.id`

Service mengambil data dari kedua endpoint, mengubah response JSON menjadi model Dart, lalu menggabungkannya menjadi `DataSuratTerintegrasi`.

Model hasil integrasi berisi ID, judul, isi, status surat, dan nama pengirim. Jika pengguna tidak ditemukan, nama pengirim ditampilkan sebagai **Pengguna tidak ditemukan**.

## 4. Alur Integrasi

```text
GET /users       GET /posts
     |                |
DataPengguna      DataSurat
     |                |
     +-------+--------+
             |
      Cocokkan ID
 users.id == posts.userId
             |
             v
DataSuratTerintegrasi
             |
             v
      Daftar Surat
```

## 5. Kondisi Halaman dan Penanganan Error

Aplikasi menangani beberapa kondisi:

- **Loading:** Menampilkan indikator saat data dimuat.
- **Success:** Menampilkan daftar surat beserta nama pengirim.
- **Empty:** Menampilkan pesan jika data kosong.
- **Error:** Menampilkan pesan kesalahan dan tombol `Coba Lagi`.

Service menerapkan pemeriksaan status HTTP, parsing JSON, timeout 10 detik, dan `try-catch`. Halaman juga menyediakan tombol refresh untuk memuat ulang data.

## 6. Struktur Folder

```text
230660221019-Lala Jalaliah/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── model_pengguna.dart
│   │   ├── model_surat.dart
│   │   └── model_surat_terintegrasi.dart
│   └── services/
│       └── integrasi_service.dart
├── pubspec.yaml
├── README.md
└── refleksi.md
```

## 7. Cara Menjalankan Aplikasi

1. Pastikan Flutter SDK terpasang dan target perangkat tersedia.
2. Dari folder project ini, jalankan:

```bash
flutter pub get
flutter analyze
flutter run
```

Jika menggunakan Google Chrome, jalankan:

```bash
flutter run -d chrome
```

Jika folder project belum memiliki konfigurasi platform yang diperlukan, jalankan `flutter create .` satu kali dari folder ini untuk melengkapinya. Periksa kembali `pubspec.yaml` setelah proses tersebut.

Pastikan perangkat atau emulator yang digunakan tersedia sebelum menjalankan aplikasi.

## 8. Batasan API Simulasi

JSONPlaceholder digunakan sebagai API latihan, bukan backend aplikasi yang sebenarnya. Data pengguna dan postingan merupakan data contoh. Endpoint `/posts` digunakan sebagai simulasi surat masuk, sedangkan status surat menggunakan nilai default dari aplikasi.

Aplikasi saat ini berfokus pada pengambilan, penggabungan, dan penampilan data. Data belum tersimpan secara permanen ke database.

## Refleksi dan Deklarasi AI

Refleksi pembelajaran dan deklarasi penggunaan AI terdapat pada file `refleksi.md`.
