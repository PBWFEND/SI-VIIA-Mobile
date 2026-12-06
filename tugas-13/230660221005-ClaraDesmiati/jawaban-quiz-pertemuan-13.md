# JAWABAN QUIZ PERTEMUAN 13
## Pengujian dan Debugging Aplikasi

**Identitas Mahasiswa**

| Keterangan | Identitas |
|---|---|
| Nama | Clara Desmiati |
| NIM | 230660221005 |
| Kelas | SI-VIIA |
| Mata Kuliah | Pemrograman Aplikasi Bergerak |
| Nama Proyek | SIAngkut |

### 1. Apa saja komponen yang harus ada dalam sebuah test case? Jelaskan perbedaan expected result dan actual result!

Komponen yang harus ada dalam sebuah test case meliputi:
- **ID:** Kode unik untuk membedakan setiap test case.
- **Skenario:** Kondisi atau fitur yang akan diuji.
- **Kondisi awal:** Keadaan aplikasi sebelum pengujian dilakukan.
- **Langkah pengujian:** Urutan tindakan yang dilakukan oleh penguji.
- **Expected result:** Hasil yang diharapkan sesuai kebutuhan aplikasi.
- **Actual result:** Hasil yang benar-benar muncul ketika pengujian dilakukan.
- **Status:** Keterangan apakah pengujian berhasil atau gagal.

Perbedaan expected result dan actual result adalah expected result merupakan hasil yang seharusnya terjadi, sedangkan actual result merupakan hasil nyata yang diperoleh setelah pengujian dilakukan.

### 2. Jelaskan perbedaan static analysis, unit test, widget test, integration test, dan manual functional test!

1. **Static Analysis:** Pemeriksaan kode program tanpa menjalankan aplikasi untuk menemukan kesalahan penulisan, penggunaan variabel, dan masalah kualitas kode.
2. **Unit Test:** Pengujian bagian kecil dari program secara terpisah, misalnya menguji fungsi validasi nama, alamat, dan keterangan laporan.
3. **Widget Test:** Pengujian tampilan dan interaksi widget Flutter, seperti tombol, teks, dan form.
4. **Integration Test:** Pengujian beberapa bagian aplikasi secara bersamaan untuk memastikan fitur-fitur dapat bekerja dengan baik.
5. **Manual Functional Test:** Pengujian yang dilakukan langsung oleh pengguna atau penguji dengan mencoba fitur aplikasi dan memeriksa hasilnya.

Kelima jenis pengujian tersebut memiliki tujuan yang berbeda, tetapi saling melengkapi untuk memastikan kualitas aplikasi.

### 3. Jelaskan fungsi pumpWidget, find, tap, pump, dan expect dalam pengujian widget Flutter!

- **pumpWidget:** Menampilkan widget yang akan diuji ke dalam lingkungan pengujian.
- **find:** Mencari widget tertentu berdasarkan teks, tipe widget, atau properti lainnya.
- **tap:** Melakukan simulasi ketukan atau klik pada widget, seperti tombol.
- **pump:** Memperbarui tampilan setelah terjadi perubahan atau interaksi.
- **expect:** Memeriksa apakah hasil pengujian sesuai dengan kondisi yang diharapkan.

Contohnya, pada aplikasi SIAngkut, fungsi tersebut dapat digunakan untuk menampilkan halaman form laporan, mencari tombol Kirim Laporan, menekan tombol, memperbarui tampilan, dan memeriksa apakah pesan validasi muncul.

### 4. Jika tombol simpan dapat membuat dua data ketika ditekan dua kali, bagaimana langkah debugging yang tepat?

Langkah debugging yang dapat dilakukan adalah:

1. Mencoba mengulangi kejadian dengan menekan tombol simpan dua kali secara cepat.
2. Mengamati hasil yang muncul untuk memastikan apakah data benar-benar tersimpan dua kali.
3. Memeriksa fungsi yang dijalankan ketika tombol ditekan.
4. Memeriksa apakah tombol masih aktif ketika proses penyimpanan berlangsung.
5. Menambahkan pembatasan agar proses penyimpanan tidak dapat dijalankan berulang kali.
6. Menjalankan pengujian kembali untuk memastikan masalah sudah diperbaiki.

Pada proyek SIAngkut, langkah yang serupa diterapkan pada tombol Kirim Laporan dengan menambahkan variabel `_mengirimLaporan` untuk membatasi proses pengiriman agar tidak dipanggil berulang kali.

### 5. Mengapa test yang sebelumnya berhasil harus dijalankan kembali setelah bug diperbaiki?

Pengujian ulang atau regression testing perlu dilakukan untuk memastikan perbaikan bug tidak menyebabkan kesalahan baru pada fitur lain yang sebelumnya sudah berjalan dengan baik.

Contohnya, setelah memperbaiki tombol pengiriman laporan pada aplikasi SIAngkut, pengujian kembali dilakukan menggunakan perintah `flutter analyze` dan `flutter test`. Hasilnya, analisis kode menunjukkan tidak ada masalah dan seluruh 8 unit test berhasil dijalankan.

### 6. Mengapa menghapus assertion atau mengubah expected result agar test berhasil bukan cara memperbaiki bug yang benar?

Menghapus assertion atau mengubah expected result hanya agar pengujian berhasil bukan merupakan perbaikan yang benar karena tidak menyelesaikan masalah sebenarnya pada kode program.

Assertion digunakan untuk memastikan hasil program sesuai dengan kebutuhan yang telah ditentukan. Jika assertion dihapus atau expected result diubah tanpa alasan yang tepat, pengujian dapat terlihat berhasil meskipun kesalahan masih terjadi.

Cara yang benar adalah mencari penyebab bug, memperbaiki implementasi program, kemudian menjalankan kembali pengujian untuk memastikan hasilnya benar-benar sesuai dengan kebutuhan aplikasi.