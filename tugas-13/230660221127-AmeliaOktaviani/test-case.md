# Test Case — Tugas 13

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  
**Aplikasi:** Penjualan Warung

## 1. Tujuan Pengujian

Pengujian dilakukan untuk memastikan fitur utama aplikasi Penjualan Warung berjalan sesuai dengan hasil yang diharapkan. Pengujian mencakup tampilan dashboard, pengelolaan data barang, validasi input, dan status stok barang.

## 2. Daftar Test Case

| ID | Skenario | Kondisi Awal | Langkah Pengujian | Input | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|---|---|
| TC-01 | Menampilkan dashboard | Aplikasi dibuka | Jalankan aplikasi | - | Dashboard dan daftar barang tampil | Dashboard dan daftar barang berhasil tampil | Lulus |
| TC-02 | Validasi form kosong | Form tambah barang terbuka | Tekan tombol simpan tanpa mengisi data | Semua kolom kosong | Sistem menampilkan validasi dan data tidak tersimpan | Validasi tampil dan data tidak tersimpan | Lulus |
| TC-03 | Menambahkan barang | Form tambah barang terbuka | Isi seluruh data dengan benar, lalu simpan | Data barang valid | Barang baru muncul pada daftar | Barang berhasil ditambahkan | Lulus |
| TC-04 | Mengedit barang | Terdapat data barang | Pilih barang, ubah data, lalu simpan | Data barang yang diperbarui | Data barang menampilkan perubahan | Data berhasil diperbarui | Lulus |
| TC-05 | Validasi harga nol | Form tambah barang terbuka | Isi data dan masukkan harga 0, lalu simpan | Harga: 0 | Sistem menolak harga nol | Validasi harga tampil dan data tidak tersimpan | Lulus |
| TC-06 | Menyimpan stok nol | Form tambah barang terbuka | Isi data dengan stok 0, lalu simpan | Stok: 0 | Barang tetap dapat disimpan | Barang dengan stok nol berhasil disimpan | Lulus |
| TC-07 | Membatalkan penghapusan | Terdapat data barang | Pilih hapus, kemudian batalkan konfirmasi | - | Barang tetap berada dalam daftar | Barang tetap berada dalam daftar | Lulus |
| TC-08 | Mengonfirmasi penghapusan | Terdapat data barang | Pilih hapus, kemudian konfirmasi | - | Barang dihapus dari daftar | Barang berhasil dihapus | Lulus |
| TC-09 | Menampilkan status stok habis | Terdapat barang dengan stok nol | Periksa status stok barang | Stok: 0 | Status barang menampilkan Habis | Pengujian widget menemukan teks status Habis | Lulus |

## 3. Hasil Pengujian

Pengujian otomatis dilakukan menggunakan perintah `flutter test` dan menghasilkan 9 pengujian berhasil. Pemeriksaan kode menggunakan `flutter analyze` juga berhasil tanpa masalah.

Pengujian manual dilakukan pada fitur tambah, edit, hapus, validasi input, dan pengelolaan foto barang.

## 4. Kesimpulan

Berdasarkan hasil pengujian, fitur utama aplikasi Penjualan Warung telah berjalan sesuai dengan hasil yang diharapkan pada skenario pengujian yang dilakukan.