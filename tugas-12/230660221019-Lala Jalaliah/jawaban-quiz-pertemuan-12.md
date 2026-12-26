# Jawaban Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12  
**CPMK:** CPMK-4

## Soal 1 — Validasi Client dan Server

Validasi client adalah pemeriksaan data yang dilakukan langsung pada aplikasi Flutter sebelum data dikirim ke server. Contohnya, memeriksa apakah judul surat sudah diisi dan tidak melebihi 100 karakter.

Validasi server adalah pemeriksaan data yang dilakukan oleh backend setelah menerima permintaan dari aplikasi. Pemeriksaan ini memastikan data sesuai dengan aturan bisnis.

Validasi pada form Flutter saja tidak cukup karena pengguna dapat memanipulasi aplikasi atau mengirim permintaan langsung tanpa melalui form. Oleh karena itu, server tetap harus melakukan validasi agar data yang masuk sesuai dengan aturan.

## Soal 2 — HTTPS dan Token

Pengiriman token melalui endpoint HTTP berisiko karena komunikasi tidak terenkripsi. Token dapat disadap oleh pihak lain melalui jaringan dan disalahgunakan untuk mengakses data atau akun pengguna.

Perbaikannya adalah menggunakan HTTPS agar komunikasi antara aplikasi dan server terenkripsi. Selain itu, token tidak boleh ditulis langsung pada source code, URL, maupun log aplikasi.

## Soal 3 — Secure Storage

Token sebaiknya disimpan menggunakan secure storage karena memanfaatkan mekanisme keamanan pada platform, seperti Keychain pada iOS dan penyimpanan berbasis Android Keystore.

Jika token ditulis pada source code, token dapat diketahui ketika kode diperiksa. Jika token ditulis pada log, token dapat terbaca oleh pihak yang memiliki akses ke log tersebut.

Saat pengguna logout, aplikasi harus menghapus token dari secure storage agar token tidak dapat digunakan kembali melalui perangkat tersebut.

## Soal 4 — Permission

Meminta permission kamera saat pertama kali aplikasi dibuka kurang tepat karena pengguna belum tentu langsung membutuhkan fitur kamera. Hal ini dapat mengganggu pengalaman pengguna dan membuat pengguna menolak izin yang diminta.

Alur yang lebih tepat adalah meminta permission ketika pengguna membuka form dan memilih fitur ambil foto. Aplikasi menjelaskan tujuan penggunaan kamera, kemudian meminta izin kepada pengguna. Jika izin ditolak, aplikasi harus menampilkan pesan yang sesuai dan tetap memungkinkan pengguna menggunakan fitur lain yang tidak membutuhkan kamera.

## Soal 5 — Security Checklist

| No | Pemeriksaan Keamanan | Bukti Pemeriksaan |
|---|---|---|
| 1 | Validasi input wajib diterapkan pada form | Kode validator dan hasil pengujian unit test |
| 2 | Komunikasi API menggunakan HTTPS | URL endpoint menggunakan protokol HTTPS |
| 3 | Token tidak ditulis pada source code atau log | Pemeriksaan source code dan log aplikasi |
| 4 | Permission diminta sesuai kebutuhan fitur | Pengujian permission kamera saat fitur foto digunakan |
| 5 | Penanganan kesalahan API diterapkan | Bukti pengujian kondisi timeout, error, dan respons gagal |

## Catatan

Pada project Tugas 12, autentikasi dan token belum digunakan karena aplikasi menggunakan API demonstrasi. Oleh karena itu, secure storage belum diterapkan. Pembahasan secure storage pada jawaban ini merupakan penjelasan konsep sesuai materi perkuliahan.
