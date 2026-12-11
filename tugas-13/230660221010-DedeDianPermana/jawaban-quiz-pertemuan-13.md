# Jawaban Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan



**Mata Kuliah:** Pemrograman Aplikasi Bergerak  

**Pertemuan:** 13  

**CPMK:** CPMK-4  

**Nama:** Dede Dian Permana  

**NIM:** 230660221010  

**Kelas:** SI-VIIA



## Soal 1 — Test Case



Komponen utama test case meliputi ID, skenario pengujian, kondisi awal, langkah pengujian, expected result, actual result, dan status pengujian.



Expected result adalah hasil yang seharusnya terjadi berdasarkan kebutuhan atau aturan aplikasi. Sementara itu, actual result adalah hasil yang benar-benar terjadi ketika pengujian dijalankan.



Contohnya, ketika pengguna mengisi formulir peminjaman dengan kolom kosong, expected result adalah aplikasi menolak penyimpanan dan menampilkan pesan kesalahan. Actual result adalah hasil yang terlihat setelah pengujian dilakukan. Kedua hasil tersebut dibandingkan untuk menentukan apakah pengujian berhasil atau gagal.



## Soal 2 — Jenis Testing



1. **Static Analysis:** Pemeriksaan kode tanpa menjalankan aplikasi untuk menemukan kesalahan sintaks, tipe data, dan masalah penulisan kode. Contohnya menggunakan perintah `flutter analyze`.



2. **Unit Test:** Pengujian fungsi atau bagian kode secara terpisah untuk memastikan hasilnya sesuai harapan. Contohnya menguji fungsi validator tanggal dan waktu pada SiRuang Kampus.



3. **Widget Test:** Pengujian widget Flutter untuk memastikan tampilan dan interaksi berjalan sesuai harapan. Contohnya menguji tombol pilih dokumen dan pesan kesalahan pada halaman File Picker.



4. **Integration Test:** Pengujian beberapa bagian aplikasi secara bersamaan untuk memastikan komponen dapat bekerja dan berkomunikasi dengan benar. Contohnya menguji proses pengajuan dari formulir hingga data diterima oleh backend.



5. **Manual Functional Test:** Pengujian fitur secara langsung oleh pengguna atau penguji dengan menjalankan langkah-langkah tertentu. Contohnya memilih dokumen melalui Chrome dan memastikan ukuran file ditampilkan dengan benar.



## Soal 3 — Widget Test



Beberapa fungsi utama dalam widget test Flutter adalah:



- `pumpWidget`: Menampilkan widget yang akan diuji dalam lingkungan pengujian.

- `find`: Mencari widget atau teks tertentu pada tampilan.

- `tap`: Melakukan simulasi tindakan menekan tombol atau widget.

- `pump`: Memproses perubahan tampilan setelah suatu tindakan dilakukan.

- `expect`: Membandingkan hasil aktual dengan kondisi yang diharapkan untuk menentukan apakah pengujian berhasil.



Contohnya, pada pengujian File Picker, `pumpWidget` digunakan untuk membuka halaman, `find` mencari tombol Pilih Dokumen, `tap` menekan tombol tersebut, dan `expect` memastikan pesan atau nama dokumen muncul sesuai hasil pengujian.



## Soal 4 — Debugging



Jika tombol Simpan menghasilkan dua data ketika ditekan dua kali, langkah debugging yang dapat dilakukan adalah:



1. Mengulang skenario dengan menekan tombol Simpan dua kali untuk memastikan masalah dapat direproduksi.

2. Memeriksa fungsi `onPressed` dan fungsi penyimpanan data untuk mengetahui apakah proses penyimpanan dipanggil lebih dari sekali.

3. Menggunakan breakpoint atau log sementara untuk mengamati jumlah pemanggilan fungsi dan perubahan state aplikasi.

4. Memeriksa apakah tombol masih dapat ditekan ketika proses penyimpanan pertama belum selesai.

5. Memperbaiki masalah dengan menonaktifkan tombol selama proses penyimpanan berlangsung dan menambahkan pemeriksaan agar proses tidak dijalankan berulang.

6. Menjalankan pengujian kembali untuk memastikan satu tindakan penyimpanan hanya menghasilkan satu data.



Langkah tersebut membantu menemukan penyebab berdasarkan hasil pengamatan, bukan sekadar mengubah kode tanpa mengetahui sumber masalah.



## Soal 5 — Regresi



Test regresi perlu dijalankan kembali setelah bug diperbaiki untuk memastikan perubahan kode tidak menimbulkan masalah baru pada fitur yang sebelumnya sudah berjalan.



Contohnya, ketika validasi formulir pengajuan diperbaiki, pengujian tidak cukup hanya memeriksa apakah input kosong berhasil ditolak. Pengujian lain juga perlu dilakukan untuk memastikan input yang valid tetap dapat disimpan, proses edit tetap berfungsi, dan data tidak tersimpan dua kali.



Dengan menjalankan test regresi, pengembang dapat memastikan perbaikan tidak merusak fungsi aplikasi yang sudah ada.



## Soal 6 — Integritas Testing



Menghapus assertion atau mengubah expected result hanya agar test menjadi lulus merupakan praktik yang salah karena dapat menyembunyikan kesalahan aplikasi.



Assertion digunakan untuk memastikan hasil aktual sesuai dengan kebutuhan yang telah ditetapkan. Jika assertion dihapus atau expected result diubah tanpa alasan yang benar, pengujian dapat terlihat berhasil meskipun bug masih ada.



Perbaikan yang benar adalah memeriksa penyebab kegagalan, memperbaiki kode aplikasi, dan mempertahankan assertion yang sesuai dengan kebutuhan. Dengan demikian, hasil pengujian tetap dapat dipercaya dan kualitas aplikasi terjaga.


