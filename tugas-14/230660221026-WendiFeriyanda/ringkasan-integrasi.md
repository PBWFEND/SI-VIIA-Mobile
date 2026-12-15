# Ringkasan Integrasi SI RAKUS — Tugas 14

## 1. Tujuan

Tugas 14 menyatukan hasil pengembangan SI RAKUS dari Tugas 9 sampai Tugas 11 ke dalam satu aplikasi Flutter. Pengguna memulai dari halaman beranda, lalu dapat membuka katalog buku, halaman integrasi data, atau pemindai barcode. Integrasi ini bertujuan membuat alur penggunaan lebih terarah dan menjaga tampilan antarmodul tetap konsisten.

## 2. Modul yang diintegrasikan

### 2.1 Katalog Buku — Tugas 9

Modul katalog menggunakan REST API latihan `https://api.restful-api.dev/objects` melalui metode HTTP.

Fungsi yang tersedia:
- GET untuk mengambil data katalog latihan.
- POST untuk mengirim data buku contoh.
- Pencarian berdasarkan judul, penulis, atau kode barcode.
- Formulir buku yang memuat judul, penulis, penerbit, tahun, kategori, ringkasan, stok, dan kode barcode.
- Penanganan kondisi loading, error dengan aksi mencoba kembali, katalog kosong, serta hasil pencarian kosong.
- Aksi refresh untuk memuat ulang data.

Data dari endpoint ini merupakan data latihan/simulasi dan bukan katalog resmi Libsys.

### 2.2 Integrasi Data — Tugas 10

Modul ini mengambil data pengguna dari endpoint `/users` dan data aktivitas/post dari endpoint `/posts` pada JSONPlaceholder. Kedua data digabungkan menggunakan relasi `userId` pada post dengan `id` pada user.

Dokumentasi tampilan HP memperlihatkan keterangan bahwa 100 aktivitas simulasi berhasil digabungkan. Data tersebut hanya contoh integrasi dua endpoint, bukan riwayat peminjaman asli atau transaksi Libsys.

### 2.3 Pemindai Barcode — Tugas 11

Modul pemindai menggunakan paket `mobile_scanner` untuk membaca barcode atau QR Code melalui kamera perangkat Android. Setelah kode terbaca, aplikasi menampilkan hasil pemindaian dan menyediakan aksi **Gunakan untuk Pencarian**.

Kode hasil scan diteruskan ke halaman katalog melalui parameter awal `kodeAwal`, sehingga hasil scan digunakan sebagai kata kunci pencarian katalog. Kode uji yang berhasil dipindai adalah `DEMO-RAKUS-BOOK-001`.

## 3. Alur integrasi

```text
Beranda SI RAKUS
  ├── Katalog Buku (Tugas 9)
  │     ├── GET katalog latihan
  │     ├── Cari judul/penulis/barcode
  │     └── POST buku latihan
  │
  ├── Integrasi Data (Tugas 10)
  │     ├── GET /users
  │     ├── GET /posts
  │     └── Gabungkan dengan userId
  │
  └── Pindai Barcode (Tugas 11)
        └── Baca kode barcode/QR
              └── Kirim kode ke pencarian Katalog Buku
```

## 4. Model dan state yang digunakan

Pada modul katalog, data buku dikelola melalui model/layanan katalog. Hasil pemindaian barcode tidak membuat daftar buku baru, tetapi diteruskan ke halaman katalog yang sama sebagai kata kunci awal (`kodeAwal`). Dengan demikian, alur pemindai terhubung langsung dengan konteks pencarian katalog.

Modul JSONPlaceholder menggunakan struktur data pengguna dan post tersendiri karena bentuk serta sumber datanya berbeda dari data buku. Kesatuan ketiga modul diwujudkan melalui satu aplikasi, satu halaman beranda, navigasi antarmodul, dan konsistensi tampilan; bukan dengan memaksakan seluruh data dari endpoint berbeda ke satu model yang sama.

Data buku yang dikirim melalui POST dapat ditampilkan pada daftar selama sesi aplikasi. Cache yang digunakan bersifat sementara dan bukan penyimpanan permanen setelah aplikasi ditutup.

## 5. Penyempurnaan UI/UX

1. **Konsistensi komponen.** Tema Material 3, gaya kartu, tombol, input, ikon, dan jarak antarelemen diselaraskan di halaman beranda dan halaman modul.
2. **Navigasi lebih sederhana.** Beranda menjadi satu titik masuk menuju katalog, integrasi data, dan pemindai barcode.
3. **Umpan balik status.** Katalog menyediakan tampilan loading, error dengan aksi retry, empty state, dan pesan ketika pencarian tidak menemukan hasil.
4. **Formulir lebih nyaman.** Formulir POST memiliki validasi input dan dialog yang dapat digulir serta menyesuaikan area layar.
5. **Responsivitas.** Beranda menggunakan `LayoutBuilder` untuk menampilkan satu kolom pada layar sempit dan dua kolom pada layar lebih lebar. Halaman katalog juga menyesuaikan susunan kartu berdasarkan lebar layar.

## 6. Hasil pemeriksaan teknis

Berdasarkan keluaran terminal dan konfirmasi pengujian selama pengerjaan:

- `flutter analyze`: tidak ditemukan error; tersisa dua info lint terkait nama file `halaman-api.dart` dan `service-api.dart` yang belum menggunakan format `snake_case`.
- `flutter test`: 19 tes lulus.
- `flutter build apk --debug`: berhasil; ukuran file yang diperiksa 169.632.422 byte.
- `flutter build apk --release`: berhasil; output Flutter menampilkan ukuran 64,3 MB.
- APK Release berhasil dipasang pada HP Android menurut konfirmasi pengguna.
- Pengujian fungsional pada HP fisik dilaporkan berhasil, termasuk pemindaian kode `DEMO-RAKUS-BOOK-001`.

## 7. Perangkat pengujian dan batasan

Pengujian fungsional akhir dilakukan pada HP Android fisik. Emulator Pixel 7 API 37 pada laptop dengan RAM sekitar 3,8 GB sangat lambat dan layanan sistem Android sempat tidak stabil. Diagnosis lingkungan menunjukkan system image AVD menggunakan memori guest sekitar 4 GB, sehingga tidak sesuai dengan kapasitas RAM laptop. Karena itu, pengujian akhir dialihkan ke HP fisik.

Batasan fungsional aplikasi:
- REST API katalog adalah layanan simulasi, bukan sistem Libsys.
- JSONPlaceholder berisi data simulasi, bukan transaksi peminjaman perpustakaan nyata.
- Cache hasil POST hanya berlaku selama sesi aplikasi dan tidak menjadi penyimpanan permanen.
