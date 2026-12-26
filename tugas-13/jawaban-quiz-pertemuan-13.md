# Jawaban Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13  
**CPMK:** CPMK-4

### Soal 1 — Test Case

Komponen utama test case terdiri dari ID test, skenario pengujian, kondisi awal, langkah pengujian, expected result, actual result, dan status pengujian.

Expected result adalah hasil yang diharapkan sesuai dengan kebutuhan aplikasi, sedangkan actual result adalah hasil nyata yang diperoleh setelah pengujian dilakukan. Keduanya dibandingkan untuk mengetahui apakah fitur berjalan sesuai harapan.

### Soal 2 — Jenis Testing

1. **Static Analysis:** Pemeriksaan kode tanpa menjalankan aplikasi untuk menemukan kesalahan penulisan, tipe data, dan masalah kode lainnya. Contohnya menggunakan perintah `flutter analyze`.
2. **Unit Test:** Pengujian bagian kecil dari program, seperti fungsi atau metode, secara terpisah.
3. **Widget Test:** Pengujian tampilan dan interaksi widget Flutter, seperti tombol, form, dan pesan validasi.
4. **Integration Test:** Pengujian beberapa bagian aplikasi yang saling terhubung untuk memastikan seluruh alur berjalan dengan baik.
5. **Manual Functional Test:** Pengujian fitur aplikasi secara langsung oleh penguji untuk memastikan fungsi berjalan sesuai kebutuhan.

### Soal 3 — Widget Test

Fungsi perintah dalam Flutter Widget Test adalah:

1. `pumpWidget`: Menampilkan widget yang akan diuji ke dalam lingkungan pengujian.
2. `find`: Mencari widget atau teks tertentu pada tampilan.
3. `tap`: Melakukan simulasi menekan tombol atau widget.
4. `pump`: Memperbarui tampilan setelah terjadi perubahan atau interaksi.
5. `expect`: Memeriksa apakah hasil pengujian sesuai dengan kondisi yang diharapkan.

Contohnya, `expect(find.text('Simpan'), findsOneWidget)` digunakan untuk memastikan teks Simpan ditemukan satu kali pada tampilan.

### Soal 4 — Debugging

Langkah debugging untuk menemukan penyebab tombol Simpan menghasilkan dua data ketika ditekan dua kali adalah:

1. Mengulangi pengujian dengan menekan tombol Simpan dua kali secara cepat.
2. Memeriksa apakah benar terdapat dua data yang tersimpan.
3. Memeriksa kode fungsi Simpan untuk mengetahui penyebab penyimpanan terjadi lebih dari satu kali.
4. Memeriksa apakah tombol masih dapat ditekan ketika proses penyimpanan pertama belum selesai.
5. Menemukan penyebab masalah, misalnya belum ada pemeriksaan untuk mencegah pengiriman data berulang.
6. Memperbaiki kode dengan menambahkan status proses penyimpanan, seperti `_sedangMengirim`, agar tombol dinonaktifkan selama proses berlangsung.
7. Menjalankan kembali pengujian untuk memastikan masalah sudah diperbaiki.

**Expected Result:** Data hanya tersimpan satu kali meskipun tombol Simpan ditekan berulang kali.

**Alasan teknis:** Pemeriksaan status proses diperlukan untuk mencegah permintaan penyimpanan dijalankan kembali sebelum proses sebelumnya selesai.

### Soal 5 — Regresi

Regression testing atau pengujian regresi adalah pengujian ulang terhadap fitur yang sebelumnya sudah berjalan dengan baik setelah dilakukan perubahan atau perbaikan kode.

Tujuannya adalah memastikan perbaikan tidak menyebabkan masalah baru pada fitur lainnya.

Contohnya, setelah form pengajuan diperbaiki dengan menambahkan validasi agar tombol Simpan tidak dapat ditekan berulang kali, pengujian perlu dilakukan kembali untuk memastikan data tetap berhasil disimpan, input kosong tetap ditolak, data tidak tersimpan dua kali, dan tombol Simpan kembali aktif setelah proses selesai.

### Soal 6 — Integritas Testing

Menghapus assertion atau mengubah expected result hanya agar test lulus merupakan praktik yang tidak benar karena dapat menyembunyikan kesalahan sebenarnya pada aplikasi.

Jika test gagal, penguji harus memeriksa hasil aktual, mencari penyebab masalah, memperbaiki sumber kesalahan, kemudian menjalankan pengujian ulang.

Dengan demikian, test yang lulus harus menunjukkan bahwa fitur benar-benar berjalan sesuai harapan, bukan sekadar karena pemeriksaan kesalahannya dihapus atau diubah.