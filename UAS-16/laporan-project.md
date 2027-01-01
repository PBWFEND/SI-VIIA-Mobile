# LAPORAN PROJECT AKHIR UAS 16
# SiRuang Kampus — Sistem Informasi Peminjaman Ruang Kelas

| Informasi | Keterangan |
|---|---|
| Nama | Dede Dian Permana |
| NIM | 230660221010 |
| Kelas | SI-VIIA |
| Mata Kuliah | Pemrograman Aplikasi Bergerak |
| Versi Aplikasi | 1.0.0+1 |
| Tanggal Pengujian Final | 1 Januari 2027 |

---

## 1. Judul

**SiRuang Kampus: Aplikasi Sistem Informasi Peminjaman Ruang Kelas**

SiRuang Kampus merupakan aplikasi berbasis Flutter yang menyediakan fitur pengelolaan data peminjaman ruang kelas, validasi formulir, integrasi REST API demonstrasi, dan pemilihan dokumen pendukung.

## 2. Pendahuluan

### 2.1 Latar Belakang

Kegiatan akademik dan organisasi di lingkungan kampus sering membutuhkan ruang untuk diskusi kelompok, rapat, praktikum, presentasi, dan kegiatan lainnya. Proses peminjaman ruang membutuhkan informasi yang jelas dan pencatatan data pengajuan agar pengelolaannya lebih teratur.

Berdasarkan kebutuhan tersebut, dikembangkan SiRuang Kampus sebagai aplikasi Sistem Informasi Peminjaman Ruang Kelas. Project ini dikembangkan secara bertahap sejak Tugas 1 dan dilanjutkan melalui integrasi fitur serta pengujian hingga Tugas 15.

### 2.2 Pengguna

Pengguna yang menjadi sasaran project adalah:

1. Mahasiswa, sebagai pihak yang membutuhkan sarana untuk mengajukan peminjaman ruang kelas bagi kegiatan akademik maupun organisasi.
2. Petugas kampus, sebagai pihak yang menjadi sasaran pengelolaan permohonan dan informasi peminjaman ruang.

Aplikasi yang diserahkan saat ini belum memiliki autentikasi atau pemisahan hak akses berdasarkan kedua peran tersebut.

### 2.3 Tujuan Project

Tujuan pengembangan SiRuang Kampus adalah:

1. Menyediakan antarmuka untuk mengelola data peminjaman ruang kelas.
2. Menyediakan formulir dengan validasi untuk membantu menjaga kualitas data masukan.
3. Menerapkan operasi tambah, tampil, ubah, dan hapus data peminjaman.
4. Menerapkan integrasi REST API sebagai demonstrasi komunikasi data.
5. Menyediakan fitur pemilihan dokumen pendukung.
6. Menghasilkan aplikasi yang dapat dijalankan dan diperiksa melalui pengujian kode serta pengujian penggunaan.

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan project ditentukan berdasarkan konsep awal SiRuang Kampus, perkembangan tugas Pemrograman Aplikasi Bergerak dari Tugas 1 sampai Tugas 15, hasil implementasi sebelumnya, laporan bug, dan hasil pengujian.

Kebutuhan diprioritaskan sebagai berikut:

