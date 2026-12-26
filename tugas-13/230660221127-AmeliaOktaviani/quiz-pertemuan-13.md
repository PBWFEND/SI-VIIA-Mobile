# Jawaban Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13  
**CPMK:** CPMK-4  
**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  

### Soal 1 — Test Case

Komponen utama *test case* meliputi:
1. **ID test case:** kode unik untuk membedakan setiap pengujian.
2. **Skenario:** fitur atau kondisi yang akan diuji.
3. **Kondisi awal:** keadaan aplikasi sebelum pengujian dilakukan.
4. **Langkah pengujian:** urutan tindakan yang dilakukan.
5. **Expected result:** hasil yang seharusnya terjadi sesuai kebutuhan aplikasi.
6. **Actual result:** hasil yang benar-benar terjadi saat pengujian.
7. **Status:** keterangan apakah pengujian berhasil (*pass*) atau gagal (*fail*).

Perbedaannya, *expected result* merupakan hasil yang diharapkan, sedangkan *actual result* merupakan hasil nyata dari pengujian. Jika keduanya sesuai, pengujian dinyatakan *pass*. Jika berbeda, perlu dilakukan pemeriksaan lebih lanjut.

### Soal 2 — Jenis Testing

1. **Static analysis:** pemeriksaan kode tanpa menjalankan aplikasi. Pada Flutter dapat menggunakan perintah `flutter analyze` untuk menemukan masalah seperti kesalahan penulisan, penggunaan variabel, dan potensi kesalahan kode.
2. **Unit test:** pengujian bagian kode terkecil secara terpisah, misalnya fungsi perhitungan harga atau validasi data.
3. **Widget test:** pengujian tampilan dan interaksi widget Flutter, misalnya memastikan tombol dapat ditekan dan pesan validasi muncul.
4. **Integration test:** pengujian beberapa bagian aplikasi secara bersamaan untuk memastikan alur kerja antarkomponen berjalan dengan baik.
5. **Manual functional test:** pengujian fitur secara langsung oleh pengguna atau penguji dengan menjalankan aplikasi dan mencoba skenario tertentu.

Perbedaan utamanya terletak pada bagian yang diperiksa dan cara pengujiannya. Static analysis memeriksa kode, unit test memeriksa fungsi, widget test memeriksa widget, integration test memeriksa alur antarkomponen, sedangkan manual functional test dilakukan langsung melalui aplikasi.

### Soal 3 — Widget Test

Fungsi beberapa perintah yang sering digunakan dalam widget test Flutter adalah:

- `pumpWidget`: memasang dan menampilkan widget yang akan diuji.
- `find`: mencari widget atau teks tertentu pada tampilan.
- `tap`: melakukan simulasi tindakan menekan widget, seperti tombol.
- `pump`: memperbarui tampilan setelah terjadi perubahan atau interaksi.
- `expect`: membandingkan hasil aktual dengan kondisi yang diharapkan menggunakan assertion.

Contohnya, setelah tombol tambah ditekan, pengujian dapat menggunakan `expect` untuk memastikan data baru muncul pada tampilan.

### Soal 4 — Debugging

Jika tombol simpan menghasilkan dua data ketika ditekan dua kali, langkah debugging berbasis bukti yang dapat dilakukan adalah:

1. Mencatat kondisi awal aplikasi dan menyiapkan data pengujian.
2. Menjalankan aplikasi dan menekan tombol simpan dua kali dengan cepat.
3. Mengamati hasilnya, misalnya apakah dua data yang sama muncul pada daftar.
4. Memeriksa kode pada fungsi penyimpanan dan bagian `onPressed` tombol.
5. Memeriksa apakah proses penyimpanan dapat dijalankan kembali sebelum proses sebelumnya selesai.
6. Menelusuri log atau menambahkan pencatatan sementara untuk memastikan fungsi penyimpanan dipanggil lebih dari satu kali.
7. Memperbaiki penyebabnya, misalnya dengan menonaktifkan tombol selama proses penyimpanan berlangsung atau menggunakan mekanisme pencegah pemanggilan berulang.
8. Mengulangi skenario yang sama untuk memastikan hanya satu data yang tersimpan.

**Expected result:** satu kali proses penyimpanan hanya menghasilkan satu data, meskipun pengguna menekan tombol dengan cepat.

### Soal 5 — Regresi

Test yang sudah lulus perlu dijalankan kembali setelah bug diperbaiki untuk memastikan perbaikan tidak menimbulkan masalah baru pada fitur lain yang sebelumnya berjalan dengan baik. Pengujian ulang tersebut disebut *regression testing*.

Contohnya, ketika validasi form pengajuan diperbaiki agar kolom wajib tidak boleh kosong, pengujian perlu diulang untuk memastikan form menolak data kosong. Selain itu, perlu dipastikan bahwa form tetap menerima data yang valid dan tombol simpan tetap berfungsi dengan benar.

### Soal 6 — Integritas Testing

Menghapus assertion atau mengubah *expected result* hanya agar test lulus merupakan praktik yang salah karena hasil pengujian tidak lagi mencerminkan kebutuhan aplikasi yang sebenarnya. Tindakan tersebut dapat menyembunyikan kesalahan, bukan memperbaikinya.

Pengujian harus tetap menggunakan hasil yang diharapkan berdasarkan kebutuhan aplikasi. Jika test gagal, penyebabnya harus diperiksa dan kode diperbaiki apabila memang terdapat kesalahan. Dengan demikian, hasil pengujian dapat dipercaya dan menjadi bukti bahwa aplikasi bekerja sesuai kebutuhan.