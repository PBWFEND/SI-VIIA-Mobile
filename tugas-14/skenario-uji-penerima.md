# Skenario Uji Penerimaan — Aplikasi Pengelolaan Surat Masuk UKM

## 1. Tujuan
Pengujian dilakukan untuk memastikan fitur utama aplikasi berjalan sesuai kebutuhan.

## 2. Skenario Pengujian

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil |
|---|---|---|---|---|
| UAT-01 | Membuka aplikasi | Jalankan aplikasi melalui Chrome | Halaman Beranda tampil | Berhasil |
| UAT-02 | Melihat daftar surat | Buka halaman Beranda | Daftar surat tampil | Berhasil |
| UAT-03 | Menambahkan surat | Isi formulir surat dan simpan | Surat baru muncul dalam daftar | Berhasil |
| UAT-04 | Mengubah status | Ubah status surat | Status surat berubah | Berhasil |
| UAT-05 | Menghapus surat | Hapus salah satu surat | Surat terhapus dari daftar | Berhasil |
| UAT-06 | Mengambil data API | Buka halaman Surat API | Data API tampil | Berhasil |
| UAT-07 | Mengirim surat melalui API | Isi data dan lakukan pengiriman | Pesan pengiriman berhasil tampil | Berhasil |
| UAT-08 | Sinkronisasi surat | Ubah status surat kiriman API dari Beranda | Status pada halaman Surat API ikut berubah | Berhasil |
| UAT-09 | Integrasi data | Buka halaman Integrasi Data | Data pengguna dan surat ditampilkan | Berhasil |
| UAT-10 | Responsivitas | Uji tampilan pada lebar 400 px dan 900 px | Tampilan tetap dapat digunakan | Berhasil |

## 3. Kesimpulan
Berdasarkan pengujian manual yang telah dilakukan, skenario utama aplikasi berjalan sesuai hasil yang diharapkan. Pengujian fitur dan responsivitas dilakukan melalui browser Chrome, sedangkan aplikasi Android telah berhasil dipasang dan diuji menggunakan APK Release pada perangkat Samsung Galaxy A03s.
