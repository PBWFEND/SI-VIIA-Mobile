
# Catatan Pengujian Aplikasi

## 1. Informasi Pengujian

| Keterangan | Detail |
|---|---|
| Nama Mahasiswa | Ade Yusup Maulana |
| NIM | 230660221009 |
| Nama Project | Integrasi Data dan Proses Bisnis |
| Nama Package | pab_p1_230660221009 |
| Versi Aplikasi | 1.0.0+1 |
| Flutter | 3.47.4 Stable |
| Dart | 3.13.3 |
| Platform Pengujian | Google Chrome pada Windows |
| Tanggal Pengujian | 15 Desember 2026 |

## 2. Pengujian Otomatis

| No. | Skenario Pengujian | Hasil Aktual | Status |
|---|---|---|---|
| 1 | Menjalankan `flutter analyze` | No issues found! | Lulus |
| 2 | Mengubah JSON menjadi model DataPengguna | Data berhasil dipetakan sesuai nilai yang diuji | Lulus |
| 3 | Menguji nilai default DataPengguna | Nilai default sesuai dengan yang diharapkan | Lulus |
| 4 | Mengubah JSON menjadi model DataPengajuan | Data berhasil dipetakan sesuai nilai yang diuji | Lulus |
| 5 | Menguji nilai default DataPengajuan | Nilai default sesuai dengan yang diharapkan | Lulus |
| 6 | Menjalankan `flutter test` | All tests passed! (4 pengujian) | Lulus |
| 7 | Menjalankan kembali `flutter analyze` | No issues found! | Lulus |

## 3. Pengujian Fungsional

| ID | Skenario Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| F-01 | Membuka aplikasi melalui Chrome | Halaman utama tampil | Halaman Integrasi Data Pengajuan tampil | Lulus |
| F-02 | Mengambil data dari API | Data berhasil ditampilkan | Data pengguna dan pengajuan tampil | Lulus |
| F-03 | Menggabungkan data pengguna dan pengajuan | Nama pengguna sesuai dengan userId | Informasi pengguna tampil pada kartu pengajuan | Lulus |
| F-04 | Menekan tombol refresh | Data dimuat kembali | Indikator loading muncul kemudian data tampil kembali | Lulus |
| F-05 | Menguji kondisi error | Pesan error ditampilkan | Belum diuji langsung | Belum diuji |
| F-06 | Menguji kondisi data kosong | Informasi data kosong ditampilkan | Belum diuji langsung | Belum diuji |
| F-07 | Menguji fitur tarik untuk memuat ulang | Data berhasil dimuat ulang | Belum diuji langsung | Belum diuji |
| F-08 | Menguji tampilan pada perangkat Android | Aplikasi dapat dijalankan | Belum diuji | Belum diuji |

## 4. Bukti Pengujian

Bukti pengujian disimpan pada folder `bukti-pengujian/`.

| No. | Nama File | Keterangan |
|---|---|---|
| 1 | 01-refresh-sedang-memuat.webp | Tampilan loading ketika proses refresh berlangsung |
| 2 | 02-refresh-data-berhasil-dimuat.webp | Tampilan data setelah proses refresh berhasil |

## 5. Hasil Pengujian

Berdasarkan pengujian yang telah dilakukan, aplikasi berhasil dijalankan melalui Google Chrome dan mampu mengambil serta menampilkan data dari REST API JSONPlaceholder.

Pengujian tombol refresh menunjukkan bahwa aplikasi dapat melakukan pemuatan ulang data. Selain itu, pengujian otomatis terhadap model DataPengguna dan DataPengajuan berhasil dilakukan dengan total empat pengujian yang lulus.

Pemeriksaan menggunakan perintah `flutter analyze` juga menunjukkan hasil No issues found!.

## 6. Catatan Pengujian

Pada pemeriksaan awal, folder pengujian otomatis belum tersedia. Folder `test` kemudian dibuat dan file `model_test.dart` ditambahkan untuk menguji proses pemetaan JSON pada kedua model data.

Pengujian langsung terhadap kondisi error, data kosong, fitur tarik untuk memuat ulang, dan perangkat Android masih perlu dilakukan.
