# LAPORAN PROJECT AKHIR INDIVIDU
## UAS-16 Pemrograman Aplikasi Bergerak

## Identitas Mahasiswa

- **Nama:** Ade Yusup Maulana
- **NIM:** 230660221009
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## 1. Judul Project

**Pengembangan Aplikasi Integrasi Data Pengajuan Berbasis Flutter dengan REST API**

Project ini merupakan pengembangan aplikasi menggunakan framework Flutter yang bertujuan untuk mengintegrasikan data pengguna dan data pengajuan dari REST API. Aplikasi mengambil data dari dua endpoint yang berbeda, kemudian menggabungkannya berdasarkan identitas pengguna agar informasi dapat ditampilkan secara terstruktur melalui antarmuka aplikasi.

Aplikasi menyediakan fitur pemuatan data, penanganan kesalahan, penampilan data kosong, penyajian data dalam bentuk daftar, serta pemuatan ulang data.

## 2. Pendahuluan

### 2.1 Latar Belakang

Perkembangan teknologi informasi mendorong pemanfaatan aplikasi berbasis perangkat bergerak untuk membantu proses pengelolaan dan penyajian informasi. Salah satu penerapannya adalah penggunaan REST API sebagai sarana pertukaran data antara aplikasi dan layanan penyedia data.

Dalam pengembangan aplikasi menggunakan Flutter, integrasi REST API diperlukan agar aplikasi dapat mengambil dan menampilkan data secara dinamis. Proses tersebut membutuhkan pengelolaan data, penanganan kondisi pemuatan, serta penanganan kesalahan ketika permintaan data tidak berhasil dilakukan.

Project ini merupakan hasil pengembangan individu pada mata kuliah Pemrograman Aplikasi Bergerak. Aplikasi yang dikembangkan memiliki halaman utama Integrasi Data Pengajuan yang menerapkan proses pengambilan data dari dua endpoint REST API. Data pengguna dan data pengajuan yang diperoleh kemudian digabungkan berdasarkan identitas pengguna sehingga informasi dapat ditampilkan dalam bentuk daftar.

### 2.2 Pengguna

Pengguna aplikasi merupakan pihak yang mengakses aplikasi untuk melihat informasi data pengajuan yang berhasil diperoleh dari layanan REST API.

### 2.3 Tujuan

Tujuan pengembangan project ini adalah:

1. Mengembangkan aplikasi menggunakan framework Flutter dan bahasa pemrograman Dart.
2. Menerapkan integrasi REST API untuk memperoleh data dari layanan eksternal.
3. Menggabungkan data pengguna dan data pengajuan berdasarkan userId.
4. Menampilkan data hasil integrasi melalui antarmuka aplikasi.
5. Menerapkan penanganan kondisi loading, error, data kosong, dan data tersedia.
6. Menyediakan fitur pemuatan ulang data.
7. Melakukan pemeriksaan kode dan pengujian otomatis terhadap project.

## 3. Metodologi

### 3.1 Analisis Kebutuhan

Analisis kebutuhan dilakukan berdasarkan fungsi aplikasi dan implementasi yang terdapat pada source code.

Kebutuhan aplikasi meliputi:

1. Aplikasi dapat mengambil data melalui layanan REST API.
2. Aplikasi dapat mengambil data pengguna dan data pengajuan dari endpoint yang berbeda.
3. Aplikasi dapat menggabungkan data berdasarkan userId.
4. Aplikasi menampilkan indikator ketika proses pemuatan data berlangsung.
5. Aplikasi menampilkan informasi ketika terjadi kegagalan pengambilan data.
6. Aplikasi menyediakan informasi ketika data tidak tersedia.
7. Aplikasi menampilkan data yang berhasil diperoleh dalam bentuk daftar.
8. Aplikasi menyediakan fitur untuk memuat ulang data.

### 3.2 Perancangan dan Keputusan Teknis

Pengembangan aplikasi menggunakan beberapa teknologi dan komponen sebagai berikut:

- **Flutter:** framework untuk mengembangkan aplikasi.
- **Dart:** bahasa pemrograman yang digunakan dalam pengembangan.
- **HTTP:** package untuk mendukung komunikasi dengan REST API.
- **JSONPlaceholder:** layanan REST API publik yang digunakan sebagai sumber data simulasi.
- **Visual Studio Code:** perangkat lunak yang digunakan sebagai lingkungan pengembangan.
- **Google Chrome:** browser yang digunakan untuk menjalankan dan menguji aplikasi berbasis web.

Aplikasi menggunakan dua endpoint dari JSONPlaceholder, yaitu:

1. Endpoint pengguna:

   `https://jsonplaceholder.typicode.com/users`

   Endpoint ini digunakan untuk memperoleh data pengguna, terutama identitas dan nama pengguna.

