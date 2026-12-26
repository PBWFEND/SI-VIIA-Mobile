# Dokumentasi Penggunaan Aplikasi Penjualan Warung

**Nama:** Amelia Oktaviani
**NIM:** 230660221127
**Kelas:** SI-VIIA
**Mata Kuliah:** Pemrograman Aplikasi Bergerak

## 1. Deskripsi Aplikasi

Aplikasi Penjualan Warung merupakan aplikasi berbasis Flutter yang digunakan untuk membantu pengelolaan data barang. Aplikasi menyediakan fitur melihat daftar barang, menambahkan barang, mengubah data barang, menghapus barang, memilih foto produk, dan memantau status persediaan.

## 2. Persyaratan Sistem

Persyaratan untuk menjalankan dan mengembangkan aplikasi:

- Sistem operasi Windows.
- Flutter SDK.
- Dart SDK.
- Visual Studio Code.
- Google Chrome untuk menjalankan aplikasi versi web.
- Perangkat Android untuk menjalankan aplikasi melalui APK.

## 3. Instalasi dan Konfigurasi

Project aplikasi berada pada folder:

`tugas-14/230660221127-AmeliaOktaviani`

Langkah instalasi:

1. Buka folder project menggunakan Visual Studio Code.
2. Buka terminal pada folder project.
3. Pastikan Flutter sudah terpasang.
4. Jalankan perintah:

```bash
flutter pub get
```

Perintah tersebut digunakan untuk mengambil seluruh dependensi yang dibutuhkan aplikasi, termasuk package `image_picker`.

## 4. Menjalankan Aplikasi

### A. Melalui Google Chrome

Jalankan perintah berikut dari folder project aplikasi:

```bash
flutter run -d chrome
```

Aplikasi akan dijalankan melalui browser Google Chrome.

### B. Melalui Perangkat Android

Aplikasi Android dapat dijalankan menggunakan file APK yang tersedia pada folder `bukti-build` di project Tugas 14.

Langkah penggunaan:

1. Salin file APK ke perangkat Android.
2. Buka file APK.
3. Izinkan pemasangan aplikasi jika diminta.
4. Tunggu sampai instalasi selesai.
5. Buka aplikasi Penjualan Warung.

## 5. Panduan Penggunaan Fitur

### A. Melihat Daftar Barang

Ketika aplikasi dibuka, dashboard menampilkan daftar barang yang tersedia beserta informasi harga dan jumlah stok.

### B. Menambahkan Barang

1. Tekan tombol tambah barang.
2. Isi nama barang.
3. Pilih atau isi kategori barang sesuai formulir.
4. Masukkan harga barang.
5. Masukkan jumlah stok.
6. Pilih foto produk jika diperlukan.
7. Tekan tombol simpan.

Jika data valid, barang akan ditambahkan ke daftar.

### C. Mengubah Data Barang

1. Pilih barang yang ingin diubah.
2. Buka formulir pengubahan.
3. Ubah informasi barang.
4. Tekan tombol simpan.
5. Periksa perubahan pada daftar barang.

### D. Menghapus Barang

1. Pilih fitur hapus pada barang.
2. Periksa dialog konfirmasi.
3. Pilih konfirmasi untuk menghapus barang.
4. Jika pembatalan dipilih, barang tetap berada dalam daftar.

### E. Mengelola Foto Produk

Pengguna dapat memilih foto produk melalui galeri perangkat menggunakan fitur pemilihan foto. Foto yang dipilih dapat ditampilkan dan dihapus kembali melalui formulir barang.

### F. Memeriksa Status Stok

Aplikasi menampilkan status persediaan berdasarkan jumlah stok dan batas stok minimum, yaitu 3:

- **Habis:** jumlah stok sama dengan 0.
- **Stok Menipis:** jumlah stok lebih dari 0 dan kurang dari atau sama dengan 3.
- **Tersedia:** jumlah stok lebih dari 3.

Dashboard juga menampilkan ringkasan jumlah total barang, barang dengan stok menipis, dan barang dengan stok habis.

## 6. Validasi Input

Aplikasi menerapkan validasi untuk menjaga agar data yang dimasukkan sesuai ketentuan, antara lain:

- Nama barang wajib diisi.
- Kategori barang harus sesuai ketentuan formulir.
- Harga tidak boleh bernilai nol.
- Stok tidak boleh bernilai negatif.
- Barang dengan stok nol tetap dapat disimpan.

## 7. Batasan Aplikasi

1. Data barang masih dikelola di dalam memori aplikasi dan belum menggunakan database atau penyimpanan permanen.
2. Data barang dapat kembali ke kondisi awal setelah aplikasi dimulai ulang.
3. Fitur pemilihan foto bergantung pada dukungan platform dan izin perangkat.
4. Pengujian Android dilakukan menggunakan perangkat penguji karena laptop pengembang belum memiliki Android SDK.

## 8. Pemecahan Masalah

| Kendala | Solusi |
|---|---|
| Dependensi belum tersedia | Jalankan `flutter pub get`. |
| Perintah Flutter tidak dikenali | Periksa instalasi Flutter dan konfigurasi PATH. |
| Google Chrome tidak terdeteksi | Pastikan Google Chrome sudah terpasang. |
| Foto tidak dapat dipilih | Periksa izin akses foto pada perangkat. |
| APK tidak dapat dipasang | Periksa kompatibilitas perangkat dan izin instalasi. |

## 9. Kesimpulan

Dokumentasi ini menjelaskan persyaratan, instalasi, konfigurasi, dan cara menggunakan fitur utama aplikasi Penjualan Warung. Aplikasi dikembangkan menggunakan Flutter dan dapat dijalankan melalui Google Chrome maupun perangkat Android yang mendukung.
