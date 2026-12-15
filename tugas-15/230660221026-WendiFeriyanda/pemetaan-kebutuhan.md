# Pemetaan Kebutuhan dan Arsitektur SI RAKUS

## 1. Tujuan

Dokumen ini menghubungkan kebutuhan utama SI RAKUS dengan modul yang tersedia, status implementasi, dan hasil pemeriksaan. SI RAKUS merupakan project latihan mobile yang menggabungkan materi Tugas 9–11.

## 2. Pemetaan kebutuhan ke fitur

| ID | Kebutuhan utama | Fitur/halaman terkait | Status | Bukti/catatan |
|---|---|---|---|---|
| K-01 | Pengguna dapat memilih modul yang ingin digunakan dari satu aplikasi | Beranda SI RAKUS dan kartu navigasi ke tiga modul | Selesai | `bukti-pengujian/05-menu-modul-si-rakus.jpg` dan `06-beranda-si-rakus.jpg` |
| K-02 | Pengguna dapat mengambil dan melihat data katalog latihan | Halaman REST API (`HalamanApi`) dan service katalog | Selesai | `bukti-pengujian/02-katalog-rest-api.jpg`; GET menggunakan `api.restful-api.dev/objects` |
| K-03 | Pengguna dapat mencari buku berdasarkan judul, penulis, atau kode barcode | Kolom pencarian katalog | Selesai pada implementasi | Pencarian tersedia di halaman katalog; pengujian rinci untuk setiap jenis kata kunci perlu ditambah jika diminta |
| K-04 | Pengguna dapat mencoba mengirim data buku melalui POST | Formulir **Kirim Buku (POST)** | Diimplementasikan; hasil submit perlu disimpan sebagai bukti eksplisit | `bukti-pengujian/03-form-post-buku.jpg` membuktikan formulir tersedia. Screenshot respons setelah submit belum disertakan dalam bukti saat ini. |
| K-05 | Pengguna dapat melihat data pengguna dan aktivitas simulasi yang saling terkait | Halaman Integrasi Data; penggabungan `users` dan `posts` berdasarkan `userId` | Selesai | `bukti-pengujian/01-integrasi-jsonplaceholder.jpg`; halaman menampilkan 100 aktivitas simulasi berhasil digabungkan |
| K-06 | Pengguna dapat memindai barcode/QR untuk memulai pencarian katalog | Halaman Pindai Barcode menggunakan `mobile_scanner` | Selesai | `bukti-pengujian/07-barcode-berhasil-dipindai.jpg`; kode `DEMO-RAKUS-BOOK-001` terbaca |
| K-07 | Pengguna memperoleh informasi ketika daftar katalog kosong | Empty state pada halaman katalog | Selesai | `bukti-pengujian/04-kondisi-katalog-kosong.jpg` |
| K-08 | Tampilan menyesuaikan ukuran layar | `LayoutBuilder` pada beranda dan katalog | Selesai berdasarkan pemeriksaan ukuran | Pernah diperiksa pada lebar 400 px dan 900 px; satu kolom pada layar sempit dan dua kolom pada layar lebar |
| K-09 | Aplikasi dapat dibuat menjadi APK Android | Build Debug dan Release | Selesai | Debug berhasil dibuat; Release berhasil dibuat ukuran 64,3 MB dan pengguna mengonfirmasi instalasi di HP |

## 3. Gambaran arsitektur

Diagram berikut menggambarkan alur utama berdasarkan modul yang dilaporkan pada project. Setiap modul menggunakan service atau sumber data sesuai kebutuhannya; JSONPlaceholder adalah data simulasi yang terpisah dari katalog latihan.

```mermaid
flowchart TD
    A[SiRakusApp / BerandaSiRakus] --> B[Halaman Katalog - Tugas 9]
    A --> C[Halaman Integrasi - Tugas 10]
    A --> D[Halaman Pemindai - Tugas 11]
    B --> E[BukuApiService]
    E --> F[REST API simulasi api.restful-api.dev/objects]
    C --> G[HTTP GET users dan posts]
    G --> H[JSONPlaceholder]
    G --> I[Gabungkan berdasarkan userId]
    D --> J[mobile_scanner]
    J --> K[Kode barcode/QR]
    K --> L[Teruskan kode ke pencarian katalog]
    L --> B
```

## 4. Penjelasan komponen

