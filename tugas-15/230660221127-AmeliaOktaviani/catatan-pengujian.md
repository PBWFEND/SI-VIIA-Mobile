# Catatan Pengujian Aplikasi Penjualan Warung

**Nama:** Amelia Oktaviani
**NIM:** 230660221127
**Kelas:** SI-VIIA
**Project:** Aplikasi Penjualan Warung
**Framework:** Flutter
**Tanggal dokumentasi:** 26 Desember 2026

## 1. Tujuan Pengujian

Pengujian dilakukan untuk memastikan fitur utama aplikasi Penjualan Warung berjalan sesuai kebutuhan. Pengujian meliputi pemeriksaan kode, pengujian otomatis menggunakan Flutter Test, dan pengujian manual pada perangkat Android.

## 2. Lingkungan Pengujian

| Komponen | Keterangan |
|---|---|
| Framework | Flutter 3.47.5 |
| Bahasa pemrograman | Dart 3.13.4 |
| Editor | Visual Studio Code |
| Pengujian web | Google Chrome |
| Pengujian Android | Perangkat Android milik teman penguji |
| Pengujian otomatis | Flutter Test |

## 3. Pengujian Pemeriksaan Kode dan Otomatis

| No. | Perintah | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| 1 | `flutter pub get` | Dependensi berhasil diperoleh | Dependensi tersedia dan proses analisis serta pengujian dapat dilakukan | Berhasil |
| 2 | `flutter analyze` | Tidak ditemukan masalah pada kode | No issues found! | Berhasil |
| 3 | `flutter test` | Seluruh pengujian widget berhasil | 9 pengujian berhasil dijalankan | Berhasil |

## 4. Daftar Pengujian Fitur

| ID | Skenario Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| TC-01 | Membuka dashboard | Dashboard dan daftar barang tampil | Dashboard dan daftar barang berhasil tampil | Lulus |
| TC-02 | Menyimpan formulir kosong | Sistem menampilkan validasi | Validasi tampil dan data tidak tersimpan | Lulus |
| TC-03 | Menambahkan barang | Barang baru muncul pada daftar | Barang berhasil ditambahkan | Lulus |
| TC-04 | Mengubah data barang | Perubahan data ditampilkan | Data berhasil diperbarui | Lulus |
| TC-05 | Memasukkan harga nol | Sistem menolak harga nol | Validasi harga tampil dan data tidak tersimpan | Lulus |
| TC-06 | Memasukkan stok nol | Barang dengan stok nol tetap dapat disimpan | Barang dengan stok nol berhasil disimpan | Lulus |
| TC-07 | Membatalkan penghapusan | Barang tetap berada dalam daftar | Barang tetap berada dalam daftar | Lulus |
| TC-08 | Mengonfirmasi penghapusan | Barang dihapus dari daftar | Barang berhasil dihapus | Lulus |
| TC-09 | Memeriksa status stok habis | Status barang menampilkan Habis | Pengujian widget menemukan teks status Habis | Lulus |
| TC-10 | Memilih foto produk | Foto dapat dipilih dan ditampilkan | Berhasil berdasarkan konfirmasi penguji Android | Lulus |

**Keterangan:** TC-01 sampai TC-09 merupakan skenario yang tercakup dalam pengujian otomatis Flutter Test. TC-10 merupakan pengujian manual pemilihan foto produk pada perangkat Android dan tidak termasuk dalam sembilan pengujian otomatis tersebut.

## 5. Pengujian pada Perangkat Android

Pengujian manual dilakukan oleh teman penguji menggunakan perangkat Android. Berdasarkan konfirmasi penguji, aplikasi dapat dijalankan dan skenario utama berhasil dilakukan.

| No. | Skenario | Hasil Aktual | Status |
|---|---|---|---|
| 1 | Membuka aplikasi | Aplikasi berhasil dibuka | Berhasil |
| 2 | Menambahkan barang | Barang berhasil ditambahkan | Berhasil |
| 3 | Mengubah barang | Data berhasil diperbarui | Berhasil |
| 4 | Menghapus barang | Barang berhasil dihapus setelah konfirmasi | Berhasil |
| 5 | Validasi nama kosong | Sistem menolak data tidak valid | Berhasil |
| 6 | Memilih foto produk | Foto dapat dipilih dan ditampilkan | Berhasil |
| 7 | Memeriksa stok nol | Status tampil sebagai Habis | Berhasil |

## 6. Bukti Pengujian

Bukti pengujian yang digunakan atau perlu disertakan:

| No. | Bukti | Keterangan |
|---|---|---|
| 1 | Hasil `flutter analyze` | Bukti pemeriksaan kode tanpa masalah |
| 2 | Hasil `flutter test` | Bukti sembilan pengujian otomatis berhasil |
| 3 | Screenshot aplikasi Android | Bukti tampilan aplikasi pada perangkat Android |
| 4 | File APK release | File aplikasi untuk instalasi dan pengujian Android |

Bukti berupa screenshot dan keluaran terminal disimpan dalam folder `bukti-pengujian`. File APK dan screenshot dari pengujian Android juga tersedia pada folder `bukti-build` di project Tugas 14.

## 7. Kendala Pengujian

1. Laptop pengembang belum memiliki Android SDK karena keterbatasan ruang penyimpanan.
2. Pengujian Android perlu menggunakan perangkat lain yang sudah mendukung instalasi APK.
3. Pengujian responsivitas dan aksesibilitas masih perlu diperluas.
4. Data barang belum menggunakan penyimpanan permanen.

## 8. Kesimpulan

Berdasarkan hasil pemeriksaan kode, sembilan pengujian otomatis, dan pengujian manual yang dikonfirmasi oleh penguji Android, fitur utama aplikasi Penjualan Warung telah berjalan sesuai skenario yang diuji. Pengembangan selanjutnya perlu memperhatikan penyimpanan permanen, responsivitas, dan aksesibilitas aplikasi.
