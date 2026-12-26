# Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12  
**CPMK:** CPMK-4

## 1. Validasi Client dan Server

Validasi client adalah pemeriksaan data yang dilakukan langsung pada aplikasi sebelum data dikirim ke server. Contohnya, pada form Flutter, pengguna harus mengisi kategori, lokasi, dan deskripsi pengaduan sesuai aturan yang ditentukan.

Validasi server adalah pemeriksaan data yang dilakukan oleh server setelah menerima permintaan dari aplikasi. Validasi server penting karena data dari aplikasi masih bisa dimanipulasi. Pengguna dapat melewati pemeriksaan client dan mengirim data secara langsung ke server. Oleh karena itu, keduanya harus diterapkan agar data tetap valid dan aturan bisnis terlindungi.

## 2. HTTPS dan Token

Jika aplikasi mengirim token melalui endpoint HTTP, token berisiko disadap oleh pihak lain ketika data dikirim melalui jaringan. Token tersebut dapat disalahgunakan untuk mengakses akun atau layanan pengguna tanpa izin.

Perbaikannya adalah mengganti endpoint HTTP menjadi HTTPS agar komunikasi antara aplikasi dan server dienkripsi menggunakan TLS. Selain itu, token tidak boleh ditampilkan dalam log atau ditulis langsung di source code.

## 3. Secure Storage

Token sebaiknya disimpan menggunakan penyimpanan aman platform, seperti `flutter_secure_storage`, karena memanfaatkan mekanisme keamanan perangkat untuk melindungi data sensitif.

Jika token ditulis langsung pada source code, token dapat diketahui orang lain ketika kode dibagikan atau aplikasi dibongkar. Jika token dimasukkan ke dalam log, token juga berisiko terbaca oleh pihak yang tidak berwenang.

Ketika pengguna logout, aplikasi harus menghapus token dari secure storage, mengakhiri sesi pengguna, dan meminta autentikasi kembali ketika pengguna ingin masuk.

## 4. Permission

Meminta permission kamera saat pertama kali aplikasi dibuka kurang tepat karena pengguna belum tentu langsung menggunakan fitur kamera. Hal tersebut dapat membuat pengguna merasa terganggu.

Alur yang lebih tepat adalah aplikasi meminta permission ketika pengguna membuka form dan memilih fitur untuk mengambil foto. Sebelum meminta izin, aplikasi sebaiknya menjelaskan alasan kamera dibutuhkan. Jika pengguna memberikan izin, kamera dapat digunakan. Jika pengguna menolak, aplikasi harus memberikan pesan yang jelas dan menyediakan alternatif, misalnya memilih foto dari galeri jika memungkinkan.

## 5. Security Checklist

| No. | Pemeriksaan Keamanan | Bukti Pemeriksaan |
|---|---|---|
| 1 | Memastikan komunikasi API menggunakan HTTPS. | Alamat endpoint pada file service menggunakan `https://`. |
| 2 | Memastikan input pengguna divalidasi. | Validator kategori, lokasi, dan deskripsi pada `main.dart`. |
| 3 | Memastikan token tidak ditulis langsung pada source code. | Pemeriksaan file project menggunakan pencarian kata kunci token dan password. |
| 4 | Memastikan permission hanya diminta saat fitur digunakan. | Kode `foto-service.dart` dan pengujian fitur kamera atau galeri. |
| 5 | Memastikan aplikasi menangani kesalahan API dengan aman. | Kode `service-integrasi.dart` yang menangani timeout, status HTTP, dan format data. |

## Catatan

Pada project SI-FASKAM saat ini, autentikasi dan penyimpanan token belum diterapkan karena API yang digunakan masih berupa API simulasi. Pembahasan secure storage menjelaskan praktik keamanan yang perlu diterapkan apabila aplikasi sudah memiliki sistem login.
