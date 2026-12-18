# Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12  
**CPMK:** CPMK-4  

**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  

## Soal 1 — Validasi Client dan Server

Validasi client adalah pemeriksaan data yang dilakukan pada sisi aplikasi sebelum data dikirim atau diproses lebih lanjut. Pada Flutter, validasi dapat dilakukan menggunakan `TextFormField` dan fungsi `validator` untuk memeriksa apakah input wajib diisi, sesuai format, dan memenuhi aturan tertentu.

Sementara itu, validasi server dilakukan pada sisi backend ketika menerima data dari aplikasi. Server harus memeriksa kembali data karena permintaan dapat dikirim melalui aplikasi lain atau dimanipulasi tanpa melewati form Flutter.

Validasi pada form Flutter saja tidak cukup untuk melindungi aturan bisnis karena pengguna dapat mengubah permintaan aplikasi atau mengirim data secara langsung ke server. Oleh karena itu, jika aplikasi sudah menggunakan backend, aturan bisnis yang penting harus diperiksa kembali oleh server. Validasi client berfungsi membantu pengguna memasukkan data dengan benar, sedangkan validasi server menjadi pemeriksaan utama sebelum data diterima.

## Soal 2 — HTTPS dan Token

Pengiriman token melalui endpoint `http://api.example.com` memiliki risiko karena komunikasi HTTP tidak dienkripsi. Pihak lain yang berada di jalur komunikasi jaringan berpotensi menyadap atau mengubah data yang dikirim, termasuk token autentikasi.

Jika token berhasil diketahui pihak lain, token tersebut dapat disalahgunakan untuk mengakses layanan sebagai pengguna yang memiliki token tersebut.

Perbaikannya adalah menggunakan HTTPS agar komunikasi antara aplikasi dan server dienkripsi menggunakan TLS. Selain itu, aplikasi harus memastikan sertifikat server valid, tidak menonaktifkan pemeriksaan sertifikat, dan tidak menampilkan token pada log atau source code. Token juga perlu dikelola menggunakan penyimpanan aman pada perangkat.

## Soal 3 — Secure Storage

Token sebaiknya disimpan menggunakan penyimpanan aman platform karena token merupakan informasi autentikasi yang dapat digunakan untuk mengakses akun atau layanan pengguna. Jika token ditulis langsung pada source code, token dapat diketahui ketika kode diperiksa atau aplikasi dibongkar. Jika token ditulis pada log, informasi tersebut berisiko terbaca oleh pihak yang tidak berwenang.

Pada aplikasi mobile, penyimpanan aman seperti Keychain pada iOS atau Android Keystore dapat digunakan melalui mekanisme secure storage. Dengan demikian, token tidak disimpan sebagai teks biasa di dalam source code.

Ketika pengguna logout, aplikasi harus menghapus token yang tersimpan, membersihkan informasi sesi, dan mengarahkan pengguna kembali ke halaman login. Jika tersedia backend, aplikasi juga sebaiknya meminta server membatalkan atau mencabut sesi autentikasi tersebut.

Pada project Aplikasi Penjualan Warung yang dikerjakan, fitur login dan autentikasi belum diterapkan sehingga belum ada token yang perlu disimpan maupun dihapus saat logout.

## Soal 4 — Permission

Meminta permission kamera saat aplikasi pertama kali dibuka kurang tepat apabila fitur kamera hanya digunakan pada form tertentu. Permintaan terlalu awal dapat mengganggu pengalaman pengguna karena pengguna belum mengetahui alasan aplikasi membutuhkan akses kamera.

Alur yang lebih tepat adalah meminta permission ketika pengguna membuka fitur yang membutuhkan kamera, misalnya saat memilih atau mengambil foto produk. Sebelum meminta permission, aplikasi dapat menjelaskan tujuan penggunaan kamera. Jika pengguna memberikan izin, fitur dapat digunakan. Jika izin ditolak, aplikasi perlu memberikan informasi yang jelas dan menyediakan alternatif apabila memungkinkan.

Pada project Aplikasi Penjualan Warung yang dikerjakan, pemilihan foto menggunakan galeri melalui `image_picker`, bukan kamera. Pada Flutter Web, pemilihan foto dilakukan melalui file picker browser setelah pengguna menekan tombol Pilih Foto Produk. Dengan demikian, aplikasi tidak meminta permission kamera ketika pertama kali dibuka.

## Soal 5 — Security Checklist

Berikut lima pemeriksaan keamanan beserta bukti yang dapat digunakan:

| No. | Pemeriksaan Keamanan | Bukti |
|---|---|---|
| 1 | Memastikan input wajib diisi dan sesuai aturan validasi. | Hasil pengujian form ketika nama barang atau kategori dikosongkan menunjukkan pesan kesalahan. |
| 2 | Memastikan input harga dan stok sesuai aturan yang ditentukan. | Kode validator dan hasil pengujian input harga nol serta stok negatif. |
| 3 | Memastikan komunikasi jaringan menggunakan HTTPS jika aplikasi terhubung ke backend. | Konfigurasi endpoint HTTPS dan bukti pemeriksaan sertifikat TLS. |
| 4 | Memastikan token tidak ditulis langsung pada source code atau log. | Pemeriksaan source code dan log aplikasi yang tidak memuat token. |
| 5 | Memastikan permission hanya diminta ketika fitur yang membutuhkannya digunakan. | Pengujian pemilihan foto melalui tombol Pilih Foto Produk tanpa meminta akses kamera saat aplikasi dibuka. |

**Catatan kondisi project:** Aplikasi Penjualan Warung saat ini belum menggunakan backend, autentikasi, token, maupun komunikasi jaringan. Oleh karena itu, pemeriksaan HTTPS dan token dicatat sebagai langkah keamanan yang perlu diterapkan apabila fitur backend dan login ditambahkan.