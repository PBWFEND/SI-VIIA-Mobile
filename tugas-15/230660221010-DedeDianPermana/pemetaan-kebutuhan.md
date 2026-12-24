# Pemetaan Kebutuhan SiRuang Kampus

## 1. Gambaran Kebutuhan Proyek

SiRuang Kampus merupakan aplikasi Sistem Informasi Peminjaman Ruang Kelas yang dikembangkan secara bertahap dalam mata kuliah Pemrograman Aplikasi Bergerak.

Kebutuhan awal proyek berfokus pada proses peminjaman ruang kelas di lingkungan kampus. Mahasiswa membutuhkan sarana untuk mengajukan peminjaman ruang bagi kegiatan diskusi kelompok, rapat organisasi, dan pengerjaan tugas. Petugas membutuhkan sarana untuk memeriksa jadwal serta mencatat permohonan peminjaman.

Pengembangan aplikasi selanjutnya mencakup antarmuka Flutter, navigasi, pengelolaan data, validasi formulir, integrasi REST API, pemilihan dokumen, dan pengujian aplikasi.

## 2. Pemetaan Kebutuhan dan Implementasi

| No. | Kebutuhan | Fitur/Implementasi | File atau Bagian Aplikasi | Status |
|---|---|---|---|---|
| 1 | Pengguna membutuhkan aplikasi untuk mengelola data peminjaman ruang kelas. | Halaman Peminjaman untuk menampilkan dan mengelola data peminjaman. | `lib/main.dart`, `lib/crud_lokal.dart` | Terpenuhi sebagian |
| 2 | Pengguna membutuhkan formulir untuk memasukkan data peminjaman. | Formulir untuk memasukkan informasi peminjaman. | `lib/crud_lokal.dart`, `lib/form_interaksi.dart` | Terpenuhi |
| 3 | Data yang dimasukkan perlu diperiksa. | Validasi nama ruangan minimal 2 karakter dan tujuan minimal 5 karakter. | `lib/form_interaksi.dart`, `lib/crud_lokal.dart` | Terpenuhi |
| 4 | Pengguna perlu melihat dan mengelola data yang sudah dimasukkan. | Operasi CRUD lokal, meliputi tambah, tampil, ubah, dan hapus data. | `lib/crud_lokal.dart` | Terpenuhi untuk pengelolaan lokal |
| 5 | Aplikasi membutuhkan data dari layanan eksternal untuk praktik integrasi. | Pengambilan data pengguna dan posting melalui REST API JSONPlaceholder. | `lib/services/integrasi_service.dart`, `lib/models/data_user.dart`, `lib/models/data_pengajuan.dart` | Terpenuhi untuk demonstrasi API |
| 6 | Pengguna perlu memperoleh informasi proses pemuatan data. | Tampilan loading, error, data kosong, dan tombol coba lagi atau refresh. | `lib/main.dart`, `lib/halaman_api.dart` | Terpenuhi |
| 7 | Pengguna perlu memilih dokumen dari perangkat. | File Picker untuk memilih dokumen dan menampilkan informasi file. | `lib/halaman_file_picker.dart`, `lib/services/file_service.dart` | Terpenuhi untuk pemilihan file |
| 8 | Pengguna membutuhkan navigasi yang mudah dipahami. | Navigasi bawah antara menu Peminjaman dan Data API. | `lib/main.dart` | Terpenuhi |
| 9 | Petugas perlu memeriksa jadwal dan ketersediaan ruang. | Belum terdapat fitur pemeriksaan jadwal dan ketersediaan ruang yang terintegrasi secara khusus. | Belum tersedia sebagai fitur tersendiri | Belum terpenuhi |
| 10 | Sistem perlu membedakan akses mahasiswa dan petugas. | Belum terdapat autentikasi dan pengaturan hak akses berdasarkan peran pengguna. | Belum tersedia | Belum terpenuhi |
| 11 | Data peminjaman perlu tersimpan secara permanen. | Data CRUD saat ini dikelola secara lokal di memori aplikasi. | `lib/crud_lokal.dart` | Terpenuhi sebagian |
| 12 | Dokumen pendukung peminjaman perlu dapat dikirim dan disimpan. | File Picker baru digunakan untuk memilih file dan menampilkan informasinya. | `lib/halaman_file_picker.dart`, `lib/services/file_service.dart` | Terpenuhi sebagian |

## 3. Gambaran Arsitektur Aplikasi Saat Ini

Aplikasi menggunakan Flutter sebagai antarmuka pengguna. Pengelolaan peminjaman dilakukan secara lokal di dalam aplikasi, sedangkan fitur Data API mengambil data dari layanan JSONPlaceholder. Pemilihan dokumen menggunakan layanan File Picker pada platform yang menjalankan aplikasi.

