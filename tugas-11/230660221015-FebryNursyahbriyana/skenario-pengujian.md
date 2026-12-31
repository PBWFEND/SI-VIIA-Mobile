# Skenario Pengujian

| Skenario | Expected result | Actual result |
|:---------|:----------------|:--------------|
| Fitur berhasil digunakan (Pilih Galeri) | Gambar yang dipilih muncul di layar (preview). | Berhasil, gambar muncul. |
| Pengguna membatalkan aksi | State gambar sebelumnya tetap ada, tidak ada pesan error. | Berhasil, tidak ada error. |
| Permission ditolak | Menampilkan pesan error terkait akses yang ditolak. | Berhasil (tertangkap catch). |
| Package atau perangkat menghasilkan error | Menampilkan teks error, aplikasi tidak crash. | Berhasil ditangani. |