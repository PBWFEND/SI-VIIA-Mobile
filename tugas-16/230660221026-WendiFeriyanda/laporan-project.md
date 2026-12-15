# Laporan Project Akhir — SI RAKUS (Sistem Rak Kampus)

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**CPMK:** CPMK-5  
**Nama:** Wendi Feriyanda  
**NIM:** 230660221026  
**Kelas:** SI-VIIA  
**Versi aplikasi:** 1.0.0  
**Tanggal pembaruan laporan:** 15 Desember 2026

## 1. Judul

**SI RAKUS (Sistem Rak Kampus): Integrasi Katalog REST API, Integrasi Data Simulasi, dan Pemindaian Barcode/QR pada Aplikasi Mobile Flutter.**

## 2. Pendahuluan

### 2.1 Latar belakang

Dalam praktikum Pemrograman Aplikasi Bergerak, beberapa fungsi aplikasi dikembangkan secara bertahap pada tugas yang berbeda. Jika setiap fungsi hanya berjalan sendiri, hasilnya belum memberikan pengalaman penggunaan dalam satu aplikasi. Karena itu, project SI RAKUS disatukan ke dalam satu aplikasi mobile dengan halaman beranda sebagai titik awal untuk membuka katalog, modul integrasi data, dan pemindai barcode.

SI RAKUS menggunakan konteks sistem rak kampus/perpustakaan sebagai tema aplikasi. Namun, implementasi akhir yang dikumpulkan merupakan prototipe pembelajaran. Data katalog diperoleh dari REST API simulasi, sedangkan modul integrasi menggunakan data JSONPlaceholder. Aplikasi belum terhubung ke Libsys atau database perpustakaan kampus, sehingga data yang ditampilkan tidak boleh dianggap sebagai data koleksi maupun transaksi perpustakaan yang sebenarnya.

### 2.2 Tujuan

1. Mengintegrasikan modul yang dikembangkan pada Tugas 9, Tugas 10, dan Tugas 11 ke satu aplikasi Flutter.
2. Menyediakan katalog latihan yang dapat mengambil data, melakukan pencarian, dan mengirim data contoh melalui REST API.
3. Menggabungkan data pengguna dan post simulasi dari dua endpoint berdasarkan `userId`.
4. Menggunakan kamera perangkat untuk membaca barcode/QR dan meneruskan kodenya ke pencarian katalog.
5. Memperbaiki konsistensi antarmuka dan menerapkan tata letak responsif.
6. Melakukan pemeriksaan kode, pengujian otomatis, build Android, dan pengujian pada perangkat fisik serta mencatat hasilnya.

### 2.3 Ruang lingkup

Project difokuskan pada integrasi fitur pembelajaran dan pemeriksaan hasil aplikasi. Tidak termasuk integrasi ke Libsys, autentikasi pengguna perpustakaan, proses peminjaman/pengembalian yang sebenarnya, pengelolaan database perpustakaan, maupun publikasi aplikasi ke Play Store.

## 3. Metode Pengembangan

Pengembangan dilakukan secara bertahap mengikuti modul tugas praktikum. Modul katalog REST API dikerjakan pada Tugas 9, integrasi data pada Tugas 10, dan pemindaian barcode pada Tugas 11. Ketiga modul kemudian disatukan ke dalam satu navigasi aplikasi. Pada tahap integrasi, dilakukan perbaikan konsistensi tema, susunan komponen, tata letak responsif, dan penanganan kondisi antarmuka. Tahap akhir meliputi pemeriksaan `flutter analyze`, pengujian otomatis `flutter test`, pembuatan APK Debug/Release, dan pengujian aplikasi pada HP Android.

Tahap kegiatan:

1. **Identifikasi kebutuhan:** mencatat fungsi inti yang harus tersedia dari tiga modul praktikum.
2. **Perancangan alur:** menentukan beranda dan hubungan navigasi antarmodul.
3. **Implementasi modul:** menghubungkan service katalog ke REST API, menggabungkan endpoint JSONPlaceholder, dan menambahkan pemindai barcode/QR.
4. **Integrasi dan penyempurnaan UI/UX:** menyatukan navigasi, menerapkan tema Material 3, dan menyesuaikan layout berdasarkan lebar ruang.
5. **Pengujian:** menjalankan test otomatis, memeriksa fungsi pada HP fisik, memeriksa lebar layar, serta membuat dan memasang APK Release.
6. **Dokumentasi:** menyusun README, laporan project, skenario pengujian, dan bukti hasil pemeriksaan.

