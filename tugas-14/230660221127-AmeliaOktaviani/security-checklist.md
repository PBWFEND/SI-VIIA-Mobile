# Security Checklist — Aplikasi Penjualan Warung

**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  

## Daftar Pemeriksaan Keamanan

| No. | Pemeriksaan | Status | Bukti/Keterangan |
|---|---|---|---|
| 1 | Input wajib divalidasi sebelum data disimpan. | Selesai | Nama, kategori, harga, dan stok memiliki validator pada `TextFormField`. |
| 2 | Format dan batas input diperiksa. | Selesai | Harga dan stok hanya menerima angka. Nama dibatasi 100 karakter dan kategori 50 karakter. Harga harus lebih dari 0 dan stok tidak boleh negatif. |
| 3 | HTTPS digunakan untuk pengiriman data melalui jaringan. | Belum | Aplikasi belum terhubung ke backend atau mengirim data melalui jaringan. HTTPS perlu diterapkan jika integrasi server ditambahkan. |
| 4 | Token autentikasi tidak ditulis langsung di source code. | Selesai | Aplikasi belum memiliki fitur login maupun token autentikasi, sehingga tidak ada token yang ditanam dalam source code. |
| 5 | Token atau informasi rahasia tidak dicetak ke log. | Selesai | Aplikasi belum menggunakan token autentikasi dan tidak menampilkan token atau rahasia pada log. |
| 6 | Token autentikasi dihapus saat pengguna logout. | Belum | Fitur login dan logout belum tersedia. Penghapusan token perlu diterapkan apabila autentikasi ditambahkan. |
| 7 | Permission diminta sesuai kebutuhan fitur. | Selesai | Pemilihan foto dilakukan melalui file picker browser setelah pengguna menekan tombol Pilih Foto Produk. Aplikasi tidak meminta akses kamera saat pertama dibuka. |
| 8 | Penolakan atau pembatalan permission ditangani. | Sebagian | Pembatalan pemilihan foto dan kegagalan pemilihan ditangani. Penanganan permission kamera perangkat belum diterapkan karena aplikasi diuji melalui browser dan tidak menggunakan kamera langsung. |
| 9 | Pesan error tidak membocorkan informasi internal. | Selesai | Kegagalan pemilihan foto ditampilkan dengan pesan umum tanpa menampilkan detail exception. |
| 10 | Dependency dan batasan keamanan didokumentasikan. | Selesai | Dependency `image_picker`, cara menjalankan aplikasi, serta keterbatasan keamanan dijelaskan pada README.md. |

## Catatan Keamanan

Aplikasi Penjualan Warung saat ini masih berjalan secara lokal dan belum menggunakan backend, autentikasi, token, maupun komunikasi jaringan. Oleh karena itu, pemeriksaan HTTPS, validasi sisi server, dan pengelolaan token belum dapat diterapkan pada versi ini.

Validasi pada aplikasi Flutter berfungsi sebagai pemeriksaan awal di sisi klien. Jika aplikasi dikembangkan dengan backend, seluruh aturan penting tetap harus diperiksa kembali oleh server. Data barang dan foto juga masih disimpan sementara di memori aplikasi sehingga belum memiliki penyimpanan permanen.

## Kesimpulan

Validasi input, pembatasan format, dan penanganan pesan kesalahan telah diterapkan pada aplikasi. Beberapa aspek keamanan yang berkaitan dengan server, jaringan, dan autentikasi belum diterapkan karena fitur tersebut belum tersedia. Pengembangan berikutnya perlu mencakup backend, validasi sisi server, komunikasi HTTPS, serta penyimpanan data yang lebih aman dan permanen.
