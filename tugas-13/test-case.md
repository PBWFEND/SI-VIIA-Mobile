# Test Case — Aplikasi Pengelolaan Surat Masuk UKM

## 1. Skenario Pengujian

| ID | Skenario | Kondisi Awal | Langkah Pengujian | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|---|
| TC-01 | Aplikasi ditampilkan | Aplikasi dijalankan | Buka aplikasi | Halaman utama tampil | Halaman utama dan daftar surat tampil | PASS |
| TC-02 | Form tambah surat dibuka | Halaman Beranda tampil | Tekan Tambah Surat | Form tampil | Form tampil | PASS |
| TC-03 | Judul kosong ditolak | Form terbuka | Tekan Simpan tanpa mengisi judul | Pesan validasi muncul | Pesan "Judul surat wajib diisi" muncul | PASS |
| TC-04 | Pengirim kosong ditolak | Form terbuka | Isi judul, kosongkan pengirim, tekan Simpan | Pesan validasi muncul | Pesan "Pengirim wajib diisi" muncul | PASS |
| TC-05 | Data surat valid ditambahkan | Form terbuka | Isi judul dan pengirim, tekan Simpan | Surat baru tampil | Surat ditemukan setelah daftar digulir | PASS |
| TC-06 | Judul lebih dari 100 karakter | Form terbuka | Masukkan teks judul lebih dari 100 karakter | Input dibatasi maksimal 100 karakter | Judul yang tersimpan berjumlah 100 karakter | PASS |
| TC-07 | Daftar surat kosong | Halaman daftar tampil | Hapus seluruh surat | Kondisi kosong ditampilkan | Jumlah surat menjadi 0 dan muncul pesan "Belum ada surat masuk" | PASS |
| TC-08 | Izin pengambilan foto ditolak | Form terbuka pada perangkat yang meminta izin kamera | Tolak izin kamera | Aplikasi menangani penolakan tanpa crash | Belum diuji pada perangkat yang meminta izin kamera | Belum diuji |
| TC-09 | Foto lebih dari 5 MB | Form tambah surat terbuka | Pilih foto uji berukuran 6 MB | Foto ditolak dan pesan kesalahan muncul | Pesan "Ukuran foto terlalu besar. Maksimal ukuran foto adalah 5 MB." muncul | PASS |
| TC-10 | Foto di bawah 5 MB disimpan | Form tambah surat terbuka | Pilih foto berukuran di bawah 5 MB, kemudian simpan surat | Foto berhasil disimpan bersama data surat | Foto berhasil disimpan | PASS |
| TC-11 | Foto ditampilkan pada detail surat | Surat sudah disimpan dengan foto | Buka halaman Detail Surat | Foto tampil sesuai dokumentasi yang disimpan | Foto tampil pada halaman Detail Surat | PASS |
| TC-12 | Pembatalan pemilihan foto | File Explorer terbuka | Tekan tombol Batal pada File Explorer | Form tambah surat tetap terbuka dan aplikasi tidak crash | Form kembali terbuka tanpa foto terpilih | PASS |

## 2. Hasil Pengujian Otomatis (Flutter Widget Test)

Pengujian otomatis dilakukan menggunakan perintah:

```powershell
flutter test ..\tugas-13\test
```

Hasil pengujian:
- Jumlah test: 5
- Berhasil: 5
- Gagal: 0
- Hasil: All tests passed!

## 3. Hasil Pengujian Manual

Pengujian manual dilakukan melalui browser Google Chrome.

Fitur yang telah diuji:
- Menambahkan surat baru.
- Mencari surat berdasarkan judul dan nama pengirim.
- Menampilkan pesan ketika surat tidak ditemukan.
- Mengedit data surat sebagai Sekretaris.
- Memeriksa hak akses Pengurus dan Sekretaris.
- Menghapus surat dengan konfirmasi.
- Membatalkan penghapusan surat.
- Mengubah status pemeriksaan surat.
- Memilih dan menyimpan foto dokumentasi.
- Memeriksa tampilan foto pada halaman Detail Surat.
- Memeriksa validasi ukuran foto maksimal 5 MB.
- Memeriksa kondisi daftar surat kosong.
- Memeriksa pembatasan judul maksimal 100 karakter.
- Membatalkan pemilihan foto melalui File Explorer.

## 4. Hasil Analisis Statis

Analisis statis dilakukan menggunakan perintah:

```powershell
flutter analyze
```

Hasil:

```text
No issues found!
```

## 5. Kesimpulan

Berdasarkan pengujian yang telah dilakukan, lima pengujian otomatis berhasil dijalankan tanpa kegagalan. Pengujian manual juga menunjukkan bahwa fitur pengelolaan surat, validasi input, hak akses pengguna, dan dokumentasi foto berjalan sesuai hasil yang diharapkan.

Dari 12 skenario pengujian, 11 skenario berstatus PASS dan 1 skenario, yaitu TC-08, belum diuji. Pengujian TC-08 belum dapat dilakukan karena aplikasi yang dijalankan melalui Google Chrome langsung membuka File Explorer tanpa menampilkan permintaan izin kamera. Oleh karena itu, TC-08 belum dapat dinyatakan berhasil.