| Komponen | Tanggung jawab |
|---|---|
| `SiRakusApp` / beranda | Menyediakan pintu masuk ke modul katalog, integrasi data, dan pemindai. |
| Halaman katalog (`HalamanApi`) | Menampilkan data katalog latihan, pencarian, keadaan loading/error/empty, dan formulir POST. |
| `BukuApiService` | Menangani komunikasi HTTP untuk operasi katalog. |
| Model buku API | Menyimpan struktur data buku yang ditampilkan pada modul katalog. |
| Halaman integrasi | Mengambil data `users` dan `posts`, lalu menggabungkannya menggunakan `userId`. |
| Halaman pemindai | Menggunakan kamera melalui `mobile_scanner` dan meneruskan hasil barcode ke pencarian katalog. |

## 5. Keputusan teknis (kebutuhan → keputusan → alasan → konsekuensi)

### Keputusan 1 — REST API simulasi untuk latihan katalog

- **Kebutuhan:** mempraktikkan pengambilan dan pengiriman data katalog.
- **Keputusan:** menggunakan `api.restful-api.dev/objects` melalui HTTP GET dan POST.
- **Alasan:** endpoint publik dapat digunakan untuk latihan tanpa membangun backend sendiri.
- **Konsekuensi:** membutuhkan koneksi internet dan data yang digunakan bukan katalog resmi; penyimpanan pada layanan simulasi/cache aplikasi tidak dapat disamakan dengan database perpustakaan produksi.

### Keputusan 2 — JSONPlaceholder untuk integrasi data

- **Kebutuhan:** menggabungkan dua sumber data yang mempunyai relasi.
- **Keputusan:** mengambil `/users` dan `/posts`, kemudian mencocokkan `userId`.
- **Alasan:** endpoint menyediakan contoh data berelasi yang sesuai untuk latihan integrasi.
- **Konsekuensi:** hasilnya hanya aktivitas simulasi, bukan riwayat peminjaman atau data Libsys.

### Keputusan 3 — Package `mobile_scanner` untuk barcode

- **Kebutuhan:** pengguna dapat memasukkan kode buku melalui kamera, bukan mengetik semuanya.
- **Keputusan:** memakai package `mobile_scanner` untuk membaca barcode/QR dan meneruskan string hasil scan ke pencarian.
- **Alasan:** mengurangi input manual dan menghubungkan modul pemindai dengan katalog.
- **Konsekuensi:** membutuhkan izin kamera, pencahayaan yang cukup, dan kode barcode yang sama dengan nilai pada data katalog.

### Keputusan 4 — Layout responsif dengan `LayoutBuilder`

- **Kebutuhan:** beranda dan katalog tetap nyaman digunakan pada ukuran layar berbeda.
- **Keputusan:** menyesuaikan tata letak berdasarkan ruang yang tersedia, dengan perubahan jumlah kolom pada lebar tertentu.
- **Alasan:** ukuran ruang widget dapat berbeda dari ukuran layar secara keseluruhan.
- **Konsekuensi:** titik perubahan layout perlu diuji pada ukuran layar sempit dan lebar. Pemeriksaan yang tercatat dilakukan pada 400 px dan 900 px.

### Keputusan 5 — Pengujian akhir pada HP fisik

- **Kebutuhan:** memeriksa APK Android dan fitur kamera pada perangkat nyata.
- **Keputusan:** menggunakan HP Android fisik untuk instalasi dan pengujian akhir, bukan emulator pada laptop pengembang.
- **Alasan:** emulator API 37 pada laptop dengan RAM sekitar 3,8 GB berjalan sangat lambat dan beberapa proses sistem mengalami ANR.
- **Konsekuensi:** hasil pengujian dalam dokumen ini mengacu pada HP fisik; emulator tidak dinyatakan sebagai target pengujian akhir.

## 6. Batasan pemetaan

- Data katalog dan integrasi masih berupa data simulasi eksternal.
- Cache hasil POST di sisi aplikasi bersifat sementara dalam sesi sesuai implementasi yang tercatat; perlu ditinjau kembali untuk penyimpanan persisten.
- Tidak ada klaim bahwa modul integrasi sudah terhubung dengan sistem Libsys.
- Pengujian jaringan gagal, validasi semua variasi input, dan pengujian terpisah seluruh fitur pada APK Release belum memiliki bukti lengkap.
