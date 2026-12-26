# Test Case Tugas 13 — SI-FASKAM

## Informasi Pengujian
- Nama aplikasi: SI-FASKAM
- Jenis pengujian: Widget Test, Unit Test, dan Manual Test
- Framework: Flutter Test
- Jumlah test otomatis berhasil: 7

## Daftar Test Case

| ID | Skenario | Kondisi Awal | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|---|
| TC01 | Menampilkan halaman utama | Aplikasi dijalankan | Buka aplikasi SI-FASKAM | Halaman utama, daftar pengaduan, dan tombol tambah tampil | Seluruh komponen tampil | Lulus |
| TC02 | Pencarian data tidak ditemukan | Halaman utama terbuka | Masukkan kata kunci yang tidak tersedia | Muncul pesan pengaduan tidak ditemukan | Pesan tampil | Lulus |
| TC03 | Validasi kategori kosong | Form pengaduan terbuka | Tekan tombol kirim tanpa memilih kategori | Muncul pesan kategori wajib dipilih | Pesan validasi tampil | Lulus |
| TC04 | Validasi lokasi kosong | Form pengaduan terbuka | Pilih kategori, kosongkan lokasi, lalu kirim | Muncul pesan lokasi wajib diisi | Pesan validasi tampil | Lulus |
| TC05 | Validasi deskripsi terlalu pendek | Form pengaduan terbuka | Isi lokasi dan deskripsi kurang dari 10 karakter, lalu kirim | Muncul pesan deskripsi minimal 10 karakter | Pesan validasi tampil | Lulus |
| TC06 | Mengirim pengaduan valid | Form pengaduan terbuka | Pilih kategori, isi lokasi dan deskripsi valid, lalu kirim | Halaman konfirmasi menampilkan data pengaduan | Halaman konfirmasi dan data tampil | Lulus |
| TC07 | Konversi data JSON | Model pengaduan tersedia | Ubah data pengaduan menjadi JSON lalu baca kembali | Lokasi dan deskripsi tetap sesuai data awal | Data sesuai setelah perbaikan fromJson | Lulus |
| TC08 | Penanganan koneksi API gagal | Koneksi internet diputus | Buka fitur API dan lakukan pengambilan data | Aplikasi menampilkan pesan kesalahan dan tidak berhenti | Belum dilakukan | Belum diuji |

## Ringkasan
- 7 pengujian otomatis berhasil.
- 1 pengujian manual masih perlu dilakukan.
- Pengujian mencakup tampilan, pencarian, validasi input, pengiriman data, dan konversi JSON.
