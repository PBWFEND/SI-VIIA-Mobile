# Catatan Pengujian — Aplikasi Pengelolaan Surat Masuk UKM

## 1. Informasi Pengujian

| Bagian | Keterangan |
|---|---|
| Nama aplikasi | Aplikasi Pengelolaan Surat Masuk UKM |
| Versi yang diuji | 1.0.0-rc.1 |
| Tanggal pengujian | 25 Desember 2026 |
| Penguji | Lala Jalaliah |
| NIM | 230660221019 |
| Platform web | Google Chrome |
| Platform Android | Samsung Galaxy A03s, Android 13 |

## 2. Lingkungan Pengujian

| Komponen | Keterangan |
|---|---|
| Flutter | 3.47.4 |
| Dart | 3.13.3 |
| Android SDK | Platform 36 |
| Perangkat Android | Samsung Galaxy A03s |
| Browser | Google Chrome |
| API | JSONPlaceholder |
| Sistem penyimpanan | Repository sementara di memori aplikasi |

## 3. Hasil Pengujian Fungsional

| ID | Skenario Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| TC-01 | Membuka aplikasi. | Halaman utama ditampilkan. | Halaman utama berhasil ditampilkan. | Lulus |
| TC-02 | Melihat daftar surat masuk. | Daftar surat ditampilkan. | Daftar surat berhasil ditampilkan. | Lulus |
| TC-03 | Menambahkan surat masuk. | Surat baru muncul pada daftar. | Surat berhasil ditambahkan. | Lulus |
| TC-04 | Mengubah status pemeriksaan surat. | Status surat diperbarui. | Status berhasil diperbarui. | Lulus |
| TC-05 | Menghapus surat masuk. | Surat yang dipilih dihapus dari daftar. | Surat berhasil dihapus. | Lulus |
| TC-06 | Menggunakan fitur pencarian. | Daftar menampilkan hasil sesuai kata kunci. | Fitur pencarian berhasil digunakan. | Lulus |
| TC-07 | Mengambil foto melalui kamera. | Foto dapat diambil melalui perangkat. | Fitur kamera telah diuji pada perangkat yang digunakan. | Lulus |
| TC-08 | Mengambil data dari API. | Data dari API ditampilkan. | Data API berhasil ditampilkan. | Lulus |
| TC-09 | Mengirim data melalui API. | Permintaan POST berhasil diproses. | Pengiriman data simulasi berhasil dilakukan. | Lulus |
| TC-10 | Membuka halaman integrasi. | Data pengguna dan surat ditampilkan dalam satu hasil integrasi. | Halaman integrasi berhasil menampilkan data. | Lulus |

## 4. Hasil Pengujian Nonfungsional

| ID | Jenis Pengujian | Hasil | Status |
|---|---|---|---|
| TNF-01 | Pemeriksaan kode menggunakan `flutter analyze`. | Tidak ditemukan masalah (`No issues found!`). | Lulus |
| TNF-02 | Pengujian widget otomatis. | Seluruh test yang dijalankan berhasil. | Lulus |
| TNF-03 | Pengujian tampilan pada lebar 400 px. | Tampilan berhasil diperiksa melalui Chrome. | Lulus |
| TNF-04 | Pengujian tampilan pada lebar 900 px. | Tampilan berhasil diperiksa melalui Chrome. | Lulus |
| TNF-05 | Menjalankan aplikasi pada Chrome. | Aplikasi berhasil dijalankan. | Lulus |
| TNF-06 | Menjalankan aplikasi pada Samsung Galaxy A03s. | Aplikasi berhasil dipasang dan dijalankan. | Lulus |
| TNF-07 | Membuat APK Android versi release. | APK berhasil dibuat dengan ukuran sekitar 49,3 MB. | Lulus |
| TNF-08 | Memasang dan menjalankan APK release. | APK berhasil dipasang dan aplikasi dapat digunakan. | Lulus |

## 5. Pengujian yang Belum Dilakukan

Beberapa pengujian belum dilakukan secara khusus sehingga tidak dinyatakan lulus:

| ID | Jenis Pengujian | Alasan |
|---|---|---|
| BT-01 | Pengukuran rasio kontras warna. | Belum dilakukan pengukuran menggunakan alat pemeriksa kontras. |
| BT-02 | Pengukuran ukuran target sentuh. | Belum dilakukan pemeriksaan khusus terhadap ukuran target sentuh. |
| BT-03 | Pengujian pada emulator Android. | Pengujian Android dilakukan menggunakan perangkat fisik. |
| BT-04 | Pengujian pada berbagai perangkat Android. | Pengujian hanya dilakukan pada Samsung Galaxy A03s. |
| BT-05 | Pengujian penyimpanan setelah aplikasi dimulai ulang. | Repository masih menggunakan penyimpanan sementara di memori dan belum menggunakan database permanen. |

## 6. Kendala dan Catatan

1. Proses build Android membutuhkan waktu cukup lama karena proses penyiapan dan pengunduhan komponen Android SDK.
2. Pengujian Android dilakukan menggunakan perangkat fisik Samsung Galaxy A03s karena emulator tidak digunakan.
3. Data surat pada repository lokal belum tersimpan secara permanen.
4. JSONPlaceholder digunakan sebagai API simulasi sehingga data POST tidak tersimpan secara permanen pada server.

## 7. Kesimpulan Pengujian

Berdasarkan pengujian yang telah dilakukan, fitur utama aplikasi berhasil dijalankan pada Chrome dan perangkat Android Samsung Galaxy A03s. Pemeriksaan kode, pengujian widget, pembuatan APK release, serta pemasangan aplikasi juga berhasil dilakukan.

Meskipun demikian, masih terdapat pengujian yang belum dilakukan secara khusus, terutama pemeriksaan aksesibilitas dan pengujian pada perangkat lain. Batasan tersebut dicatat sebagai bahan evaluasi dan tindak lanjut pengembangan aplikasi.