```mermaid
flowchart TD
    A[Pengguna] --> B[SiRuang Kampus - Flutter]
    B --> C[Navigasi Peminjaman]
    B --> D[Navigasi Data API]
    C --> E[Formulir dan Validasi]
    E --> F[CRUD Lokal]
    F --> G[Data dalam Memori]
    D --> H[IntegrasiService]
    H --> I[REST API JSONPlaceholder]
    I --> J[Data JSON]
    J --> K[Model Data]
    K --> D
    B --> L[Halaman File Picker]
    L --> M[FileService]
    M --> N[Pemilih Dokumen Perangkat]
    N --> O[Informasi Nama dan Ukuran File]
```

Arsitektur tersebut menggambarkan implementasi yang tersedia saat ini. Aplikasi belum menggunakan backend khusus SiRuang Kampus maupun database permanen. Data peminjaman lokal tidak dikirim ke JSONPlaceholder sebagai data produksi.

## 4. Keputusan Teknis

### Keputusan 1 — Menggunakan Flutter dan Material Design 3

**Kebutuhan:** Aplikasi membutuhkan antarmuka yang konsisten dan dapat dikembangkan untuk beberapa platform.

**Keputusan:** Pengembangan antarmuka menggunakan Flutter dengan Material Design 3. Konfigurasi tema menggunakan `ColorScheme.fromSeed` dan `useMaterial3: true`.

**Alasan:** Flutter menyediakan widget untuk membangun antarmuka dan mengelola interaksi pengguna dalam satu proyek.

**Konsekuensi:** Antarmuka dapat dikembangkan untuk beberapa platform. Namun, tampilan dan perilakunya tetap perlu diuji pada setiap platform yang ditargetkan.

### Keputusan 2 — Menggunakan CRUD Lokal untuk Data Peminjaman

**Kebutuhan:** Pengguna membutuhkan proses tambah, tampil, ubah, dan hapus data peminjaman.

**Keputusan:** Pengelolaan CRUD dilakukan secara lokal di dalam aplikasi menggunakan data dalam memori.

**Alasan:** Pendekatan ini memungkinkan proses pembelajaran dan pengujian interaksi CRUD tanpa harus membangun backend dan database terlebih dahulu.

**Konsekuensi:** Data dapat dikelola selama aplikasi berjalan, tetapi belum menjadi penyimpanan permanen dan dapat hilang ketika aplikasi dimulai ulang.

### Keputusan 3 — Menggunakan JSONPlaceholder untuk Latihan REST API

**Kebutuhan:** Aplikasi membutuhkan layanan eksternal untuk mempraktikkan komunikasi HTTP dan pengolahan data JSON.

**Keputusan:** Menggunakan package `http` dengan layanan JSONPlaceholder. Integrasi mengambil data dari endpoint `/users` dan `/posts`, serta menggunakan timeout 15 detik.

**Alasan:** Layanan tersebut menyediakan data contoh sehingga proses permintaan HTTP, penerimaan respons, dan pemetaan model dapat dipelajari tanpa membuat server sendiri.

**Konsekuensi:** Data yang ditampilkan merupakan data demonstrasi dan bukan data peminjaman ruang kampus yang sebenarnya. Integrasi ini belum menggantikan kebutuhan backend produksi.

### Keputusan 4 — Menggunakan File Picker untuk Pemilihan Dokumen

**Kebutuhan:** Pengguna membutuhkan fitur untuk memilih dokumen dari perangkat.

**Keputusan:** Menggunakan package `file_picker` dan layanan `FileService` untuk menangani pemilihan file.

**Alasan:** Fitur ini memungkinkan aplikasi mengakses pemilih dokumen pada platform yang didukung.

**Konsekuensi:** Aplikasi dapat menampilkan informasi file yang dipilih, seperti nama dan ukuran. File belum diunggah atau disimpan secara permanen pada server aplikasi.

### Keputusan 5 — Menerapkan Validasi pada Formulir

**Kebutuhan:** Data peminjaman harus memenuhi ketentuan dasar sebelum disimpan.

**Keputusan:** Menerapkan validasi nama ruangan minimal 2 karakter dan tujuan minimal 5 karakter.

**Alasan:** Validasi membantu mencegah masukan yang terlalu pendek dan memberikan umpan balik kepada pengguna.

**Konsekuensi:** Validasi dasar dapat dilakukan di sisi aplikasi, tetapi belum mencakup pemeriksaan benturan jadwal, ketersediaan ruang, maupun persetujuan petugas.

## 5. Kesimpulan Pemetaan

Implementasi SiRuang Kampus saat ini telah mencakup antarmuka aplikasi, navigasi, formulir peminjaman, validasi input, CRUD lokal, integrasi REST API demonstrasi, serta pemilihan dokumen.

Namun, masih terdapat kebutuhan yang belum terpenuhi sepenuhnya, terutama penyimpanan permanen menggunakan database, pemeriksaan jadwal dan ketersediaan ruang, autentikasi dan hak akses mahasiswa maupun petugas, serta pengunggahan dokumen ke server.

Pemetaan ini menjadi dasar untuk menentukan tindak lanjut pengembangan aplikasi setelah tahap dokumentasi dan pengujian.
