# Dokumen Fitur Perangkat

## 1. Analisis Fitur
- **Aktor:** Mahasiswa/Pelanggan KampusFood.
- **Fitur:** Kamera & Galeri (`image_picker`).
- **Tujuan Proses Bisnis:** Memungkinkan pelanggan melampirkan foto bukti pembayaran atau foto kondisi makanan jika ada komplain.
- **Data Keluaran:** File gambar (`XFile`) yang kemudian diubah menjadi `Uint8List` (bytes) untuk ditampilkan.

## 2. Konsekuensi & Permission
- Jika pengguna menolak izin kamera/galeri, aplikasi akan menangkap error dari sistem dan menampilkan pesan teks.
- Jika pengguna membatalkan pemilihan (mengklik tombol *Cancel*), aplikasi tidak menganggapnya sebagai error, melainkan mempertahankan state gambar sebelumnya.