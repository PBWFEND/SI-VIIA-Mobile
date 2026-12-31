# Dokumen Fitur Perangkat

## 1. Analisis Fitur
- **Aktor:** Mahasiswa/Pelanggan RuangKita.
- **Fitur:** Kamera & Galeri (`image_picker`).
- **Tujuan Proses Bisnis:** Memungkinkan mahasiswa melampirkan foto surat izin atau foto kondisi ruangan sebagai syarat validasi peminjaman.
- **Data Keluaran:** File gambar (`XFile`) yang kemudian diubah menjadi `Uint8List` (bytes) untuk ditampilkan di preview.

## 2. Konsekuensi & Permission
- Jika pengguna menolak izin kamera/galeri, aplikasi akan menangkap error dari sistem dan menampilkan pesan teks.
- Jika pengguna membatalkan pemilihan (mengklik tombol *Cancel*), aplikasi tidak menganggapnya sebagai error, melainkan mempertahankan state gambar sebelumnya.