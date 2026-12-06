# Bug Report Tugas 13

## BUG-001 — Tombol Kirim Laporan Dapat Ditekan Berulang Kali

- **ID Bug:** BUG-001
- **Skenario reproduksi:** Mengisi seluruh data laporan dengan benar, kemudian menekan tombol **Kirim Laporan** beberapa kali secara cepat.
- **Expected Result:** Tombol hanya dapat diproses satu kali selama proses pengiriman berlangsung.
- **Actual Result:** Sebelum diperbaiki, tombol tetap aktif selama jeda sebelum halaman ditutup sehingga dapat ditekan berulang kali dan memunculkan beberapa notifikasi.
- **Dugaan penyebab:** Belum terdapat pembatasan status ketika proses pengiriman laporan sedang berlangsung.
- **Perbaikan:** Menambahkan variabel `_mengirimLaporan` untuk mengunci proses pengiriman. Tombol dinonaktifkan dan menampilkan indikator proses dengan tulisan "Mengirim..." selama proses berlangsung.
- **Test regresi:** Menjalankan `flutter analyze` dan `flutter test` setelah perbaikan. Hasil: `No issues found!` dan `All tests passed!` (8 test berhasil).