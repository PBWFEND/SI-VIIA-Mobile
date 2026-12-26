# LAPORAN PROJECT
# APLIKASI PENGELOLAAN SURAT MASUK UKM

**Nama:** Lala Jalaliah  
**NIM:** 230660221019  
**Kelas:** SI-VIIA  
**Program Studi:** Sistem Informasi  
**Universitas:** Universitas Sebelas April  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Versi Aplikasi:** 1.0.0+1  

---

# 1. Judul

Aplikasi Pengelolaan Surat Masuk UKM Berbasis Flutter.

# 2. Pendahuluan

## 2.1 Latar Belakang

Surat masuk merupakan salah satu dokumen penting dalam kegiatan organisasi Unit Kegiatan Mahasiswa (UKM). Surat yang diterima perlu dicatat dan dikelola agar informasi di dalamnya dapat ditemukan kembali ketika dibutuhkan.

Dalam proses pengelolaan secara manual, pencatatan surat dapat mengalami kendala, seperti data yang tidak tersusun dengan baik, kesulitan mencari surat lama, serta kurangnya informasi mengenai status pemeriksaan surat.

Berdasarkan permasalahan tersebut, dikembangkan Aplikasi Pengelolaan Surat Masuk UKM berbasis Flutter. Aplikasi ini dirancang untuk membantu proses pencatatan, pencarian, pengelolaan, dan pemeriksaan surat masuk melalui perangkat mobile maupun web.

## 2.2 Tujuan

Tujuan pengembangan aplikasi ini adalah:
1. Membantu pencatatan surat masuk UKM.
2. Mempermudah pencarian data surat.
3. Mempermudah perubahan dan penghapusan data surat.
4. Menyediakan informasi status pemeriksaan surat.
5. Mengintegrasikan aplikasi dengan layanan API.
6. Menerapkan pengembangan aplikasi menggunakan Flutter.

## 2.3 Ruang Lingkup

Aplikasi mencakup pengelolaan data surat masuk, pencarian surat, perubahan status pemeriksaan, pengambilan foto melalui kamera, pengambilan dan pengiriman data melalui API, serta integrasi data dari beberapa endpoint.

# 3. Metodologi

## 3.1 Analisis Kebutuhan

Kebutuhan aplikasi ditentukan berdasarkan permasalahan pencatatan dan pengelolaan surat masuk UKM.

| No. | Kebutuhan | Implementasi |
|---|---|---|
| 1 | Menampilkan data surat masuk | Halaman daftar surat |
| 2 | Menambahkan surat | Form tambah surat |
| 3 | Mengubah data surat | Fitur edit surat |
| 4 | Menghapus surat | Fitur hapus surat |
| 5 | Mencari surat | Fitur pencarian judul dan pengirim |
| 6 | Mengetahui status pemeriksaan | Status belum diperiksa dan sudah diperiksa |
| 7 | Menambahkan foto surat | Integrasi kamera menggunakan image_picker |
| 8 | Mengambil data dari API | HTTP GET |
| 9 | Mengirim data ke API | HTTP POST |
| 10 | Menggabungkan data API | Halaman integrasi API |

## 3.2 Rancangan dan Keputusan Teknis

Aplikasi dikembangkan menggunakan Flutter dan bahasa pemrograman Dart.

Keputusan teknis yang digunakan meliputi:

1. **Flutter dan Dart** digunakan untuk membangun antarmuka serta logika aplikasi.
2. **Material Design 3** digunakan sebagai dasar tampilan antarmuka.
3. **Model SuratMasuk** digunakan untuk merepresentasikan data surat.
4. **SuratRepository** digunakan untuk mengelola data surat dan memperbarui tampilan melalui ChangeNotifier.
5. **Package http** digunakan untuk komunikasi dengan layanan API.
6. **Package image_picker** digunakan untuk mengambil foto menggunakan kamera.
7. **JSONPlaceholder** digunakan sebagai layanan API untuk simulasi pengambilan dan pengiriman data.

Data surat pada repository masih disimpan sementara di memori aplikasi. Dengan demikian, data belum tersimpan secara permanen setelah aplikasi dimulai ulang.

## 3.3 Implementasi

Implementasi dilakukan secara bertahap mulai dari pembuatan antarmuka, pengelolaan data surat, validasi form, pencarian, integrasi kamera, hingga integrasi API.

Fitur utama yang diimplementasikan meliputi:

1. Halaman utama untuk menampilkan ringkasan jumlah surat.
2. Halaman daftar surat masuk.
3. Form tambah dan edit surat.
4. Fitur penghapusan data surat.
5. Fitur pencarian berdasarkan judul atau pengirim.
6. Perubahan status pemeriksaan surat.
7. Pengambilan foto surat menggunakan kamera.
8. Pengambilan data API menggunakan HTTP GET.
9. Pengiriman data API menggunakan HTTP POST.
10. Integrasi data dari beberapa endpoint API.

# 4. Hasil

## 4.1 Hasil Implementasi

Hasil implementasi aplikasi dapat dilihat pada tabel berikut.

| No. | Fitur | Hasil |
|---|---|---|
| 1 | Halaman utama | Berhasil ditampilkan |
| 2 | Daftar surat masuk | Berhasil ditampilkan |
| 3 | Tambah surat | Berhasil dijalankan |
| 4 | Edit surat | Berhasil dijalankan |
| 5 | Hapus surat | Berhasil dijalankan |
| 6 | Pencarian surat | Berhasil dijalankan |
| 7 | Perubahan status surat | Berhasil dijalankan |
| 8 | Pengambilan foto | Berhasil dijalankan |
| 9 | Halaman API | Berhasil dijalankan |
| 10 | Halaman integrasi | Berhasil dijalankan |

## 4.2 Hasil Pengujian