## 4. Kebutuhan Project

Kebutuhan disusun berdasarkan ruang lingkup tugas praktikum dan fungsi yang benar-benar tersedia pada aplikasi.

| ID | Kebutuhan | Prioritas | Implementasi |
|---|---|---|---|
| K-01 | Pengguna dapat membuka modul utama dari satu halaman awal. | Must | Beranda SI RAKUS dengan tiga pilihan modul. |
| K-02 | Pengguna dapat mengambil dan melihat katalog latihan. | Must | HTTP GET melalui `BukuApiService`. |
| K-03 | Pengguna dapat mencari buku dari judul, penulis, atau kode barcode. | Must | Kolom pencarian pada halaman katalog. |
| K-04 | Pengguna dapat mengirim data buku contoh melalui HTTP POST. | Should | Form simulasi kirim data buku. |
| K-05 | Pengguna dapat melihat integrasi data users dan posts. | Must | Pengambilan dua endpoint dan pencocokan `userId`. |
| K-06 | Pengguna dapat memindai barcode/QR. | Must | Kamera melalui `mobile_scanner`. |
| K-07 | Kode hasil scan dapat diteruskan ke katalog. | Must | Parameter `kodeAwal` pada halaman katalog. |
| K-08 | Antarmuka memberikan informasi pada kondisi katalog kosong atau hasil pencarian tidak ditemukan. | Should | Empty state pada halaman katalog. |
| K-09 | Antarmuka menampilkan kondisi memuat dan gagal mengambil data. | Should | Loading state, pesan error, dan tombol coba lagi. |
| K-10 | Beranda dan katalog menyesuaikan lebar tampilan. | Should | `LayoutBuilder`, satu kolom pada ruang sempit dan dua kolom pada ruang lebar. |

## 5. Perancangan Sistem dan Keputusan Teknis

### 5.1 Alur aplikasi

```mermaid
flowchart TD
    A[Beranda SI RAKUS] --> B[Katalog REST API]
    A --> C[Integrasi Data JSONPlaceholder]
    A --> D[Pemindai Barcode/QR]
    B --> E[BukuApiService]
    E --> F[api.restful-api.dev/objects]
    C --> G[GET users dan posts]
    G --> H[Gabungkan berdasarkan userId]
    D --> I[mobile_scanner]
    I --> J[Kode barcode/QR]
    J --> K[Katalog dengan kata kunci awal]
```

### 5.2 Arsitektur sederhana

- **Presentation/UI:** halaman beranda, katalog REST API, halaman integrasi data, dan halaman pemindai barcode.
- **Service/API:** `BukuApiService` menangani permintaan katalog. Modul integrasi mengambil data dari endpoint JSONPlaceholder.
- **Model data:** model buku digunakan untuk memetakan informasi yang diterima/dikirim pada modul katalog. Data `users` dan `posts` mempunyai struktur masing-masing dan dihubungkan dengan `userId`.
- **Navigasi:** beranda membuka setiap modul. Hasil pemindaian dapat dikembalikan ke katalog sebagai nilai pencarian awal.

### 5.3 Keputusan teknis

**REST API simulasi.** Endpoint `https://api.restful-api.dev/objects` dipakai untuk latihan GET dan POST. Pilihan ini memungkinkan pengujian komunikasi HTTP tanpa membangun backend sendiri. Dampaknya, data katalog tidak mewakili data Libsys dan tidak menjadi sumber data resmi perpustakaan.

**JSONPlaceholder.** Endpoint `/users` dan `/posts` dipakai untuk menunjukkan penggabungan data yang memiliki relasi `userId`. Data `posts` hanya aktivitas simulasi dan bukan riwayat peminjaman buku.

**Pemindai menggunakan `mobile_scanner`.** Package ini dipakai untuk membaca barcode/QR melalui kamera. Nilai hasil scan diteruskan ke halaman katalog sebagai kata kunci awal. Penggunaan fitur memerlukan izin kamera dan kode yang dipindai harus sesuai dengan data yang tersedia pada API latihan.

**Tata letak responsif.** `LayoutBuilder` digunakan untuk menyesuaikan susunan berdasarkan lebar ruang. Pada tampilan yang diperiksa, lebar 400 px menampilkan susunan satu kolom, sedangkan lebar 900 px menampilkan dua kolom. Konten dibatasi agar tidak melebar secara berlebihan pada layar lebih besar.