2. Endpoint pengajuan:

   `https://jsonplaceholder.typicode.com/posts`

   Endpoint ini digunakan untuk memperoleh data yang ditampilkan sebagai data pengajuan, meliputi identitas data, identitas pengguna, judul, dan deskripsi.

Proses pengambilan data menggunakan metode HTTP GET. Setiap permintaan memiliki batas waktu maksimal 15 detik menggunakan fungsi timeout.

Pengambilan data dari kedua endpoint dilakukan secara bersamaan menggunakan `Future.wait()`. Setelah data diperoleh, aplikasi melakukan pencocokan berdasarkan atribut userId. Hasil pencocokan tersebut digunakan untuk menggabungkan informasi pengguna dan data pengajuan.

Aplikasi juga menerapkan pemisahan kode berdasarkan tanggung jawabnya. File utama digunakan untuk menjalankan aplikasi, file halaman digunakan untuk mengatur antarmuka dan kondisi tampilan, file service digunakan untuk menangani proses integrasi data, sedangkan model digunakan untuk merepresentasikan struktur data.

### 3.3 Implementasi

Implementasi aplikasi disusun ke dalam beberapa bagian, yaitu:

1. `lib/main.dart`, digunakan sebagai titik awal aplikasi dan mengatur konfigurasi MaterialApp.
2. `lib/screens/halaman_integrasi.dart`, digunakan untuk mengatur halaman utama, proses pemuatan data, penanganan kesalahan, serta penyajian data.
3. `lib/services/integrasi_service.dart`, digunakan untuk menangani proses pengambilan dan integrasi data melalui REST API.
4. `lib/models/data_pengguna.dart`, digunakan untuk merepresentasikan data pengguna yang diperoleh dari endpoint `/users`.
5. `lib/models/data_pengajuan.dart`, digunakan untuk merepresentasikan data pengajuan yang diperoleh dari endpoint `/posts`.
6. `test/`, digunakan untuk menyimpan kode pengujian otomatis.

**Implementasi IntegrasiService**

Class IntegrasiService memiliki tiga fungsi utama:

1. `ambilPengguna()`, digunakan untuk mengambil data pengguna dari endpoint `/users`.
2. `ambilPengajuan()`, digunakan untuk mengambil data pengajuan dari endpoint `/posts`.
3. `ambilDataTerintegrasi()`, digunakan untuk menggabungkan data pengguna dan data pengajuan berdasarkan userId.

Pengambilan kedua data dilakukan menggunakan `Future.wait()` agar kedua permintaan dapat diproses secara bersamaan. Selanjutnya, aplikasi mencocokkan userId pada data pengajuan dengan id pada data pengguna.

Hasil penggabungan disusun dalam bentuk daftar yang berisi id, userId, nama, judul, dan deskripsi.

**Implementasi Model Data**

Model DataPengguna memiliki atribut id dan nama. Model ini menggunakan factory constructor `fromJson()` untuk mengubah data JSON menjadi objek Dart.

Model DataPengajuan memiliki atribut id, userId, judul, dan deskripsi. Model ini juga menggunakan factory constructor `fromJson()` untuk mengubah respons JSON menjadi objek Dart.

Kedua model tersebut digunakan untuk membantu proses pengolahan data sebelum ditampilkan pada halaman utama aplikasi.

## 4. Hasil Project

### 4.1 Implementasi Kebutuhan

Berdasarkan implementasi pada source code, kebutuhan aplikasi dipetakan sebagai berikut.

| No. | Kebutuhan | Implementasi | Status |
|---|---|---|---|
| 1 | Mengambil data pengguna | Endpoint `/users` melalui IntegrasiService | Terimplementasi |
| 2 | Mengambil data pengajuan | Endpoint `/posts` melalui IntegrasiService | Terimplementasi |
| 3 | Menggabungkan data pengguna dan pengajuan | Future.wait() dan pencocokan userId | Terimplementasi |
| 4 | Menampilkan proses pemuatan data | CircularProgressIndicator dan teks pemuatan | Terimplementasi |
| 5 | Menangani kegagalan pengambilan data | Pesan Gagal Memuat Data dan tombol Coba Lagi | Terimplementasi |
| 6 | Menangani kondisi data kosong | Pesan Belum Ada Data Pengajuan | Terimplementasi |
| 7 | Menampilkan data yang berhasil diperoleh | ListView.builder dan Card | Terimplementasi |
| 8 | Memuat ulang data | Tombol refresh dan RefreshIndicator | Terimplementasi |

### 4.2 Implementasi Halaman Utama

Halaman utama aplikasi diimplementasikan melalui file `lib/screens/halaman_integrasi.dart`. Halaman tersebut menggunakan StatefulWidget untuk mengelola perubahan kondisi aplikasi selama proses pengambilan data berlangsung.