| ID | Kebutuhan | Prioritas | Sumber Kebutuhan | Keterangan |
|---|---|---|---|---|
| F-01 | Mengelola data peminjaman melalui operasi tambah, tampil, ubah, dan hapus. | Tinggi | Kebutuhan awal project dan pengembangan CRUD | Diimplementasikan secara lokal. |
| F-02 | Memvalidasi informasi yang dimasukkan melalui formulir. | Tinggi | Pengembangan validasi pada tugas sebelumnya | Memeriksa nama ruangan, kategori, tanggal, waktu, dan tujuan. |
| F-03 | Menampilkan informasi data dari layanan REST API. | Tinggi | Integrasi API Tugas 10 dan pengembangan berikutnya | Menggunakan JSONPlaceholder. |
| F-04 | Memilih dokumen pendukung peminjaman. | Tinggi | Pengembangan File Picker Tugas 11 | Memeriksa format dan ukuran dokumen. |
| F-05 | Menyediakan navigasi antarhalaman aplikasi. | Tinggi | Pengembangan antarmuka dan integrasi project | Menu Peminjaman dan Data API. |
| F-06 | Memastikan penanganan error dan fungsi pemilihan dokumen sesuai harapan. | Tinggi | Laporan bug dan test regresi Tugas 13 serta perbaikan UAS 16 | Diuji melalui test otomatis. |
| F-07 | Menyimpan data peminjaman secara permanen. | Sedang | Evaluasi dan tindak lanjut Tugas 15 | Belum menggunakan database permanen. |
| F-08 | Memeriksa jadwal dan benturan peminjaman ruang. | Sedang | Kebutuhan awal sistem peminjaman ruang | Belum tersedia sebagai pemeriksaan terintegrasi. |
| F-09 | Menyediakan autentikasi dan hak akses mahasiswa serta petugas. | Sedang | Kebutuhan sistem informasi peminjaman | Belum diimplementasikan. |
| F-10 | Mengunggah dan menyimpan dokumen pada server. | Sedang | Evaluasi fitur File Picker | Belum tersedia karena File Picker baru digunakan untuk pemilihan dokumen. |

Prioritas tinggi difokuskan pada fitur yang sudah dikembangkan dan dapat diuji dalam versi final. Kebutuhan prioritas sedang menjadi batasan dan arah pengembangan berikutnya.

### 3.2 Rancangan dan Keputusan Teknis

#### A. Flutter dan Material Design 3

**Kebutuhan:** Aplikasi membutuhkan antarmuka yang konsisten dan dapat dikembangkan untuk beberapa platform.

**Keputusan:** Menggunakan Flutter dengan Material Design 3 dan konfigurasi tema berbasis `ColorScheme.fromSeed`.

**Alasan:** Flutter menyediakan widget untuk membangun antarmuka dan menangani interaksi dalam satu project.

**Konsekuensi:** Project dapat disiapkan untuk beberapa platform, tetapi tampilan dan perilaku aplikasi tetap perlu diuji pada setiap platform yang menjadi target penggunaan.

#### B. Pengelolaan CRUD Lokal

**Kebutuhan:** Pengguna membutuhkan proses penambahan, penampilan, perubahan, dan penghapusan data peminjaman.

**Keputusan:** Menggunakan daftar data dalam memori aplikasi pada `crud_lokal.dart`.

**Alasan:** Pendekatan tersebut dapat digunakan untuk menerapkan dan menguji alur CRUD tanpa harus membangun backend dan database terlebih dahulu.

**Konsekuensi:** Data dapat dikelola selama aplikasi berjalan, tetapi belum menjadi penyimpanan permanen dan tidak dijamin tetap tersedia setelah aplikasi dimulai ulang.

#### C. Integrasi REST API

**Kebutuhan:** Project membutuhkan praktik komunikasi HTTP dan pengolahan data JSON.

**Keputusan:** Menggunakan package `http` dan layanan JSONPlaceholder melalui endpoint `/users` dan `/posts`, dengan timeout 15 detik.

**Alasan:** JSONPlaceholder menyediakan data demonstrasi yang dapat digunakan untuk mempelajari proses pengambilan dan pengolahan data dari layanan eksternal.

**Konsekuensi:** Data yang ditampilkan bukan data pengajuan peminjaman ruang kampus sebenarnya. Layanan tersebut belum menjadi backend produksi aplikasi.

#### D. File Picker

**Kebutuhan:** Pengguna perlu memilih dokumen pendukung dari perangkat.

**Keputusan:** Menggunakan package `file_picker` melalui `FileService`.

**Alasan:** Mempermudah pemilihan dokumen dari perangkat dan pemeriksaan informasi dokumen.

**Konsekuensi:** Dokumen yang dipilih hanya ditampilkan informasinya, belum diunggah dan disimpan secara permanen pada server.

