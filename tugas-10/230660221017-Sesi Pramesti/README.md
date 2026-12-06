# Tugas 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

**Nama:** Sesi Prasmesti  
**NIM:** 230660221017  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak

## 1. Deskripsi Project

Project ini merupakan pengembangan aplikasi SI-FASKAM yang menerapkan integrasi data menggunakan REST API. Aplikasi mengambil data pengguna dan data pengajuan dari dua endpoint berbeda, kemudian menggabungkannya agar informasi yang ditampilkan menjadi lebih lengkap.

API yang digunakan adalah JSONPlaceholder sebagai simulasi data.

## 2. Endpoint API

| Endpoint | Fungsi |
|---|---|
| `https://jsonplaceholder.typicode.com/users` | Mengambil data pengguna |
| `https://jsonplaceholder.typicode.com/posts` | Mengambil data pengajuan |

## 3. Model Data

Project ini menggunakan tiga model utama:

1. **DataPengguna**: menyimpan ID, nama, dan email pengguna.
2. **DataPengajuan**: menyimpan ID pengajuan, userId, judul, deskripsi, dan status.
3. **DataPengajuanRingkas**: menampung hasil penggabungan data pengguna dan data pengajuan.

## 4. Proses Integrasi Data

Proses integrasi dilakukan melalui beberapa tahap:

1. Aplikasi mengambil data pengguna dari endpoint `/users`.
2. Aplikasi mengambil data pengajuan dari endpoint `/posts`.
3. Kedua request dijalankan secara bersamaan menggunakan `Future.wait` karena tidak saling bergantung.
4. Data pengguna dan pengajuan digabungkan menggunakan identifier.
5. `userId` pada data pengajuan dicocokkan dengan `id` pada data pengguna.
6. Hasil penggabungan ditampilkan pada halaman integrasi SI-FASKAM.

## 5. Alur Request dan Response

```text
        Aplikasi SI-FASKAM
                |
                v
        ServiceIntegrasi
                |
          +-----+-----+
          |           |
          v           v
       /users       /posts
          |           |
          v           v
    DataPengguna  DataPengajuan
          |           |
          +-----+-----+
                |
                v
       Pencocokan userId
          dengan id
                |
                v
    DataPengajuanRingkas
                |
                v
       Halaman Integrasi
```

## 6. Penanganan Kondisi Halaman

Halaman integrasi menangani empat kondisi:

- **Loading:** ketika aplikasi sedang mengambil data.
- **Success:** ketika data berhasil diterima.
- **Empty:** ketika request berhasil tetapi tidak terdapat data.
- **Error:** ketika terjadi kegagalan request atau pemrosesan data.

Aplikasi juga menyediakan fitur coba lagi untuk mengulangi pengambilan data ketika terjadi kesalahan.

## 7. Cara Menjalankan Aplikasi

1. Buka folder project `si_faskam_app` melalui VS Code atau terminal.
2. Jalankan perintah berikut:

```bash
flutter pub get
```

3. Jalankan aplikasi menggunakan perintah:

```bash
flutter run -d chrome
```

4. Setelah aplikasi terbuka, tekan ikon integrasi data pada halaman utama SI-FASKAM.
5. Halaman integrasi akan mengambil dan menampilkan data dari REST API.

## 8. Keterbatasan API

API JSONPlaceholder hanya digunakan sebagai simulasi untuk kebutuhan pembelajaran. Data pada endpoint `/posts` merupakan data contoh, bukan data pengaduan fasilitas kampus yang sebenarnya. Status pengajuan juga menggunakan nilai default "Menunggu".

Oleh karena itu, integrasi ini masih berupa simulasi dan belum terhubung dengan database atau server asli SI-FASKAM.

## 9. Kesimpulan

Melalui tugas ini, saya memahami cara mengambil data dari beberapa endpoint REST API, mengubah JSON menjadi model Dart, serta menggabungkan data menggunakan identifier. Saya juga memahami penggunaan `Future.wait`, pemisahan service layer dengan widget, dan penanganan berbagai kondisi halaman dalam aplikasi Flutter.