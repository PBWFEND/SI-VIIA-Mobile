# Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 11  
**CPMK:** CPMK-3

## 1. Pemilihan Fitur

Fitur perangkat dipilih berdasarkan kebutuhan pengguna dan proses bisnis aplikasi. Fitur yang dipilih harus dapat membantu pengguna menjalankan aktivitas dengan lebih mudah.

Pada aplikasi Pengelolaan Surat Masuk UKM, fitur kamera dipilih karena pengurus dapat mengambil foto dokumen surat fisik sebagai dokumentasi. Fitur ini memudahkan pengguna melampirkan bukti visual ketika menambahkan data surat masuk.

## 2. Permission

Permission diperlukan karena fitur perangkat seperti kamera membutuhkan akses terhadap sumber daya perangkat yang bersifat pribadi. Aplikasi harus meminta izin pengguna sebelum menggunakan kamera.

Kondisi yang perlu ditangani aplikasi adalah:
- **Permission diberikan:** aplikasi dapat melanjutkan proses pengambilan foto.
- **Permission ditolak:** aplikasi menampilkan informasi bahwa akses kamera tidak diizinkan.
- **Permission tidak tersedia:** aplikasi menampilkan pesan bahwa fitur kamera tidak dapat digunakan pada perangkat tersebut.

## 3. Pembatalan Pemilihan

`XFile?` merupakan tipe data yang memungkinkan hasil pemilihan gambar berupa objek `XFile` atau `null`.

Nilai `null` berarti pengguna membatalkan proses pengambilan gambar atau tidak menghasilkan file foto. Aplikasi harus menangani kondisi tersebut tanpa menyebabkan error dan tidak mengubah foto yang sudah dipilih sebelumnya.

Pada aplikasi saya, jika pengguna membatalkan pengambilan foto, aplikasi tetap berada pada form surat sehingga pengguna dapat melanjutkan pengisian data.

## 4. Service Layer

Service layer bertanggung jawab menangani proses yang berkaitan dengan fitur perangkat, seperti memanggil package kamera dan mengembalikan hasil pengambilan foto.

Pada project saya, proses tersebut dipisahkan ke dalam class `FotoService` melalui method `ambilFoto()`.

Pemisahan ini dilakukan agar widget hanya bertanggung jawab terhadap tampilan dan perubahan state, sedangkan proses akses perangkat ditangani oleh service. Dengan demikian, kode menjadi lebih terstruktur, mudah dipahami, dan lebih mudah dikembangkan.

## 5. State Fitur Perangkat

State minimal yang perlu ditangani saat menggunakan fitur perangkat adalah:

- **Loading:** ketika aplikasi sedang menjalankan proses pengambilan foto.
- **Success:** ketika foto berhasil diambil dan ditampilkan sebagai preview.
- **Cancelled:** ketika pengguna membatalkan pengambilan foto.
- **Error:** ketika proses pengambilan foto mengalami kegagalan.
- **Permission Denied:** ketika pengguna tidak memberikan izin akses kamera.

Perlakuan untuk setiap kondisi berbeda:
- **Berhasil:** aplikasi menyimpan hasil foto sementara dan menampilkan preview.
- **Dibatalkan:** aplikasi kembali ke kondisi sebelumnya tanpa menampilkan pesan error.
- **Permission ditolak:** aplikasi menampilkan informasi bahwa izin kamera diperlukan dan tidak melanjutkan proses pengambilan foto.

## Kesimpulan

Melalui penerapan fitur kamera pada aplikasi Pengelolaan Surat Masuk UKM, saya memahami bahwa penggunaan fitur perangkat perlu memperhatikan kebutuhan pengguna, permission, pembatalan proses, pemisahan service layer, dan pengelolaan state. Hal tersebut penting agar fitur dapat berjalan dengan baik dan mudah digunakan.