Proses pengambilan data dijalankan melalui fungsi `muatData()` dengan memanggil fungsi `ambilDataTerintegrasi()` pada IntegrasiService. Hasil pengambilan data disimpan dalam variabel `daftarData`, sedangkan kondisi kesalahan disimpan dalam variabel `pesanError`.

Aplikasi memiliki empat kondisi tampilan utama, yaitu:

**1. Loading**

Kondisi ini ditampilkan ketika aplikasi sedang mengambil data dari layanan API. Tampilan menggunakan CircularProgressIndicator dan keterangan "Sedang mengambil data...".

**2. Error**

Kondisi ini ditampilkan ketika proses pengambilan data mengalami kegagalan. Aplikasi menampilkan ikon kesalahan, keterangan "Gagal Memuat Data", informasi kesalahan, dan tombol "Coba Lagi".

**3. Data Kosong**

Kondisi ini ditampilkan ketika proses pengambilan data berhasil tetapi tidak menghasilkan data. Aplikasi menampilkan keterangan "Belum Ada Data Pengajuan" dan tombol "Muat Ulang".

**4. Data Tersedia**

Kondisi ini menampilkan data hasil integrasi dalam bentuk daftar menggunakan ListView.builder dan Card. Informasi yang ditampilkan meliputi ID pengajuan, judul, nama pengguna, ID pengguna, dan deskripsi.

Selain itu, aplikasi menyediakan tombol refresh pada AppBar dan fitur RefreshIndicator untuk memuat ulang data.

### 4.3 Hasil Pengujian Fungsional

Pengujian fungsional dilakukan dengan menjalankan aplikasi melalui browser Google Chrome pada platform web.

Hasil pengujian yang telah dilakukan adalah sebagai berikut.

| No. | Skenario Pengujian | Hasil Pengamatan | Status |
|---|---|---|---|
| 1 | Memuat data ketika terjadi timeout | Aplikasi menampilkan pesan Gagal Memuat Data dan informasi TimeoutException setelah batas waktu 15 detik. | Berhasil |
| 2 | Menampilkan indikator loading | Indikator loading tampil ketika aplikasi sedang mengambil data dari REST API. | Berhasil |
| 3 | Memuat data dengan berhasil | Aplikasi menampilkan data pengguna dan data pengajuan yang telah digabungkan berdasarkan userId. | Berhasil |
| 4 | Menggunakan tombol refresh | Aplikasi berhasil melakukan pemuatan ulang dan menampilkan kembali data dari REST API. | Berhasil |

### 4.4 Hasil Pemeriksaan Kode

Pemeriksaan kode dilakukan menggunakan perintah berikut:

```bash
flutter analyze
```

Hasil pemeriksaan:

```text
Analyzing final-app...
No issues found! (ran in 10.2s)
```

Hasil tersebut menunjukkan bahwa Flutter Analyze tidak menemukan masalah pada kode project saat pemeriksaan dilakukan.

### 4.5 Hasil Pengujian Otomatis

Pengujian otomatis dilakukan menggunakan perintah:

```bash
flutter test
```

Hasil pengujian:

```text
00:18 +4: All tests passed!
```

Berdasarkan hasil tersebut, empat pengujian otomatis berhasil dijalankan tanpa kegagalan.

### 4.6 Hasil Persiapan Dependensi

Persiapan dependensi dilakukan menggunakan perintah:

```bash
flutter pub get
```

Hasil proses:

```text
Got dependencies!
```

Hasil tersebut menunjukkan bahwa dependensi project berhasil disiapkan.

### 4.7 Dokumentasi Pengujian Aplikasi

Dokumentasi pengujian disimpan pada folder `bukti-pengujian/`. Dokumentasi tersebut mencakup kondisi aplikasi ketika mengalami kegagalan pengambilan data, ketika proses pemuatan data berlangsung, dan ketika data berhasil ditampilkan.

Bukti pengujian yang digunakan meliputi:

- `screenshot-error.png`: dokumentasi kondisi aplikasi ketika terjadi kegagalan pengambilan data.
- `screenshot-loading.png`: dokumentasi kondisi aplikasi ketika sedang memuat data.
- `screenshot-sukses.png`: dokumentasi kondisi aplikasi ketika berhasil menampilkan data.

Bukti screenshot keberhasilan juga digunakan untuk menunjukkan tampilan data setelah fitur refresh dijalankan.

## 5. Pembahasan

Berdasarkan hasil implementasi dan pemeriksaan, aplikasi telah menerapkan proses integrasi data melalui REST API JSONPlaceholder. Pengelolaan kondisi aplikasi dilakukan menggunakan variabel status untuk membedakan proses pemuatan data, kegagalan pengambilan data, kondisi data kosong, dan kondisi ketika data tersedia.

