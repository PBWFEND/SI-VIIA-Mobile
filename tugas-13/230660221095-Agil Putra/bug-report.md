# Bug Report

| Bagian | Isi |
|:-------|:----|
| ID bug | BUG-01 |
| Skenario reproduksi | Isi form dengan data valid, lalu tekan tombol "Kirim Peminjaman" dua kali dengan sangat cepat. |
| Expected result | Hanya satu data peminjaman yang dikirim ke server. |
| Actual result | Dua data peminjaman masuk (Double Submission) karena tombol tetap aktif saat proses berjalan. |
| Dugaan penyebab | Tombol `ElevatedButton` tidak memiliki state *disable* selama proses pengiriman. |
| Perbaikan | Menambahkan variabel `bool _sedangMenyimpan` pada `_HalamanValidasiState`. Jika bernilai `true`, `onPressed` pada tombol diubah menjadi `null` (nonaktif) dan menampilkan `CircularProgressIndicator`. |
| Test regresi | TC-06 dan TC-01 (dijalankan kembali menggunakan `flutter test`). |