#### E. Validasi Formulir

**Kebutuhan:** Data peminjaman perlu memenuhi ketentuan dasar sebelum disimpan.

**Keputusan:** Menggunakan fungsi validasi untuk nama ruangan, kategori, tanggal, waktu, dan tujuan.

**Alasan:** Validasi memberikan umpan balik ketika data kosong, format tidak sesuai, atau panjang teks tidak memenuhi ketentuan.

**Konsekuensi:** Validasi dasar pada aplikasi sudah tersedia, tetapi pemeriksaan benturan jadwal dan ketersediaan ruang belum terintegrasi.

### 3.3 Implementasi

Project dikembangkan dengan Flutter dan menggunakan struktur source code berikut:

| File | Fungsi Implementasi |
|---|---|
| `lib/main.dart` | Menjalankan aplikasi, tema, halaman utama, dan navigasi. |
| `lib/crud_lokal.dart` | Mengelola data peminjaman, formulir, validasi, dan operasi CRUD lokal. |
| `lib/form_interaksi.dart` | Berisi prototype halaman ruangan, detail, dan formulir interaksi. |
| `lib/halaman_file_picker.dart` | Menangani tampilan serta interaksi pemilihan dokumen. |
| `lib/services/file_service.dart` | Menangani pemilihan dokumen dan pemeriksaan format serta ukuran. |
| `lib/services/integrasi_service.dart` | Mengambil dan mengintegrasikan data REST API. |
| `lib/models/data_user.dart` | Model data pengguna dari API. |
| `lib/models/data_pengajuan.dart` | Model data pengajuan dari API. |
| `lib/halaman_api.dart` | Implementasi halaman API terpisah. |
| `lib/service_api.dart` | Layanan API untuk implementasi peminjaman lainnya. |

Halaman utama yang digunakan menghubungkan menu Peminjaman dan Data API. Pengelolaan CRUD dilakukan pada halaman peminjaman, sedangkan Data API mengambil data demonstrasi dari JSONPlaceholder.

Pengujian otomatis disimpan dalam folder `test/`, meliputi validasi input, halaman File Picker, widget aplikasi, dan test regresi CRUD.

## 4. Hasil

### 4.1 Pemetaan Kebutuhan ke Implementasi

| ID kebutuhan | Kebutuhan | Fitur atau Halaman | Status | Bukti |
|---|---|---|---|---|
| F-01 | Mengelola data peminjaman ruang. | Peminjaman, formulir CRUD lokal. | Selesai untuk pengelolaan lokal. | MT-01, MT-02, MT-04, MT-06, MT-07 |
| F-02 | Memvalidasi data peminjaman. | Validasi nama ruangan, kategori, tanggal, waktu, dan tujuan. | Selesai untuk validasi dasar. | MT-03 dan 12 test validasi otomatis. |
| F-03 | Menampilkan data dari REST API. | Menu Data API dan IntegrasiService. | Selesai untuk demonstrasi API. | MT-05, MT-09 |
| F-04 | Memilih dokumen pendukung. | Halaman File Picker dan FileService. | Selesai untuk pemilihan dan validasi dokumen. | MT-08, TC-13 sampai TC-19 |
| F-05 | Menyediakan navigasi yang mudah dipahami. | Navigasi Peminjaman dan Data API. | Selesai. | MT-01, MT-05 |
| F-06 | Memastikan penanganan error dan regresi berfungsi. | Penanganan error API dan File Picker. | Selesai untuk skenario yang diuji. | MT-09, TC-16, TC-17, TC-19, TC-20 |
| F-07 | Menyimpan data peminjaman permanen. | Belum tersedia. | Belum terpenuhi. | Batasan project. |
| F-08 | Memeriksa jadwal dan benturan peminjaman. | Belum tersedia sebagai fitur terintegrasi. | Belum terpenuhi. | Batasan project. |
| F-09 | Menyediakan autentikasi dan hak akses. | Belum tersedia. | Belum terpenuhi. | Batasan project. |
| F-10 | Mengunggah dokumen ke server. | Belum tersedia. | Belum terpenuhi. | Batasan project. |

