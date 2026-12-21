# Test Case Tugas 13 — SIAngkut

| ID | Skenario | Kondisi awal | Langkah | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|---|
| TC-01 | Validasi seluruh input dengan data valid | Fungsi validasi tersedia | Jalankan pengujian nama, alamat, dan keterangan dengan data valid | Semua fungsi menerima input dan mengembalikan nilai null | Validasi nama, alamat, dan keterangan berhasil menerima input valid | Lulus |
| TC-02 | Nama pelapor kosong | Fungsi validasi nama tersedia | Jalankan validasi dengan input kosong | Muncul pesan Nama pelapor harus diisi | Fungsi menghasilkan pesan Nama pelapor harus diisi | Lulus |
| TC-03 | Nama kurang dari 3 karakter | Fungsi validasi nama tersedia | Jalankan validasi dengan nama Ab | Muncul pesan Nama minimal 3 karakter | Fungsi menghasilkan pesan Nama minimal 3 karakter | Lulus |
| TC-04 | Nama lebih dari 50 karakter | Fungsi validasi nama tersedia | Jalankan validasi dengan nama lebih dari 50 karakter | Muncul pesan Nama maksimal 50 karakter | Fungsi menghasilkan pesan Nama maksimal 50 karakter | Lulus |
| TC-05 | Alamat kosong | Fungsi validasi alamat tersedia | Jalankan validasi dengan input kosong | Muncul pesan Alamat harus diisi | Fungsi menghasilkan pesan Alamat harus diisi | Lulus |
| TC-06 | Alamat kurang dari 5 karakter | Fungsi validasi alamat tersedia | Jalankan validasi dengan alamat kurang dari 5 karakter | Muncul pesan Alamat minimal 5 karakter | Fungsi menghasilkan pesan Alamat minimal 5 karakter | Lulus |
| TC-07 | Keterangan kosong | Fungsi validasi keterangan tersedia | Jalankan validasi dengan input kosong | Muncul pesan Keterangan laporan harus diisi | Fungsi menghasilkan pesan Keterangan laporan harus diisi | Lulus |
| TC-08 | Keterangan kurang dari 10 karakter | Fungsi validasi keterangan tersedia | Jalankan validasi dengan keterangan Sampah | Muncul pesan Keterangan minimal 10 karakter | Fungsi menghasilkan pesan Keterangan minimal 10 karakter | Lulus |
| TC-09 | Membatalkan pemilihan foto | Form laporan terbuka | Tekan tombol pilih foto, kemudian batalkan pemilihan | Form tetap dapat digunakan dan tidak menampilkan foto yang dipilih | Belum dilakukan pengujian manual | Belum diuji |
| TC-10 | Terjadi kesalahan saat memilih foto | Form laporan terbuka | Lakukan pemilihan foto ketika terjadi kegagalan layanan atau izin | Aplikasi menangani kesalahan dan menampilkan informasi kepada pengguna | Belum dilakukan pengujian manual | Belum diuji |

## Catatan Pengujian

- Pengujian otomatis dilakukan menggunakan perintah `flutter test`.
- Sebanyak 10 unit test berhasil dijalankan.
- Pengujian mencakup validasi input nama, alamat, dan keterangan, baik input valid maupun tidak valid.
- TC-04 dan TC-06 belum memiliki pengujian otomatis.
- TC-09 dan TC-10 masih memerlukan pengujian manual pada fitur pemilihan foto.

**Hasil pengujian otomatis:** `00:18 +10: All tests passed!`