**HP fisik sebagai perangkat pengujian.** Emulator Android pada laptop mengalami keterbatasan performa. Pengujian fungsional dan pemasangan APK Release karena itu dilakukan menggunakan HP Android fisik.

## 6. Implementasi

### 6.1 Beranda dan navigasi

Beranda menjadi satu titik masuk untuk tiga modul. Dari beranda, pengguna dapat membuka katalog buku, integrasi data, atau pemindai barcode. Penyatuan ini membuat fitur yang sebelumnya dikembangkan secara bertahap tersedia di satu aplikasi.

### 6.2 Katalog REST API

Modul katalog melakukan GET untuk mengambil daftar objek dari API latihan. Data ditampilkan dalam kartu buku yang memuat informasi seperti judul, penulis, penerbit, tahun terbit, kategori, stok, status, dan ID dari server sesuai data yang tersedia. Pencarian dapat dilakukan berdasarkan judul, penulis, atau kode barcode.

Form POST memungkinkan pengguna mengisi data buku contoh. Field wajib divalidasi sebelum data dikirim. Setelah pengiriman berhasil, aplikasi menampilkan pemberitahuan dan ID server pada hasil respons.

### 6.3 Integrasi Data JSONPlaceholder

Modul mengambil data pengguna dari endpoint `/users` dan data post dari endpoint `/posts`. Relasi dibentuk melalui kesesuaian nilai `userId` pada post dengan `id` pada user. Hasilnya ditampilkan sebagai aktivitas simulasi. Label pada halaman menjelaskan bahwa data tersebut bukan transaksi Libsys.

### 6.4 Pemindai Barcode/QR

Modul pemindai mengakses kamera perangkat melalui `mobile_scanner`. Setelah kode terbaca, aplikasi menampilkan hasil pemindaian. Kode uji yang digunakan pada bukti pengujian adalah `DEMO-RAKUS-BOOK-001`. Hasil scan dapat diteruskan ke halaman katalog untuk menjadi kata kunci pencarian.

### 6.5 Penyempurnaan UI/UX

Penyempurnaan yang diterapkan mencakup penyelarasan tema Material 3, penggunaan pola kartu dan tombol yang konsisten, pengaturan jarak dan hierarki teks, layout satu/dua kolom berdasarkan lebar, serta kondisi loading, error, dan empty state pada modul katalog. Form dibuat dapat digulir agar field tetap dapat dijangkau pada layar yang lebih kecil.

## 7. Pemetaan Kebutuhan ke Fitur

| ID | Kebutuhan | Fitur/halaman pemenuh | Status |
|---|---|---|---|
| K-01 | Membuka modul utama dari satu halaman | Beranda SI RAKUS | Selesai |
| K-02 | Mengambil dan melihat katalog | Halaman katalog dan `BukuApiService` (GET) | Selesai pada API simulasi |
| K-03 | Mencari berdasarkan judul/penulis/barcode | Kolom pencarian katalog | Selesai |
| K-04 | Mengirim data buku contoh | Form dan service POST | Selesai pada API simulasi |
| K-05 | Mengintegrasikan users dan posts | Halaman Integrasi Data | Selesai pada JSONPlaceholder |
| K-06 | Memindai barcode/QR | Halaman Pemindai | Selesai pada HP fisik |
| K-07 | Meneruskan kode scan ke katalog | Navigasi dengan `kodeAwal` | Diimplementasikan |
| K-08 | Menampilkan keadaan katalog kosong | Empty state katalog | Selesai |
| K-09 | Menampilkan loading dan error | Loading/error/retry katalog | Diimplementasikan; kondisi putus jaringan belum diuji |
| K-10 | Layout responsif | Beranda dan katalog | Selesai; 400 px dan 900 px diperiksa |

## 8. Pengujian dan Hasil

Pengujian terdiri dari pemeriksaan otomatis dan pemeriksaan manual. Pengujian otomatis dijalankan melalui `flutter test`. Pemeriksaan static analysis dijalankan melalui `flutter analyze`. Pengujian manual dilakukan pada HP Android fisik, termasuk alur katalog, pengiriman data, validasi form, integrasi data, pemindaian barcode, dan pemasangan APK Release. Tampilan responsif diperiksa pada lebar 400 px dan 900 px.

### 8.1 Ringkasan hasil pengujian manual