Status selesai menunjukkan implementasi fitur yang dapat diperiksa sesuai ruang lingkup project saat ini, bukan berarti seluruh kebutuhan sistem produksi telah terpenuhi.

### 4.2 Implementasi Fitur

#### A. Halaman Peminjaman

Halaman Peminjaman menampilkan data peminjaman ruang dan menyediakan tombol untuk menambahkan data. Setiap data memiliki informasi nama ruangan, kategori, tanggal, waktu, tujuan, dan status.

Pengguna dapat menambahkan data melalui formulir, mengubah data melalui menu Edit, serta menghapus data setelah melakukan konfirmasi.

#### B. Validasi Formulir

Validasi diterapkan pada informasi yang dimasukkan pengguna:

- Nama ruangan minimal 2 dan maksimal 50 karakter.
- Kategori minimal 3 dan maksimal 40 karakter.
- Tanggal menerima format DD-MM-YYYY atau format nama bulan.
- Waktu menggunakan format HH.mm - HH.mm dan waktu selesai harus setelah waktu mulai.
- Tujuan minimal 5 dan maksimal 200 karakter.

#### C. Integrasi REST API

Menu Data API mengambil data dari JSONPlaceholder melalui layanan HTTP. Data pengguna dan posting diproses melalui model data dan ditampilkan dalam bentuk daftar.

Halaman juga menyediakan indikator loading, tampilan data kosong, pesan error, tombol Coba Lagi, dan fungsi refresh.

#### D. File Picker

Fitur File Picker digunakan untuk memilih dokumen dengan format PDF, DOC, atau DOCX. Ukuran maksimal dokumen adalah 5 MB.

Informasi nama dan ukuran dokumen ditampilkan pada aplikasi. Penanganan error telah diperbaiki agar dokumen lama tidak tetap ditampilkan ketika pemilihan berikutnya gagal.

#### E. Pengujian Regresi CRUD

Pada finalisasi UAS, dibuat test tambahan untuk memeriksa kondisi ketika pengguna sudah memilih dokumen kemudian pemilihan dokumen berikutnya gagal. Test ini memastikan informasi dokumen lama dihapus dan pesan kesalahan ditampilkan.

### 4.3 Hasil Pengujian

Pengujian final dilakukan pada 1 Januari 2027 menggunakan project `UAS-16/final-app/` dan target penggunaan Google Chrome pada Windows.

#### A. Pengujian Manual

| ID test | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
|---|---|---|---|---|---|
| MT-01 | Membuka aplikasi dan halaman Peminjaman. | Halaman Peminjaman tampil dengan benar. | Halaman Peminjaman berhasil ditampilkan. | Lulus | `01-halaman-peminjaman.png` |
| MT-02 | Membuka formulir peminjaman. | Formulir tampil dengan seluruh kolom yang diperlukan. | Formulir berhasil dibuka. | Lulus | `02-form-peminjaman.png` |
| MT-03 | Memasukkan data yang tidak memenuhi validasi. | Pesan validasi ditampilkan. | Pesan validasi muncul sesuai isian yang tidak valid. | Lulus | `03-validasi-input.png` |
| MT-04 | Menambahkan data peminjaman. | Data baru tampil pada daftar. | Data baru berhasil ditampilkan. | Lulus | `04-data-peminjaman.png` |
| MT-05 | Membuka Data API dan memuat ulang data. | Data API ditampilkan dan dapat dimuat ulang. | Data API berhasil ditampilkan dan dimuat ulang. | Lulus | `05-integrasi-api.png` |
| MT-06 | Mengubah data peminjaman. | Perubahan tersimpan dan terlihat pada daftar. | Tujuan peminjaman berhasil diperbarui. | Lulus | `06-edit-peminjaman.png` |
| MT-07 | Menghapus data peminjaman. | Dialog konfirmasi muncul dan data terhapus setelah dikonfirmasi. | Data yang dipilih berhasil dihapus dari daftar. | Lulus | `07-hapus-peminjaman.png` |
| MT-08 | Memilih dokumen melalui File Picker. | Dokumen valid dipilih dan nama serta ukuran tampil. | Informasi dokumen berhasil ditampilkan. | Lulus | `08-file-picker.png` |
| MT-09 | Menguji kegagalan koneksi API dan mencoba kembali. | Pesan error muncul ketika koneksi gagal dan data dapat dimuat kembali setelah koneksi pulih. | Pesan error ditampilkan dan data berhasil dimuat kembali setelah internet tersambung. | Lulus | `09-error-api.png` |
| MT-10 | Menjalankan analisis kode. | Tidak ditemukan masalah analisis. | Muncul `No issues found!`. | Lulus | `10-flutter-analyze.png` |
| MT-11 | Menjalankan pengujian otomatis. | Seluruh test berhasil. | Sebanyak 21 test lulus. | Lulus | `11-flutter-test.png` |

