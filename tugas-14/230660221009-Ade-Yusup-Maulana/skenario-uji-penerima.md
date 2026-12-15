# Skenario Uji Penerima

**Nama:** Ade Yusup Maulana  
**NIM:** 230660221009  
**Kelas:** SI-VIIA  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Project:** Aplikasi Flutter Penjualan Warung

## 1. Tujuan Pengujian

Pengujian dilakukan untuk memastikan aplikasi Flutter dapat berjalan dengan baik, fitur utama dapat digunakan, integrasi REST API berfungsi, validasi input berjalan, serta aplikasi dapat dibuka kembali setelah ditutup.

## 2. Skenario Pengujian

| Langkah | Tindakan | Hasil yang Diharapkan | Hasil Aktual | Status |
|:--:|:--|:--|:--|:--:|
| 1 | Buka aplikasi | Halaman utama tampil tanpa error | Dashboard berhasil ditampilkan pada emulator Android | Lulus |
| 2 | Buka halaman Pengajuan | Data dari REST API ditampilkan | Data pengguna berhasil ditampilkan sebanyak 10 data | Lulus |
| 3 | Buka halaman Barang | Daftar barang ditampilkan | Sebanyak 100 data barang berhasil ditampilkan dari JSONPlaceholder | Lulus |
| 4 | Pilih tombol Tambah Data | Form tambah barang ditampilkan | Form dengan kolom Nama Barang dan Deskripsi Barang berhasil dibuka | Lulus |
| 5 | Isi nama dan deskripsi barang, kemudian pilih Simpan Data | Data berhasil dikirim dan ditampilkan pada daftar | Data Laptop Pengujian berhasil ditambahkan dan tampil dengan ID 101 | Lulus |
| 6 | Kosongkan kolom nama dan deskripsi, kemudian pilih Simpan Data | Sistem menolak data kosong dan menampilkan validasi | Sistem menolak penyimpanan ketika kedua kolom kosong | Lulus |
| 7 | Periksa tampilan pada orientasi Landscape | Tata letak menyesuaikan orientasi layar | Tampilan aplikasi pada orientasi Landscape terlihat rapi berdasarkan pengujian emulator | Lulus |
| 8 | Tutup dan buka aplikasi kembali | Aplikasi dapat dibuka kembali dan data dimuat ulang sesuai karakteristik penyimpanan API | Aplikasi berhasil dibuka kembali. Daftar barang memuat 100 data dari API, tetapi data tambahan Laptop Pengujian dengan ID 101 tidak tersimpan secara permanen | Lulus dengan catatan |

## 3. Informasi Pengujian

- **Tanggal pengujian:** 14 Desember 2026.
- **Penguji:** Ade Yusup Maulana.
- **Versi aplikasi:** 1.0.0-rc.1.
- **Platform:** Android Emulator.
- **Perangkat emulator:** Medium Phone API 37.0.
- **Layanan API:** JSONPlaceholder.
- **Metode pengujian:** Pengujian fungsional secara langsung melalui emulator Android.

## 4. Bukti Pengujian

Bukti pengujian disimpan pada folder `bukti-build`, dengan susunan berikut:

| No. | Nama Bukti | Keterangan |
|:--:|:--|:--|
| 1 | `01-flutter-analyze.png` | Hasil pemeriksaan kode Flutter |
| 2 | `02-flutter-test.png` | Hasil pengujian otomatis |
| 3 | `03-dashboard-emulator.png` | Tampilan Dashboard |
| 4 | `04-halaman-pengajuan.png` | Tampilan halaman Pengajuan |
| 5 | `05-halaman-barang.png` | Tampilan daftar Barang |
| 6 | `06-form-tambah-barang.png` | Form penambahan barang |
| 7 | `07-hasil-tambah-barang.png` | Hasil penambahan barang |
| 8 | `08-validasi-data-kosong.png` | Hasil validasi data kosong |
| 9 | `09-responsif-400px.png` | Bukti tampilan yang diberi label 400 piksel, ukuran aktual perlu dipastikan |
| 10 | `10-responsif-900px.png` | Bukti tampilan yang diberi label 900 piksel, ukuran aktual perlu dipastikan |
| 11 | `11-apk-release-emulator.png` | Bukti APK berhasil dipasang dan dijalankan |
| 12 | `12-uji-buka-ulang-aplikasi.png` | Bukti aplikasi berhasil dibuka kembali setelah ditutup |

## 5. Catatan Hasil Pengujian

1. Aplikasi berhasil dijalankan pada Android Emulator.
2. Dashboard dan navigasi utama dapat digunakan.
3. Halaman Pengajuan berhasil mengambil dan menampilkan data dari REST API.
4. Halaman Barang berhasil mengambil dan menampilkan data dari REST API.
5. Fitur tambah barang berhasil mengirim data melalui metode POST dan menampilkan respons pada daftar.
6. Validasi form berhasil menolak pengiriman ketika kolom nama dan deskripsi kosong.
7. Tampilan aplikasi pada orientasi Landscape terlihat rapi.
8. Aplikasi dapat dibuka kembali setelah dihentikan sepenuhnya.
9. Data tambahan yang dikirim melalui POST tidak tersimpan secara permanen karena JSONPlaceholder merupakan layanan API simulasi.

## 6. Kesimpulan Pengujian

Berdasarkan pengujian yang telah dilakukan, aplikasi Flutter Penjualan Warung berhasil menjalankan fitur utama, meliputi Dashboard, Data Pengajuan, Data Barang, integrasi REST API, dan penambahan data barang. Validasi input juga berjalan sesuai harapan.

Aplikasi dapat dibuka kembali setelah ditutup sepenuhnya. Namun, data tambahan yang dikirim melalui metode POST tidak tersimpan secara permanen karena menggunakan layanan JSONPlaceholder yang bersifat simulasi.

Dengan demikian, fungsi utama aplikasi telah berhasil diuji pada Android Emulator dengan beberapa batasan sesuai karakteristik layanan API yang digunakan.