| ID | Skenario | Hasil yang diharapkan | Hasil aktual/bukti | Status |
|---|---|---|---|---|
| TC-01 | Membuka aplikasi | Beranda SI RAKUS tampil dan menu modul tersedia. | Beranda dan tiga menu modul terlihat pada screenshot. | Lulus |
| TC-02 | Membuka katalog | Halaman katalog dapat dibuka dan menampilkan data atau empty state. | Halaman katalog terbuka; bukti menampilkan data buku latihan. | Lulus |
| TC-03 | Mencari data katalog | Hasil ditampilkan sesuai kata kunci pencarian. | Bukti layar menunjukkan pencarian buku pada katalog. | Lulus |
| TC-04 | Mengirim data buku melalui POST | Data dikirim dan hasil respons diberitahukan kepada pengguna. | Kartu data tampil dan SnackBar menampilkan “Data berhasil dikirim” beserta ID server. | Lulus |
| TC-05 | Mengirim form dengan field wajib kosong | Form menampilkan pesan validasi dan tidak melanjutkan pengiriman. | Pesan “wajib diisi” terlihat pada field judul, penulis, penerbit, dan ringkasan. | Lulus |
| TC-06 | Membuka modul integrasi | Data users dan posts ditampilkan setelah digabung berdasarkan `userId`. | Halaman menunjukkan 100 aktivitas simulasi yang berhasil digabungkan. | Lulus |
| TC-07 | Memindai QR contoh | Kode terbaca dan hasilnya ditampilkan. | Layar menunjukkan “Barcode berhasil dipindai” dan kode `DEMO-RAKUS-BOOK-001`. | Lulus |
| TC-08 | Menampilkan katalog kosong | Pesan keadaan kosong dan petunjuk tindakan tampil. | Screenshot menunjukkan pesan belum ada data buku simulasi. | Lulus |
| TC-09 | Menguji layout lebar 400 px | Susunan tetap terbaca tanpa overflow. | Tampilan menggunakan satu kolom; lebar 400 px terlihat pada device preview. | Lulus |
| TC-10 | Menguji layout lebar 900 px | Susunan menyesuaikan dan menampilkan dua kolom. | Tampilan menggunakan dua kolom; lebar 900 px terlihat pada device preview. | Lulus |
| TC-11 | Memasang APK Release | APK dapat dipasang dan aplikasi dapat dibuka pada HP Android. | Aplikasi versi 1.0.0 tampil pada perangkat dan tersedia tombol “Buka”; pengguna mengonfirmasi pemasangan berhasil. | Lulus |

### 8.2 Ringkasan pemeriksaan teknis

| Pemeriksaan | Hasil | Keterangan |
|---|---|---|
| `flutter pub get` | Berhasil | Terminal menampilkan `Got dependencies!`. |
| `flutter analyze` | Tidak ada error | Terdapat dua pesan `info` tentang konvensi nama file `halaman-api.dart` dan `service-api.dart`. |
| `flutter test` | 19 test lulus | Output terminal menampilkan `+19: All tests passed!`. |
| `flutter build apk --debug` | Berhasil | APK Debug terbentuk; ukuran yang tercatat sekitar 169.632.422 byte. |
| `flutter build apk --release` | Berhasil | APK Release terbentuk; output Flutter mencatat 64,3 MB. |
| Instalasi APK Release | Berhasil | Dipasang dan dibuka pada HP Android fisik. |

Dua pesan `info` pada `flutter analyze` merupakan saran agar nama file mengikuti konvensi `lower_case_with_underscores`; keduanya bukan error yang menghentikan proses analisis. Pengujian otomatis terakhir yang tercatat menjalankan 19 test dan semuanya lulus.

### 8.3 Skenario yang belum diuji

Kondisi jaringan benar-benar terputus ketika melakukan GET/POST dan pemulihan setelah layanan kembali tersedia belum memiliki bukti pengujian. Karena itu, skenario tersebut tidak dinyatakan lulus. Pengujian beban, keamanan aplikasi, dan integrasi dengan Libsys juga berada di luar cakupan project ini.

## 9. Pembahasan

Hasil pengembangan menunjukkan bahwa tiga modul tugas yang berbeda dapat disatukan dalam satu aplikasi Flutter. Beranda menjadi pusat navigasi, katalog menyediakan alur GET dan POST, modul integrasi menunjukkan pencocokan data antar-endpoint, dan pemindai menghubungkan input kamera dengan pencarian katalog. Screenshot dan hasil pemeriksaan teknis memberikan bukti bahwa fitur-fitur utama dapat dibuka dan diuji.