Semua bukti tersebut tersimpan di folder `bukti-pengujian/`.

#### B. Pengujian Otomatis

Pengujian otomatis dilakukan menggunakan `flutter test` dan terdiri dari empat file:

| File Test | Cakupan | Jumlah Test |
|---|---|---:|
| `validasi_input_test.dart` | Pengujian input wajib, panjang nama ruangan, kategori, tanggal, waktu, dan tujuan. | 12 |
| `halaman_file_picker_test.dart` | Tampilan awal, dokumen valid, pembatalan, error, regresi dokumen lama, dan coba lagi. | 7 |
| `widget_test.dart` | Memastikan aplikasi SiRuang Kampus dapat ditampilkan. | 1 |
| `crud_lokal_test.dart` | Menguji penghapusan informasi lampiran lama ketika pemilihan dokumen pada formulir CRUD gagal. | 1 |
| **Total** | | **21** |

Hasil pengujian pada folder final-app:

`00:09 +21: All tests passed!`

#### C. Pemeriksaan Kualitas Kode

Pemeriksaan dilakukan menggunakan perintah `flutter analyze`.

Hasil:

`Analyzing final-app... No issues found!`

Resolusi dependency juga diperiksa melalui `flutter pub get` dan berhasil dengan pesan `Got dependencies!`.

## 5. Pembahasan

### 5.1 Perbandingan Hasil Aktual dengan Harapan

Sebagian besar fitur yang telah diimplementasikan berhasil menjalankan skenario pengujian sesuai hasil yang diharapkan.

Pada pengujian MT-01 dan MT-02, halaman peminjaman serta formulir dapat ditampilkan. Pada MT-03, validasi memberikan pesan ketika masukan tidak memenuhi ketentuan. Pada MT-04, data baru berhasil muncul dalam daftar.

Pada MT-06 dan MT-07, perubahan data serta penghapusan dengan konfirmasi berhasil dilakukan. Hasil tersebut menunjukkan bahwa fungsi CRUD lokal dapat digunakan pada skenario yang diuji, meskipun data masih belum disimpan secara permanen.

Pada MT-05 dan MT-09, Data API berhasil dimuat ulang dan aplikasi dapat menampilkan pesan kesalahan ketika koneksi internet gagal. Setelah koneksi tersambung kembali, data dapat dimuat kembali.

Pengujian File Picker juga menunjukkan bahwa proses pemilihan dokumen dapat digunakan. Perbaikan penanganan error pada formulir CRUD diuji melalui TC-20, sehingga dokumen lama tidak lagi ditampilkan setelah pemilihan berikutnya gagal.

Hasil `flutter analyze` yang tidak menemukan masalah serta 21 test yang seluruhnya lulus mendukung bahwa source project final dapat melewati pemeriksaan kode dan pengujian otomatis yang tersedia.

### 5.2 Kendala dan Batasan

Beberapa keterbatasan masih terdapat pada project:

