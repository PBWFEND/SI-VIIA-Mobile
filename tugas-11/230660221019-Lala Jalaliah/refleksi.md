# Refleksi Tugas 11 — Integrasi Fitur Perangkat

## 1. Pengalaman Pengerjaan

Pada Tugas 11 ini, fitur perangkat yang dipilih adalah kamera. Fitur kamera diterapkan pada aplikasi Pengelolaan Surat Masuk UKM untuk membantu pengguna mengambil foto surat fisik sebagai dokumentasi.

Implementasi dilakukan menggunakan Flutter dan package `image_picker`. Proses pengambilan foto dikelola melalui service agar kode lebih terstruktur. Hasil foto kemudian ditampilkan dalam bentuk preview pada halaman aplikasi.

## 2. Kendala yang Dihadapi

Salah satu kendala selama pengerjaan adalah penyesuaian kode agar dapat berjalan pada platform Web. Implementasi awal menggunakan `dart:io` dan `Image.file`, sehingga perlu disesuaikan menjadi penggunaan `Uint8List` dan `Image.memory`.

Selain itu, proses pengambilan foto perlu menangani beberapa kondisi, seperti ketika foto berhasil diambil, pengguna membatalkan pengambilan foto, atau terjadi kesalahan.

## 3. Cara Mengatasi Kendala

Kendala tersebut diatasi dengan menyesuaikan cara membaca dan menampilkan hasil foto menggunakan `Uint8List` dan `Image.memory`.

Penggunaan package `image_picker` juga dipisahkan ke dalam file `foto_service.dart` agar proses pengambilan foto tidak tercampur dengan tampilan halaman.

Setelah perubahan dilakukan, aplikasi diperiksa menggunakan `flutter analyze` dan dijalankan melalui Google Chrome.

## 4. Hasil Pengujian

Berdasarkan pengujian yang dilakukan, aplikasi berhasil dijalankan di Google Chrome. Fitur pengambilan foto, tampilan preview, dan pengambilan foto kembali berhasil digunakan.

Hasil pemeriksaan kode menggunakan `flutter analyze` juga menunjukkan bahwa tidak ditemukan masalah pada kode.

## 5. Kesimpulan

Melalui pengerjaan tugas ini, dapat dipahami bahwa integrasi fitur perangkat membutuhkan penyesuaian antara package, service, dan tampilan aplikasi. Pemisahan service membantu membuat kode lebih terstruktur, sedangkan penanganan kondisi loading, pembatalan, dan kesalahan membantu aplikasi memberikan respons yang lebih baik kepada pengguna.

## 6. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, AI digunakan sebagai alat bantu untuk memahami implementasi fitur kamera, memberikan arahan perbaikan kode, dan membantu penyusunan dokumentasi. Proses menjalankan aplikasi, pemeriksaan kode, dan pengujian fitur dilakukan secara langsung oleh mahasiswa.
