# Jawaban Quiz Pertemuan 12 - Validasi dan Keamanan Praktis

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12  
**CPMK:** CPMK-4  
**Nama:** Dede Dian Permana  
**NIM:** 230660221010  
**Kelas:** SI-VIIA

## Soal 1 - Validasi Client dan Server

Validasi client dilakukan langsung pada aplikasi sebelum data dikirim, misalnya memeriksa kolom kosong, format tanggal, dan panjang teks pada formulir Flutter. Tujuannya adalah memberikan respons cepat kepada pengguna dan mencegah kesalahan input sejak awal.

Sementara itu, validasi server dilakukan pada backend setelah menerima permintaan dari aplikasi. Validasi ini diperlukan untuk memastikan data benar-benar memenuhi aturan bisnis, seperti kelengkapan data, format, hak akses, dan ketentuan peminjaman.

Validasi pada form Flutter saja tidak cukup karena kode aplikasi client dapat dimodifikasi dan permintaan ke server dapat dibuat tanpa melalui formulir aplikasi. Oleh karena itu, server tetap harus melakukan pemeriksaan sendiri agar data yang tidak valid tidak dapat diproses.

## Soal 2 - HTTPS dan Token

Mengirim token melalui endpoint HTTP berisiko karena komunikasi tidak menggunakan enkripsi TLS. Pihak lain yang dapat menyadap jaringan berpotensi membaca token, mencuri informasi autentikasi, atau memanipulasi data yang dikirim.

Perbaikan yang harus dilakukan adalah menggunakan HTTPS agar komunikasi antara aplikasi dan server dienkripsi. Selain itu, server harus menggunakan sertifikat TLS yang valid, aplikasi tidak boleh menerima koneksi HTTP untuk komunikasi sensitif, dan token tidak boleh ditulis langsung pada source code atau dicetak ke log.

## Soal 3 - Secure Storage

Token sebaiknya disimpan menggunakan penyimpanan aman platform seperti Android Keystore atau iOS Keychain melalui mekanisme secure storage. Penyimpanan tersebut membantu melindungi informasi autentikasi menggunakan fasilitas keamanan sistem operasi.

Token tidak boleh ditulis pada source code karena dapat terbaca oleh orang lain ketika kode dibagikan atau aplikasi dianalisis. Token juga tidak boleh dicetak pada log karena dapat meninggalkan informasi autentikasi yang berisiko disalahgunakan.

Ketika pengguna logout, aplikasi harus menghapus token dari penyimpanan aman dan memori aplikasi. Jika backend mendukungnya, token atau sesi autentikasi juga harus dicabut di server agar tidak dapat digunakan kembali.

## Soal 4 - Permission

Meminta permission kamera ketika aplikasi pertama kali dibuka merupakan praktik yang kurang tepat karena kamera belum tentu langsung digunakan oleh pengguna. Permintaan tersebut juga dapat membuat pengguna merasa tidak nyaman dan menolak permission yang sebenarnya dibutuhkan oleh fitur tertentu.

Alur yang lebih tepat adalah meminta permission ketika pengguna membuka atau menggunakan fitur pengambilan foto. Aplikasi perlu menjelaskan tujuan penggunaan kamera sebelum meminta izin. Jika permission ditolak, aplikasi harus memberikan pesan yang jelas dan menyediakan alternatif penggunaan fitur tanpa kamera apabila memungkinkan.

Dengan cara tersebut, permission diberikan sesuai kebutuhan fitur dan prinsip penggunaan hak akses minimum.

## Soal 5 - Security Checklist

Berikut lima pemeriksaan keamanan untuk project aplikasi mobile beserta bukti yang dapat digunakan:

| No. | Pemeriksaan Keamanan | Bukti Pemeriksaan |
|---|---|---|
| 1 | Memastikan seluruh input wajib divalidasi. | Kode validator pada formulir dan hasil pengujian ketika kolom dikosongkan. |
| 2 | Memastikan komunikasi data sensitif menggunakan HTTPS. | Alamat endpoint HTTPS pada kode service dan hasil pemeriksaan koneksi jaringan. |
| 3 | Memastikan token tidak ditulis pada source code atau dicetak pada log. | Pemeriksaan source code dan hasil pemeriksaan log aplikasi. |
| 4 | Memastikan permission diminta sesuai kebutuhan fitur. | Kode permintaan permission dan hasil pengujian ketika fitur kamera digunakan serta ketika izin ditolak. |
| 5 | Memastikan dependency aplikasi diperiksa dan didokumentasikan. | Daftar dependency pada `pubspec.yaml` dan catatan pemeriksaan versi serta informasi keamanan paket. |

Kesimpulannya, keamanan aplikasi mobile perlu diterapkan melalui validasi client dan server, komunikasi HTTPS, penyimpanan token yang aman, penggunaan permission sesuai kebutuhan, serta pemeriksaan dependency secara berkala.
