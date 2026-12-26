# LAPORAN PROJECT UAS-16
## Aplikasi Penjualan Warung Berbasis Flutter

**Nama:** Amelia Oktaviani
**NIM:** 230660221127
**Kelas:** SI-VIIA
**Program Studi:** Sistem Informasi
**Mata Kuliah:** Pemrograman Berbasis Framework

---

## 1. Pendahuluan

### 1.1 Latar Belakang

Perkembangan teknologi informasi memberikan kemudahan dalam pengelolaan data, termasuk pada kegiatan usaha penjualan. Salah satu kegiatan yang membutuhkan pengelolaan data secara teratur adalah pencatatan barang dan stok pada warung.

Pencatatan secara manual berisiko menimbulkan kesalahan dalam pengelolaan data barang. Oleh karena itu, dibuat aplikasi Penjualan Warung berbasis Flutter yang membantu pengguna mengelola informasi barang melalui perangkat digital.

### 1.2 Tujuan Project

Tujuan pembuatan aplikasi ini adalah:
1. Membuat aplikasi pengelolaan data barang menggunakan Flutter.
2. Menerapkan operasi tambah, tampil, ubah, dan hapus data barang.
3. Menerapkan validasi input untuk mengurangi kesalahan data.
4. Menyimpan data secara lokal agar tetap tersedia ketika aplikasi dibuka kembali.
5. Menerapkan pengujian untuk memeriksa fungsi dasar aplikasi.

### 1.3 Manfaat Project

Aplikasi ini diharapkan membantu pengguna mengelola data barang, mengetahui kondisi stok, serta mempermudah pencatatan barang pada warung.

---

## 2. Metodologi

### 2.1 Teknologi yang Digunakan

Teknologi yang digunakan dalam project ini meliputi:
- Flutter sebagai framework pengembangan aplikasi.
- Dart sebagai bahasa pemrograman.
- SharedPreferences untuk penyimpanan data lokal.
- Image Picker untuk memilih foto produk dari galeri.
- Visual Studio Code sebagai editor kode.

### 2.2 Tahapan Pengembangan

Tahapan pengembangan aplikasi meliputi:

1. **Analisis kebutuhan:** menentukan fitur pengelolaan barang yang diperlukan.
2. **Perancangan aplikasi:** menyusun tampilan dan alur pengelolaan data barang.
3. **Implementasi:** membuat aplikasi menggunakan Flutter dan Dart.
4. **Integrasi:** mengintegrasikan penyimpanan lokal dan pemilihan foto produk.
5. **Pengujian:** menjalankan pemeriksaan kode dan pengujian widget.
6. **Dokumentasi:** menyusun README, laporan, dan bukti pengujian.

### 2.3 Penyimpanan Data

Aplikasi menggunakan SharedPreferences untuk menyimpan data barang secara lokal pada perangkat. Data disimpan dalam format JSON sehingga dapat dimuat kembali ketika aplikasi dijalankan.

---

## 3. Hasil Implementasi

### 3.1 Deskripsi Aplikasi

Aplikasi Penjualan Warung merupakan aplikasi berbasis Flutter yang digunakan untuk mengelola daftar barang. Pengguna dapat menambahkan barang, melihat daftar barang, mengubah informasi barang, dan menghapus barang.

### 3.2 Fitur Aplikasi

Fitur yang diterapkan meliputi:

1. Menampilkan daftar barang.
2. Menambahkan barang baru.
3. Mengubah informasi barang.
4. Menghapus barang dengan konfirmasi.
5. Memvalidasi input nama, kategori, harga, dan stok.
6. Memilih foto produk dari galeri.
7. Menampilkan status stok barang, yaitu Habis, Stok Menipis, dan Tersedia.
8. Menyimpan data menggunakan SharedPreferences.

### 3.3 Struktur Project

```text
UAS-16/
├── README.md
├── laporan-project.md
├── bukti-pengujian/
└── final-app/
    ├── lib/
    │   ├── main.dart
    │   └── services/
    │       └── foto_produk_service.dart
    ├── test/
    │   └── widget_test.dart
    ├── pubspec.yaml
    └── pubspec.lock
```

### 3.4 Hasil Pengujian

Pengujian otomatis dilakukan menggunakan Flutter Widget Test.

Hasil pemeriksaan:
- `flutter analyze`: No issues found.
- `flutter test`: 2 pengujian berhasil dijalankan.
- TC-01: Dashboard berhasil dibuka.
- TC-02: Form tambah barang berhasil dibuka dan ditutup.

---

## 4. Pembahasan

Berdasarkan implementasi, aplikasi telah menerapkan fungsi dasar pengelolaan data barang. Fitur CRUD membantu pengguna melakukan pengelolaan data, sedangkan validasi input membantu mencegah data yang tidak sesuai.

Penggunaan SharedPreferences memungkinkan data disimpan secara lokal sehingga tidak hanya bergantung pada data sementara selama aplikasi berjalan. Fitur pemilihan foto juga membantu pengguna mengenali produk melalui gambar.

Pengujian widget menunjukkan bahwa dashboard dapat dibuka dan form tambah barang dapat ditampilkan serta ditutup kembali. Pemeriksaan menggunakan Flutter Analyze juga tidak menemukan masalah pada kode saat pemeriksaan dilakukan.

Namun, aplikasi masih memiliki keterbatasan. Penyimpanan data menggunakan SharedPreferences dan belum menggunakan database server atau sinkronisasi cloud. Pemilihan foto produk juga bergantung pada akses galeri perangkat.

---

## 5. Kesimpulan

Berdasarkan proses pengembangan yang telah dilakukan, aplikasi Penjualan Warung berbasis Flutter berhasil dibuat dengan fitur pengelolaan data barang, validasi input, pemilihan foto produk, status stok, dan penyimpanan data lokal.

Pemeriksaan kode menggunakan Flutter Analyze tidak menemukan masalah. Pengujian widget juga berhasil menjalankan dua skenario pengujian.

Project ini memberikan pengalaman dalam menerapkan Flutter, pengelolaan state dan data, penyimpanan lokal, serta pengujian aplikasi.

---

## 6. Pernyataan Penggunaan AI

Dalam pengerjaan project ini, ChatGPT digunakan sebagai alat bantu untuk memahami konsep, menyusun dokumentasi, dan membantu proses pemeriksaan serta pengujian. Implementasi, penyesuaian kode, dan pemeriksaan akhir project dilakukan oleh mahasiswa.
