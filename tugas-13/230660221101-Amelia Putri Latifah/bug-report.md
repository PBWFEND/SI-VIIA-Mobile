# Laporan Bug & Perbaikan — PresenGo (Pertemuan 13)

| Bagian | Isi |
| :--- | :--- |
| ID bug | BUG-01 |
| Skenario reproduksi | Isi form pengajuan secara valid, lalu tekan tombol `Simpan` dua kali berurutan sebelum proses pengiriman selesai. |
| Expected result | Hanya satu item pengajuan yang masuk ke daftar, dan tombol tidak memproses permintaan ganda yang sama. |
| Actual result | Sebelum perbaikan, tombol `Simpan` tetap dapat ditekan lagi saat proses asinkron berjalan sehingga memicu eksekusi ganda. |
| Dugaan penyebab | Handler `_simpanPengajuan()` belum memiliki guard status pemrosesan (`_sedangMengirim`) dan tombol `FilledButton` belum dinonaktifkan (`onPressed: null`) selama proses berlangsung. |
| Perbaikan | Menambahkan guard `if (_sedangMengirim) return;` di awal `_simpanPengajuan()`, mengatur `_sedangMengirim = true` dengan blok `try-finally`, serta menonaktifkan tombol saat `_sedangMengirim` bernilai `true`. |
| Test regresi | Menjalankan `flutter analyze` dan `flutter test` (`TC-01` s.d. `TC-08`, termasuk pengujian klik berulang dan validasi form). |