Pengujian dilakukan untuk memastikan aplikasi dapat berjalan dan fitur utama berfungsi sesuai kebutuhan.

| No. | Skenario Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
|---|---|---|---|---|---|
| 1 | Menjalankan aplikasi pada Chrome | Aplikasi dapat dibuka | Aplikasi berhasil dijalankan | Berhasil | Screenshot halaman aplikasi |
| 2 | Menampilkan daftar surat | Data surat tampil | Daftar surat berhasil ditampilkan | Berhasil | 02-daftar-surat.png |
| 3 | Menambahkan surat | Data surat dapat ditambahkan | Fitur tambah surat berjalan | Berhasil | 03-tambah-surat.png |
| 4 | Mengubah status surat | Status dapat diperbarui | Status surat berhasil diubah | Berhasil | 04-status-surat.png |
| 5 | Menggunakan halaman API | Halaman API dapat digunakan | Halaman API berhasil dijalankan | Berhasil | 05-halaman-api.png |
| 6 | Menggunakan halaman integrasi | Data integrasi dapat ditampilkan | Halaman integrasi berhasil dijalankan | Berhasil | 06-halaman-integrasi.png |
| 7 | Menjalankan Flutter Analyze | Tidak ditemukan masalah analisis | No issues found! | Berhasil | 07-flutter-analyze.png |
| 8 | Menjalankan widget test | Seluruh pengujian berhasil | Lima test berhasil | Berhasil | 08-flutter-test.png |
| 9 | Membuat APK release | APK berhasil dibuat | APK release berhasil dibuat | Berhasil | 09-apk-release.png |
| 10 | Menjalankan aplikasi pada Android | Aplikasi dapat dipasang dan dijalankan | Berhasil dijalankan pada Samsung Galaxy A03s Android 13 | Berhasil | 10-aplikasi-android.jpeg |

Pengujian tambahan terhadap aksesibilitas khusus, seperti ukuran target sentuh dan rasio kontras, belum dilakukan.

## 4.3 Bukti Pengujian

Bukti pengujian disimpan pada folder `bukti-pengujian`. Folder tersebut berisi dokumentasi tampilan aplikasi, hasil analisis Flutter, hasil widget test, hasil build APK release, dan tampilan aplikasi pada perangkat Android.

# 5. Pembahasan

Berdasarkan hasil implementasi dan pengujian, Aplikasi Pengelolaan Surat Masuk UKM telah berhasil dikembangkan menggunakan Flutter.

Fitur pengelolaan surat membantu proses pencatatan dan pemeriksaan surat masuk. Fitur pencarian membantu pengguna menemukan surat berdasarkan judul atau pengirim. Integrasi kamera juga memungkinkan pengguna mengambil foto surat melalui perangkat.

Selain itu, penggunaan HTTP dan JSONPlaceholder memberikan pengalaman dalam menerapkan komunikasi antara aplikasi dan layanan API. Halaman integrasi digunakan untuk menggabungkan data dari beberapa endpoint.

Hasil Flutter Analyze menunjukkan tidak ditemukan masalah analisis. Lima widget test juga berhasil dijalankan. Aplikasi berhasil dijalankan melalui Google Chrome dan perangkat Samsung Galaxy A03s dengan Android 13. APK release berhasil dibuat dan dipasang pada perangkat Android.

Meskipun demikian, aplikasi masih memiliki beberapa keterbatasan. Data surat belum menggunakan database permanen sehingga data dapat hilang ketika aplikasi dimulai ulang. Penggunaan JSONPlaceholder juga masih sebatas simulasi dan data POST tidak disimpan secara permanen. Pengujian aksesibilitas khusus belum dilakukan.

# 6. Kesimpulan

## 6.1 Kesimpulan

Aplikasi Pengelolaan Surat Masuk UKM berhasil dikembangkan menggunakan Flutter untuk membantu proses pencatatan dan pengelolaan surat masuk pada organisasi UKM.

Aplikasi telah memiliki fitur daftar surat, tambah, edit, hapus, pencarian, perubahan status pemeriksaan, pengambilan foto, serta integrasi API. Hasil pengujian menunjukkan aplikasi dapat dijalankan pada Google Chrome dan perangkat Android.

Pencapaian CPMK-5 ditunjukkan melalui proses pengembangan aplikasi, penerapan fitur sesuai kebutuhan, pelaksanaan pengujian, serta penyusunan dokumentasi hasil project.

## 6.2 Keterbatasan

Keterbatasan aplikasi yang masih ditemukan adalah:
1. Penyimpanan data surat masih menggunakan memori aplikasi dan belum menggunakan database permanen.
2. JSONPlaceholder masih digunakan sebagai API simulasi.
3. Pengujian aksesibilitas khusus belum dilakukan.
4. Pengujian perangkat Android masih terbatas pada Samsung Galaxy A03s.

## 6.3 Refleksi dan Kontribusi Individu

Melalui pengerjaan project ini, proses pengembangan aplikasi memberikan pengalaman dalam menggunakan Flutter, mengelola data, membuat antarmuka, menerapkan validasi, menggunakan kamera, dan mengintegrasikan API.

Kontribusi individu dalam project ini meliputi proses perancangan, implementasi fitur, pengujian aplikasi, perbaikan kendala, serta penyusunan dokumentasi project.

ChatGPT digunakan sebagai alat bantu untuk memahami materi, mencari solusi kendala pemrograman, dan membantu penyusunan dokumentasi. Setiap hasil bantuan disesuaikan dan diperiksa kembali berdasarkan kondisi aplikasi.

Project ini memberikan pemahaman mengenai tahapan pengembangan aplikasi bergerak, mulai dari analisis kebutuhan hingga pengujian dan dokumentasi akhir.