Proses pengambilan data dilakukan melalui dua endpoint, yaitu `/users` dan `/posts`. Kedua permintaan tersebut dijalankan secara bersamaan menggunakan Future.wait(). Data yang diperoleh kemudian digabungkan berdasarkan userId sehingga setiap data pengajuan dapat ditampilkan bersama informasi pengguna yang sesuai.

Ketika proses pengambilan data berlangsung, aplikasi menampilkan indikator loading agar pengguna mengetahui bahwa sistem sedang bekerja. Apabila proses tersebut mengalami kegagalan, aplikasi menampilkan informasi kesalahan dan menyediakan tombol untuk mencoba kembali.

Ketika data berhasil diperoleh, aplikasi menampilkan informasi dalam bentuk daftar. Penyajian data menggunakan Card bertujuan agar setiap informasi dapat dibaca dengan lebih terstruktur. Fitur refresh juga disediakan agar pengguna dapat melakukan pemuatan ulang data tanpa harus membuka kembali aplikasi.

Berdasarkan pengujian fungsional, aplikasi berhasil menampilkan indikator loading, menangani kondisi timeout, menampilkan data hasil integrasi, serta memuat ulang data melalui tombol refresh.

Berdasarkan pemeriksaan menggunakan Flutter Analyze, tidak ditemukan masalah pada kode project. Pengujian otomatis menggunakan Flutter Test juga berhasil melewati empat pengujian.

Meskipun demikian, hasil pengujian otomatis tersebut tidak secara langsung membuktikan bahwa seluruh kondisi penggunaan aplikasi telah diuji. Oleh karena itu, pengujian fungsional dilakukan secara terpisah melalui browser Google Chrome.

Sumber data yang digunakan dalam project ini adalah JSONPlaceholder, yaitu layanan REST API publik untuk simulasi pengembangan aplikasi. Dengan demikian, data yang ditampilkan merupakan data simulasi dan bukan data pengajuan nyata dari suatu instansi.

## 6. Kesimpulan

Project akhir individu ini menghasilkan aplikasi Integrasi Data Pengajuan berbasis Flutter yang menerapkan integrasi REST API dan penyajian data melalui antarmuka aplikasi.

Aplikasi telah memiliki fitur pengambilan data dari dua endpoint, penggabungan data pengguna dan pengajuan berdasarkan userId, pemuatan data, penanganan kegagalan, penanganan data kosong, penyajian data dalam bentuk daftar, serta pemuatan ulang data.

Berdasarkan hasil pemeriksaan, Flutter Analyze tidak menemukan masalah pada kode dan empat pengujian otomatis berhasil dijalankan. Pengujian fungsional juga menunjukkan bahwa aplikasi dapat menampilkan data hasil integrasi dan menjalankan fitur refresh dengan baik.

Dengan demikian, project telah melalui tahap implementasi, pemeriksaan kode, pengujian otomatis, pengujian fungsional, dan penyusunan dokumentasi sebagai bagian dari penyelesaian project akhir individu mata kuliah Pemrograman Aplikasi Bergerak.

### 6.1 Keterbatasan

Keterbatasan project ini adalah ketersediaan data yang ditampilkan bergantung pada layanan REST API dan koneksi internet. Apabila layanan tidak memberikan respons sesuai waktu yang ditentukan, aplikasi dapat menampilkan pesan kegagalan pengambilan data.

Selain itu, data yang digunakan berasal dari JSONPlaceholder sehingga masih berupa data simulasi. Aplikasi belum menggunakan sumber data pengajuan nyata dari suatu instansi.

### 6.2 Refleksi

Melalui pengerjaan project ini, mahasiswa memperoleh pengalaman dalam mengembangkan aplikasi menggunakan Flutter, mengelola data, menerapkan integrasi REST API, serta mengatur kondisi tampilan berdasarkan hasil proses pengambilan data.

Proses finalisasi juga memberikan pemahaman mengenai pentingnya pemeriksaan kode, pengujian otomatis, pengujian fungsional, dokumentasi, dan pencatatan hasil pengujian sebagai bagian dari pengembangan aplikasi.

### 6.3 Kontribusi Individu

Seluruh kegiatan pengembangan, implementasi kode, pemeriksaan, pengujian, dan penyusunan dokumentasi project dilakukan secara individu oleh mahasiswa.

### 6.4 Pernyataan Penggunaan AI

AI digunakan sebagai alat bantu dalam memahami materi, memberikan saran perbaikan, dan membantu penyusunan dokumentasi. Seluruh implementasi dan hasil pengujian diperiksa kembali oleh mahasiswa. Tanggung jawab terhadap kebenaran kode, dokumentasi, dan hasil project tetap berada pada mahasiswa.