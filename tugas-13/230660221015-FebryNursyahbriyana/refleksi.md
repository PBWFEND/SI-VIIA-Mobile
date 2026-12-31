# Refleksi Tugas 13

1. **Risiko keamanan/bug paling penting** yang ditemukan adalah *double submission* pada form, di mana pengguna yang tidak sabar dapat menekan tombol berkali-kali dan membuat data ganda di server.
2. **Mitigasi yang dipilih** adalah dengan menambahkan *state* `_sedangMenyimpan` yang menonaktifkan tombol (memberikan nilai `null` pada `onPressed`) dan menampilkan indikator loading hingga proses pengiriman selesai.
3. **Hal yang masih perlu diperbaiki** adalah kurangnya *Integration Test* untuk menguji alur dari halaman Checkout hingga sukses masuk ke API, karena saat ini *Widget Test* baru menguji validasi di tingkat UI form saja.