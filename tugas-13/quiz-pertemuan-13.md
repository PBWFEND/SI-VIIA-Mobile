# Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13  
**CPMK:** CPMK-4

## Soal 1 — Test Case

Komponen utama test case terdiri dari:
1. Test Case ID, yaitu kode identitas pengujian.
2. Skenario pengujian, yaitu fitur atau kondisi yang akan diuji.
3. Kondisi awal, yaitu keadaan aplikasi sebelum pengujian.
4. Langkah pengujian, yaitu tahapan yang dilakukan saat pengujian.
5. Expected result, yaitu hasil yang diharapkan.
6. Actual result, yaitu hasil yang benar-benar terjadi.
7. Status, yaitu keterangan lulus atau gagal.

Expected result merupakan hasil yang seharusnya terjadi, sedangkan actual result merupakan hasil nyata ketika pengujian dilakukan. Jika keduanya sesuai, pengujian dinyatakan lulus.

## Soal 2 — Jenis Testing

1. **Static Analysis:** Pemeriksaan kode tanpa menjalankan aplikasi untuk menemukan kesalahan penulisan dan potensi masalah kode.
2. **Unit Test:** Pengujian bagian kecil program, seperti fungsi atau method, untuk memastikan hasilnya sesuai harapan.
3. **Widget Test:** Pengujian komponen antarmuka Flutter untuk memastikan tampilan dan interaksi widget berjalan dengan benar.
4. **Integration Test:** Pengujian beberapa bagian sistem yang saling terhubung untuk memastikan semuanya bekerja dengan baik.
5. **Manual Functional Test:** Pengujian fitur secara langsung dengan mencoba aplikasi dan memeriksa hasilnya.

## Soal 3 — Widget Test

- `pumpWidget`: Menampilkan widget yang akan diuji dalam lingkungan pengujian.
- `find`: Mencari widget tertentu berdasarkan teks atau jenis widget.
- `tap`: Mensimulasikan tindakan menekan tombol atau widget.
- `pump`: Memperbarui tampilan setelah terjadi perubahan atau interaksi.
- `expect`: Memeriksa apakah hasil pengujian sesuai dengan kondisi yang diharapkan.

Contohnya, ketika menguji tombol kirim pengaduan, `tap` digunakan untuk menekan tombol dan `expect` digunakan untuk memastikan halaman konfirmasi muncul.

## Soal 4 — Debugging

Langkah debugging ketika tombol simpan menghasilkan dua data saat ditekan dua kali adalah:
1. Mengulangi kejadian untuk memastikan bug benar-benar terjadi.
2. Memeriksa fungsi `onPressed` pada tombol simpan.
3. Memeriksa apakah fungsi penyimpanan dipanggil lebih dari satu kali.
4. Menambahkan log atau breakpoint untuk mengetahui berapa kali fungsi dijalankan.
5. Memeriksa apakah terdapat validasi untuk mencegah penyimpanan berulang.
6. Memperbaiki kode dengan menonaktifkan tombol selama proses penyimpanan.
7. Melakukan pengujian kembali setelah perbaikan.

**Expected result:** Satu proses pengajuan hanya menghasilkan satu data meskipun tombol ditekan berulang kali.

**Alasan teknis:** Pencegahan pemanggilan fungsi secara berulang dapat menghindari duplikasi data dan menjaga konsistensi penyimpanan.

## Soal 5 — Regresi

Regression test perlu dijalankan kembali setelah bug diperbaiki karena perubahan kode dapat memengaruhi fitur lain yang sebelumnya sudah berjalan dengan baik.

Contohnya, pada form pengajuan SI-FASKAM, setelah validasi deskripsi diperbaiki, pengujian perlu dilakukan kembali untuk memastikan deskripsi minimal 10 karakter, kategori wajib dipilih, lokasi wajib diisi, dan data valid tetap dapat dikirim ke halaman konfirmasi.

Dengan regression test, kita dapat memastikan perbaikan bug tidak menimbulkan masalah baru pada fitur yang sudah berjalan.

## Soal 6 — Integritas Testing

Menghapus assertion atau mengubah expected result hanya agar test lulus merupakan praktik yang salah karena hasil pengujian tidak lagi mencerminkan kebutuhan sistem yang sebenarnya.

Assertion berfungsi memastikan hasil program sesuai dengan hasil yang diharapkan. Jika assertion dihapus atau expected result diubah tanpa alasan teknis yang benar, bug bisa tetap ada tetapi tidak terdeteksi.

Oleh karena itu, jika test gagal, kita harus mencari dan memperbaiki penyebab kesalahan pada program, bukan sekadar mengubah pengujiannya agar terlihat berhasil.
