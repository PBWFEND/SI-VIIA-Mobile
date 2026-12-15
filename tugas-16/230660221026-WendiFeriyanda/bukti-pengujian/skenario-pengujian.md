# Skenario Pengujian SI RAKUS

**Target manual:** HP Android fisik dan preview responsive pada browser.  
**Versi aplikasi:** 1.0.0

| ID | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|---|---|---|---|---|---|
| TC-01 | Jalankan aplikasi. | Beranda tampil dengan menu katalog, integrasi data, dan pemindai. | Beranda dan menu modul tampil. | Lulus | `01-beranda-si-rakus.jpg` |
| TC-02 | Buka modul katalog. | Halaman katalog tampil dengan data atau pesan kosong yang sesuai. | Katalog dapat dibuka dan menampilkan data latihan. | Lulus | `03-katalog-hasil-pencarian.jpg` |
| TC-03 | Cari buku dengan kata kunci judul/penulis. | Daftar menampilkan item yang cocok dengan kata kunci. | Hasil pencarian katalog terlihat pada layar. | Lulus | `03-katalog-hasil-pencarian.jpg` |
| TC-04 | Isi form buku dengan data valid, lalu tekan Kirim. | Request POST berhasil dan respons ditampilkan. | SnackBar menyatakan data berhasil dikirim; ID server tampil dan data masuk ke daftar sesi. | Lulus | `04-post-berhasil-dan-id-server.jpg` |
| TC-05 | Biarkan field wajib kosong, lalu tekan Kirim. | Pesan validasi tampil pada field wajib. | Validasi tampil pada judul, penulis, penerbit, dan ringkasan. | Lulus | `05-validasi-form-kosong.jpg` |
| TC-06 | Buka modul integrasi. | Data users dan posts ditampilkan setelah dicocokkan dengan `userId`. | Halaman menampilkan 100 aktivitas simulasi hasil penggabungan. | Lulus | `02-integrasi-jsonplaceholder.jpg` |
| TC-07 | Buka pemindai dan arahkan kamera ke QR contoh. | Kode terbaca dan ditampilkan pada layar. | Kode `DEMO-RAKUS-BOOK-001` berhasil dipindai pada HP. | Lulus | `07-barcode-berhasil-dipindai.jpg` |
| TC-08 | Buka katalog pada kondisi tidak ada data. | Pesan kosong dan petunjuk tindakan ditampilkan. | Empty state katalog tampil. | Lulus | `06-katalog-empty-state.jpg` |
| TC-09 | Atur lebar preview menjadi 400 px. | Konten tersusun satu kolom dan tetap terbaca. | Preview menampilkan ukuran 400 × 546 px dengan susunan satu kolom. | Lulus | `08-responsive-lebar-400px.png` |
| TC-10 | Atur lebar preview menjadi 900 px. | Kartu modul tersusun dua kolom. | Preview menampilkan ukuran 900 × 642 px dengan susunan dua kolom. | Lulus | `09-responsive-lebar-900px.png` |
| TC-11 | Jalankan `flutter test`. | Seluruh test yang tersedia lulus. | Output menunjukkan `+19: All tests passed!`. | Lulus | `10-output-flutter-test-19-lulus.png` |
| TC-12 | Jalankan `flutter analyze`. | Tidak ada error analisis. | Tidak ada error; ada dua pesan `info` konvensi penamaan file. | Lulus dengan catatan | `11-output-flutter-analyze.png` |
| TC-13 | Buat APK Release dan pasang pada HP. | APK terbentuk, dapat dipasang, dan aplikasi dapat dibuka. | Build Release berhasil dan pemasangan pada HP dikonfirmasi berhasil; aplikasi versi 1.0.0 tampil dengan tombol Buka. | Lulus | `12-apk-release-terpasang-versi-1.0.0.jpg` dan ringkasan build |

## Skenario belum diuji

| ID | Skenario | Mengapa belum dinyatakan lulus |
|---|---|---|
| TC-14 | Nonaktifkan jaringan lalu jalankan GET/POST. | Belum ada catatan hasil aktual atau screenshot kondisi jaringan terputus. |
| TC-15 | Uji timeout/API mengembalikan respons tidak valid. | Belum ada bukti hasil uji untuk kondisi tersebut. |

Status “belum diuji” dipertahankan sampai skenario benar-benar dijalankan dan hasilnya didokumentasikan.
