# Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

| | |
|:--|:--|
| **Nama** | Wendi Feriyanda |
| **NIM** | 230660221026 |
| **Kelas** | SI-VIIA |

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 12 | **CPMK:** CPMK-4  
**Project:** SI RAKUS (Sistem Rak Kampus)

---

## Soal 1 — Validasi Client dan Server

Validasi client adalah pemeriksaan data yang dilakukan langsung di aplikasi sebelum data dikirim ke server. Contohnya, pada form tambah buku SI RAKUS, aplikasi memeriksa apakah judul buku, penulis, dan kode barcode sudah diisi. Jika ada kolom wajib yang kosong, aplikasi akan menampilkan pesan agar pengguna melengkapinya.

Sementara itu, validasi server adalah pemeriksaan yang dilakukan oleh server setelah menerima data dari aplikasi. Server memeriksa apakah data sesuai dengan aturan yang berlaku, misalnya kode buku tidak boleh sama dengan data yang sudah tersimpan.

Validasi pada form Flutter saja tidak cukup karena pengguna bisa saja melewati pemeriksaan aplikasi dengan mengirim permintaan API secara langsung. Oleh karena itu, aturan bisnis yang penting harus tetap diperiksa oleh server. Validasi client membantu kenyamanan pengguna, sedangkan validasi server menjaga agar data yang masuk tetap sesuai aturan.

## Soal 2 — HTTPS dan Token

Mengirim token melalui endpoint `http://api.example.com` memiliki risiko karena HTTP tidak mengenkripsi komunikasi. Token dapat disadap oleh pihak lain ketika data dikirim melalui jaringan, misalnya ketika pengguna menggunakan Wi-Fi publik. Jika token berhasil dicuri, pihak tersebut berpotensi menggunakannya untuk mengakses akun atau layanan yang dimiliki pengguna.

Perbaikan yang harus dilakukan adalah menggunakan HTTPS, yaitu komunikasi yang dilindungi oleh enkripsi TLS. Dengan HTTPS, token dan data yang dikirim menjadi lebih terlindungi dari penyadapan maupun perubahan selama proses pengiriman.

Selain itu, token tidak boleh ditampilkan dalam pesan error atau log aplikasi. Token juga perlu memiliki masa berlaku dan mekanisme pencabutan agar akses dapat dihentikan ketika diperlukan.

## Soal 3 — Secure Storage

Token sebaiknya disimpan menggunakan penyimpanan aman platform karena token merupakan informasi rahasia yang dapat digunakan untuk mengakses layanan pengguna.

Jika token ditulis langsung pada source code, token berisiko diketahui orang lain ketika kode dibagikan atau diunggah ke GitHub. Begitu juga jika token ditulis dalam log, token dapat terbaca oleh orang yang memiliki akses ke log tersebut.

Pada aplikasi Flutter, salah satu pilihan penyimpanan aman adalah package `flutter_secure_storage`, yang memanfaatkan mekanisme keamanan penyimpanan pada platform seperti Android dan iOS.

Ketika pengguna melakukan logout, aplikasi sebaiknya:

1. Menghapus token dari secure storage.
2. Menghapus informasi sesi pengguna yang masih tersimpan.
3. Menghentikan akses ke halaman yang membutuhkan autentikasi.
4. Mengarahkan pengguna kembali ke halaman login.

Dengan begitu, pengguna berikutnya tidak dapat menggunakan sesi milik pengguna sebelumnya.

## Soal 4 — Permission

Meminta permission kamera saat aplikasi pertama kali dibuka merupakan cara yang kurang tepat apabila kamera hanya digunakan pada fitur tertentu. Pengguna bisa merasa terganggu karena aplikasi meminta akses kamera sebelum pengguna mengetahui kegunaannya.

Alur yang lebih tepat adalah meminta permission ketika pengguna akan menggunakan fitur yang membutuhkan kamera. Contohnya pada SI RAKUS, permission kamera diminta ketika pengguna menekan menu **Pindai Barcode Buku**, bukan ketika pertama kali membuka aplikasi.

Alur yang disarankan:

1. Pengguna membuka aplikasi SI RAKUS.
2. Pengguna memilih menu Pindai Barcode Buku.
3. Aplikasi menjelaskan bahwa kamera diperlukan untuk membaca barcode buku.
4. Aplikasi meminta izin kamera kepada pengguna.
5. Jika izin diberikan, kamera aktif dan proses pemindaian dimulai.
6. Jika izin ditolak, aplikasi menampilkan pesan bahwa akses kamera belum diberikan serta petunjuk untuk mengaktifkannya.

Dengan cara ini, permission diminta sesuai kebutuhan fitur dan pengguna lebih memahami alasan aplikasi membutuhkan akses kamera.

## Soal 5 — Security Checklist

Berikut lima pemeriksaan keamanan yang dapat dilakukan pada project SI RAKUS.

| No. | Pemeriksaan keamanan | Bukti yang dapat digunakan |
|---|---|---|
| 1 | Memastikan komunikasi API menggunakan HTTPS, bukan HTTP. | Pemeriksaan URL pada file service API dan bukti permintaan menggunakan HTTPS. |
| 2 | Memastikan tidak ada token, password, atau API key rahasia yang ditulis langsung pada source code. | Pemeriksaan source code dan repository GitHub. |
| 3 | Memastikan form memeriksa data sebelum dikirim, seperti kolom wajib dan format data. | Screenshot pengujian ketika form kosong atau berisi data tidak sesuai. |
| 4 | Memastikan permission kamera hanya diminta ketika fitur pemindaian barcode digunakan. | Screenshot aplikasi saat membuka halaman utama dan ketika membuka fitur pemindai barcode. |
| 5 | Memastikan token disimpan secara aman dan dihapus ketika pengguna logout. | Pemeriksaan implementasi secure storage serta hasil pengujian token sebelum dan sesudah logout. |

**Catatan penerapan pada SI RAKUS:** project saat ini menggunakan API untuk keperluan latihan integrasi data dan fitur pemindaian barcode. Apabila autentikasi pengguna dan token belum diterapkan, pemeriksaan nomor 5 dapat ditulis sebagai pemeriksaan yang direncanakan untuk pengembangan berikutnya, bukan sebagai fitur yang sudah berhasil diuji.

---

## Kesimpulan

Keamanan aplikasi tidak hanya bergantung pada tampilan atau validasi form. Aplikasi juga perlu memastikan komunikasi data terlindungi, informasi rahasia tidak mudah diketahui, permission digunakan sesuai kebutuhan, dan data tetap diperiksa oleh server. Dengan menerapkan hal tersebut, aplikasi SI RAKUS dapat menjadi lebih aman dan nyaman digunakan.
