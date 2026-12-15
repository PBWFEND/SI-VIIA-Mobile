
# Dokumentasi Penggunaan Aplikasi

## 1. Ringkasan Aplikasi

Aplikasi ini merupakan aplikasi berbasis Flutter yang digunakan untuk mengintegrasikan data pengguna dan data pengajuan melalui REST API JSONPlaceholder.

Aplikasi mengambil data dari dua endpoint, yaitu `/users` dan `/posts`. Data yang diperoleh kemudian digabungkan berdasarkan `userId` dan ditampilkan dalam bentuk daftar kartu.

## 2. Persyaratan Sistem

Perangkat lunak yang digunakan:

- Flutter SDK 3.47.4 (Stable).
- Dart SDK 3.13.3.
- Google Chrome.
- Visual Studio Code.
- Koneksi internet.

## 3. Informasi Project

- Nama package: `pab_p1_230660221009`
- Versi aplikasi: `1.0.0+1`
- Framework: Flutter
- Bahasa pemrograman: Dart

### Endpoint API

1. Data pengguna:
   https://jsonplaceholder.typicode.com/users

2. Data pengajuan:
   https://jsonplaceholder.typicode.com/posts

## 4. Instalasi dan Menjalankan Aplikasi

Buka terminal pada folder project:

`tugas-10/230660221009-Ade-Yusup-Maulana`

Jalankan perintah berikut:

```bash
flutter pub get
```

Untuk menjalankan aplikasi melalui Google Chrome:

```bash
flutter run -d chrome
```

Untuk melakukan pemeriksaan kode:

```bash
flutter analyze
```

Untuk menjalankan pengujian otomatis:

```bash
flutter test
```

## 5. Cara Menggunakan Aplikasi

1. Jalankan aplikasi melalui Google Chrome.
2. Tunggu hingga halaman Integrasi Data Pengajuan terbuka.
3. Aplikasi mengambil data pengguna dan data pengajuan dari REST API.
4. Data pengguna dan pengajuan digabungkan berdasarkan `userId`.
5. Hasil integrasi ditampilkan dalam bentuk kartu.
6. Setiap kartu menampilkan ID pengajuan, judul, nama pengguna, ID pengguna, dan deskripsi.
7. Tekan tombol refresh pada bagian kanan atas untuk memuat ulang data.

## 6. Fitur Aplikasi

### A. Menampilkan Data

Aplikasi menampilkan data pengajuan beserta informasi pengguna yang sesuai.

### B. Loading

Aplikasi menampilkan indikator loading ketika sedang mengambil data dari API.

### C. Error

Aplikasi menampilkan pesan kesalahan dan tombol Coba Lagi apabila proses pengambilan data gagal.

### D. Data Kosong

Aplikasi menampilkan informasi Belum Ada Data Pengajuan apabila tidak terdapat data yang diterima.

### E. Refresh Data

Pengguna dapat memuat ulang data melalui tombol refresh atau fitur tarik untuk memuat ulang daftar.

## 7. Penanganan Masalah

| Permasalahan | Solusi |
|---|---|
| Data tidak muncul | Periksa koneksi internet |
| API gagal diakses | Tekan tombol Coba Lagi |
| Aplikasi tidak berjalan | Periksa instalasi Flutter |
| Dependensi bermasalah | Jalankan `flutter pub get` |

Setiap permintaan API memiliki batas waktu 15 detik.

## 8. Keterbatasan Aplikasi

1. Data yang digunakan berasal dari JSONPlaceholder sebagai API simulasi.
2. Aplikasi membutuhkan koneksi internet untuk mengambil data.
3. Data yang ditampilkan bukan data pengajuan dari layanan sebenarnya.
4. Pengujian langsung pada kondisi error dan data kosong belum dilakukan ulang pada pengujian Tugas 15.
5. Pengujian langsung yang telah didokumentasikan menggunakan Google Chrome pada Windows.

## 9. Checklist Pengujian

- [x] Memeriksa versi Flutter dan Dart.
- [x] Menjalankan aplikasi melalui Google Chrome.
- [x] Memastikan data API berhasil ditampilkan.
- [x] Menguji tombol refresh.
- [x] Menjalankan `flutter analyze`.
- [x] Menjalankan `flutter test`.
- [ ] Menguji kondisi error secara langsung.
- [ ] Menguji kondisi data kosong secara langsung.
- [ ] Menguji aplikasi pada perangkat Android.