Pada modul katalog, bukti POST memperlihatkan bahwa data latihan berhasil dikirim dan respons server ditampilkan kepada pengguna. Validasi form juga dapat diperiksa melalui pesan pada field wajib ketika pengguna mencoba mengirim form kosong. Pada modul integrasi, data users dan posts disatukan melalui `userId`, sedangkan pada pemindai, kode contoh berhasil dibaca pada perangkat fisik.

Dari sisi antarmuka, pemeriksaan 400 px dan 900 px memperlihatkan perbedaan layout satu kolom dan dua kolom. Penyesuaian berdasarkan lebar ruang membuat susunan modul tetap mudah dipindai pada layar sempit dan menggunakan ruang lebih efisien pada layar lebar. Pengujian otomatis menunjukkan 19 test lulus. Static analysis tidak menemukan error, tetapi masih memberikan dua informasi konvensi penamaan file.

Walaupun alur pembelajaran berjalan, SI RAKUS belum dapat digunakan sebagai sistem operasional perpustakaan. API katalog dan JSONPlaceholder hanya layanan simulasi. Aplikasi juga belum mengelola akun anggota, transaksi peminjaman, pengembalian, denda, maupun database katalog permanen. Batasan tersebut harus dipahami agar hasil project tidak ditafsirkan lebih jauh dari implementasinya.

## 10. Kesimpulan dan Ketercapaian CPMK-5

SI RAKUS berhasil mengintegrasikan modul katalog REST API, integrasi data simulasi JSONPlaceholder, serta pemindaian barcode/QR ke dalam satu aplikasi mobile Flutter. Aplikasi memiliki satu halaman beranda, mendukung GET dan POST data latihan, menggabungkan data berdasarkan `userId`, meneruskan kode pemindaian ke katalog, dan menyesuaikan tampilan pada lebar 400 px serta 900 px.

Ketercapaian CPMK-5 ditunjukkan melalui hasil aplikasi yang dapat dijalankan, integrasi antarmodul, pengujian otomatis dengan 19 test lulus, pemeriksaan static analysis tanpa error, build APK Debug dan Release, pemasangan APK Release pada HP fisik, serta tersedianya README, laporan, skenario, dan bukti pengujian. Project ini merupakan prototipe pembelajaran dan belum menjadi sistem perpustakaan yang terhubung ke Libsys.

### Refleksi

Selama mengembangkan SI RAKUS, saya belajar menggabungkan beberapa modul Flutter, menggunakan REST API, menghubungkan data dari dua endpoint, dan memanfaatkan kamera untuk memindai barcode/QR. Proses integrasi juga membuat saya memahami pentingnya konsistensi antarmuka, pengujian otomatis, serta pemeriksaan langsung pada perangkat yang digunakan. Ke depannya, project ini masih dapat dikembangkan dengan backend katalog yang sebenarnya dan pengujian kondisi jaringan yang lebih lengkap.

## Deklarasi Penggunaan AI

Dalam pengerjaan project SI RAKUS, saya menggunakan ChatGPT dan OpenCode sebagai alat bantu pembelajaran dan pengembangan aplikasi.

ChatGPT digunakan untuk membantu memahami instruksi tugas, membahas rancangan dan alur fitur, memberikan penjelasan serta saran kode, membantu proses troubleshooting, dan menyusun serta meninjau dokumentasi project. OpenCode digunakan untuk membantu menelusuri struktur dan kode program, memeriksa konfigurasi project, memberikan bantuan dalam proses perbaikan kode, serta menganalisis log ketika terjadi kendala.

Hasil bantuan AI tidak langsung dianggap benar atau digunakan tanpa pemeriksaan. Saya tetap bertanggung jawab memahami kode yang digunakan, meninjau perubahan, menjalankan aplikasi dan pengujian, serta memastikan seluruh informasi dalam dokumentasi sesuai dengan hasil pengerjaan yang sebenarnya.

## 11. Batasan dan Pengembangan Berikutnya

1. Mengganti API simulasi katalog dengan backend yang sah dan memperoleh izin integrasi apabila ingin memakai data perpustakaan sebenarnya.
2. Menyediakan penyimpanan data yang persisten jika aplikasi dikembangkan lebih lanjut.
3. Menambahkan autentikasi dan pembatasan akses hanya apabila kebutuhan sistem dan desain keamanan sudah ditetapkan.
4. Menambahkan pengujian khusus untuk jaringan terputus, timeout, respons server tidak valid, dan pemulihan koneksi.
5. Menambah pemeriksaan aksesibilitas dan kompatibilitas pada variasi perangkat Android.