1. Penyimpanan data: CRUD masih menggunakan data dalam memori sehingga belum menjamin penyimpanan permanen.
2. Backend: JSONPlaceholder hanya digunakan sebagai layanan demonstrasi dan belum menjadi backend khusus peminjaman ruang kelas.
3. Jadwal ruang: aplikasi belum memiliki pemeriksaan benturan jadwal dan ketersediaan ruang secara terintegrasi.
4. Autentikasi: belum tersedia login dan pembatasan akses berdasarkan peran mahasiswa serta petugas.
5. Dokumen: File Picker belum terhubung ke layanan unggah dan penyimpanan dokumen permanen.
6. Platform: pengujian penggunaan pada tahap UAS dilakukan melalui Google Chrome. Platform lain belum seluruhnya diuji ulang pada tahap finalisasi ini.

### 5.3 Perbaikan dan Tindak Lanjut

Perbaikan yang diterapkan pada tahap UAS adalah penanganan kegagalan pemilihan lampiran pada formulir CRUD. Sebelumnya, informasi dokumen lama masih dapat ditampilkan setelah pemilihan baru gagal. Setelah perbaikan, informasi lampiran lama dibersihkan dan pesan kesalahan ditampilkan.

Perbaikan tersebut dilengkapi dengan test regresi tambahan. Hasilnya, jumlah pengujian otomatis meningkat dari 20 menjadi 21 test dan seluruhnya berhasil.

Pengembangan berikutnya perlu memprioritaskan database permanen, pemeriksaan jadwal dan ketersediaan ruang, autentikasi pengguna, serta backend untuk pengelolaan data dan dokumen.

## 6. Kesimpulan

### 6.1 Ketercapaian CPMK-5

Project SiRuang Kampus telah menghasilkan aplikasi Flutter yang dapat dijalankan dan diperiksa melalui source code, dokumentasi, pemetaan kebutuhan, serta bukti pengujian. Aplikasi telah mengimplementasikan fitur pengelolaan peminjaman lokal, validasi input, integrasi REST API demonstrasi, navigasi, dan pemilihan dokumen pendukung.

Ketercapaian tersebut didukung oleh hasil pengujian manual pada 11 skenario, hasil `flutter analyze` tanpa masalah, serta 21 test otomatis yang berhasil. Hasil tersebut menjadi bukti pelaksanaan project dan pertanggungjawaban atas fitur yang diserahkan sesuai ruang lingkup implementasi saat ini.

### 6.2 Batasan Project

Project belum menggunakan database permanen dan backend khusus. Pemeriksaan benturan jadwal, autentikasi mahasiswa dan petugas, serta pengunggahan dokumen ke server juga belum tersedia. Dengan demikian, aplikasi masih merupakan implementasi project akademik dan belum dapat dianggap sebagai sistem produksi kampus yang lengkap.

### 6.3 Refleksi dan Kontribusi Individu

Kontribusi individu dalam project ini mencakup pengembangan antarmuka, navigasi, CRUD peminjaman, validasi formulir, integrasi REST API, File Picker, perbaikan bug, penyusunan test otomatis, dokumentasi, dan finalisasi project.

Dari proses pengujian, diketahui bahwa test otomatis membantu menemukan serta memeriksa kembali perilaku aplikasi, termasuk penanganan kegagalan pemilihan dokumen. Pengembangan berikutnya yang perlu diprioritaskan adalah penyimpanan permanen dan pemeriksaan jadwal ruang agar aplikasi dapat mendukung proses peminjaman secara lebih lengkap.

### 6.4 Deklarasi Penggunaan AI

ChatGPT digunakan sebagai alat bantu untuk memahami instruksi, mendiskusikan perbaikan teknis, membantu penyusunan dokumentasi, dan merancang skenario pengujian. Seluruh perubahan dan hasil pengujian diperiksa kembali berdasarkan project yang dijalankan oleh mahasiswa.

---

**Akhir Laporan Project Akhir UAS 16 — SiRuang Kampus — Dede Dian Permana — 230660221010**
