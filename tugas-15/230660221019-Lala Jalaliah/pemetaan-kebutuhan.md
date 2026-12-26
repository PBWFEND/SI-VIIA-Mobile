# Pemetaan Kebutuhan — Aplikasi Pengelolaan Surat Masuk UKM

## 1. Tujuan

Pemetaan kebutuhan ini menjelaskan hubungan antara kebutuhan pengguna, fitur yang dikembangkan, dan hasil pengujian pada Aplikasi Pengelolaan Surat Masuk UKM.

## 2. Kebutuhan Fungsional

| ID | Kebutuhan | Implementasi pada Aplikasi | Status |
|---|---|---|---|
| KF-01 | Pengguna dapat melihat daftar surat masuk. | Daftar surat ditampilkan pada halaman surat masuk. | Terimplementasi |
| KF-02 | Pengguna dapat menambahkan surat masuk. | Form tambah surat dengan isian judul dan pengirim. | Terimplementasi |
| KF-03 | Pengguna dapat mencari surat. | Fitur pencarian berdasarkan judul atau pengirim. | Terimplementasi |
| KF-04 | Sekretaris dapat mengubah data surat. | Fitur edit surat masuk. | Terimplementasi |
| KF-05 | Sekretaris dapat menghapus surat. | Fitur hapus surat masuk. | Terimplementasi |
| KF-06 | Sekretaris dapat memperbarui status pemeriksaan surat. | Status surat dapat diubah menjadi belum diperiksa atau sudah diperiksa. | Terimplementasi |
| KF-07 | Pengguna dapat mengambil foto surat. | Pengambilan foto melalui kamera menggunakan `image_picker`. | Terimplementasi |
| KF-08 | Aplikasi dapat mengambil data dari API. | Permintaan GET ke JSONPlaceholder. | Terimplementasi |
| KF-09 | Aplikasi dapat mengirim data melalui API. | Permintaan POST ke JSONPlaceholder. | Terimplementasi |
| KF-10 | Aplikasi dapat menggabungkan data dari beberapa endpoint. | Halaman integrasi mengambil data pengguna dan data surat. | Terimplementasi |
| KF-11 | Aplikasi memberikan informasi saat proses API berlangsung atau mengalami kendala. | Tampilan loading, error, dan empty state pada halaman integrasi. | Terimplementasi |

## 3. Kebutuhan Nonfungsional

| ID | Kebutuhan | Implementasi atau Hasil Pemeriksaan | Status |
|---|---|---|---|
| KNF-01 | Tampilan dapat menyesuaikan ukuran layar. | Pengujian tampilan dilakukan pada lebar Chrome 400 px dan 900 px. | Diuji |
| KNF-02 | Aplikasi dapat dijalankan pada platform web. | Aplikasi dijalankan dan diuji melalui Chrome. | Diuji |
| KNF-03 | Aplikasi dapat dijalankan pada perangkat Android. | Aplikasi dijalankan pada Samsung Galaxy A03s dengan Android 13. | Diuji |
| KNF-04 | Kode aplikasi tidak memiliki masalah yang terdeteksi oleh Flutter Analyzer. | `flutter analyze` menghasilkan `No issues found!`. | Diuji |
| KNF-05 | Widget aplikasi dapat melewati pengujian otomatis. | Pengujian widget pada folder `tugas-13\test` berhasil. | Diuji |
| KNF-06 | Aplikasi memiliki penyimpanan data yang bertahan setelah dimulai ulang. | Repository masih menggunakan penyimpanan sementara di memori. | Belum terpenuhi |
| KNF-07 | Aplikasi memenuhi pemeriksaan aksesibilitas khusus. | Pengukuran target sentuh dan rasio kontras belum dilakukan. | Belum diuji secara khusus |

## 4. Pemetaan Kebutuhan terhadap Pengujian

| ID Kebutuhan | Pengujian yang Berkaitan | Hasil |
|---|---|---|
| KF-01 sampai KF-06 | Pengujian daftar, tambah, pencarian, edit, hapus, dan perubahan status surat. | Berhasil pada pengujian manual. |
| KF-07 | Pengujian pengambilan foto melalui kamera perangkat. | Fitur telah diuji pada perangkat yang digunakan. |
| KF-08 dan KF-09 | Pengujian pengambilan dan pengiriman data API. | Berhasil pada pengujian aplikasi. |
| KF-10 dan KF-11 | Pengujian halaman integrasi dan kondisi tampilan API. | Berhasil pada pengujian aplikasi. |
| KNF-01 | Pengujian tampilan pada lebar 400 px dan 900 px. | Berhasil. |
| KNF-02 dan KNF-03 | Pengujian aplikasi melalui Chrome dan Samsung Galaxy A03s. | Berhasil. |
| KNF-04 | Menjalankan `flutter analyze`. | Tidak ditemukan masalah. |
| KNF-05 | Menjalankan pengujian widget. | Seluruh test yang dijalankan lulus. |

## 5. Kebutuhan yang Belum Terpenuhi

Beberapa kebutuhan masih menjadi batasan aplikasi dan dapat dikembangkan pada tahap berikutnya:

1. Menambahkan database permanen agar data surat tidak hilang ketika aplikasi dimulai ulang.
2. Menggunakan API produksi apabila aplikasi akan diterapkan pada lingkungan operasional.
3. Melakukan pemeriksaan aksesibilitas, termasuk ukuran target sentuh dan rasio kontras.
4. Melakukan pengujian pada lebih banyak perangkat dan ukuran layar.

## 6. Kesimpulan

Berdasarkan pemetaan tersebut, kebutuhan fungsional utama aplikasi telah diimplementasikan dan diuji. Beberapa kebutuhan nonfungsional masih memerlukan pengembangan atau pengujian lanjutan, terutama penyimpanan permanen dan aksesibilitas. Hasil pemetaan ini menjadi dasar untuk menentukan tindak lanjut pengembangan aplikasi.
