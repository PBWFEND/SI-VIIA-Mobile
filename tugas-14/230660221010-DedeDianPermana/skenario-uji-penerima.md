
# Skenario Uji Penerima SiRuang Kampus

**Nama:** Dede Dian Permana
**NIM:** 230660221010
**Kelas:** SI-VIIA
**Mata Kuliah:** Pemrograman Aplikasi Bergerak
**Tugas:** 14 — Integrasi Project dan Candidate Release

## 1. Tujuan Pengujian

Pengujian penerima dilakukan untuk memastikan fitur utama aplikasi SiRuang Kampus berjalan sesuai kebutuhan pengguna. Pengujian mencakup navigasi, pengelolaan peminjaman, validasi input, pemilihan lampiran, serta integrasi data API.

Pengujian dilakukan melalui Google Chrome dan perangkat Android Realme 5 Pro dengan Android 11.

## 2. Skenario Pengujian

| No. | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| 1 | Membuka aplikasi | Jalankan aplikasi SiRuang Kampus. | Halaman utama dan navigasi Peminjaman serta Data API tampil. | Kedua menu tampil pada Chrome dan Android. | Berhasil |
| 2 | Melihat daftar peminjaman | Buka menu Peminjaman. | Daftar data peminjaman ditampilkan. | Data peminjaman tampil. | Berhasil |
| 3 | Validasi input | Buka form tambah, kosongkan Nama Ruangan, lalu tekan Simpan. | Sistem menampilkan pesan validasi dan menolak data. | Validasi muncul dan data tidak disimpan. | Berhasil |
| 4 | Menambahkan peminjaman | Isi form dengan data yang valid, pilih lampiran, lalu tekan Simpan. | Data peminjaman ditambahkan ke daftar. | Data berhasil ditambahkan. | Berhasil |
| 5 | Memilih lampiran | Pilih dokumen PDF, DOC, atau DOCX sesuai batas ukuran. | Nama dan ukuran dokumen ditampilkan. | Informasi dokumen tampil pada form. | Berhasil |
| 6 | Mengedit peminjaman | Buka menu Edit, ubah tujuan, kemudian simpan. | Data berubah dan ID tetap dipertahankan. | Tujuan berhasil diperbarui. | Berhasil |
| 7 | Mempertahankan lampiran | Buka kembali form Edit pada data yang memiliki lampiran. | Lampiran sebelumnya tetap ditampilkan. | Nama dan ukuran lampiran tetap muncul. | Berhasil |
| 8 | Menghapus peminjaman | Pilih Hapus dan setujui konfirmasi. | Data yang dipilih dihapus dari daftar. | Data berhasil dihapus, sedangkan data lain tetap ada. | Berhasil |
| 9 | Membuka Data API | Pilih menu Data API. | Daftar pengguna dan pengajuan berhasil dimuat. | Data API tampil. | Berhasil |
| 10 | Memuat ulang Data API | Tekan tombol Refresh. | Data diminta kembali dari REST API dan ditampilkan. | Data berhasil dimuat ulang. | Berhasil |

## 3. Hasil Pengujian Otomatis

Pengujian otomatis dilakukan menggunakan perintah:

```powershell
flutter test
```

Hasil pengujian:

```text
00:13 +20: All tests passed!
```

Jumlah pengujian yang berhasil dijalankan adalah 20 pengujian.

Pemeriksaan kode dilakukan menggunakan:

```powershell
flutter analyze
```

Hasil:

```text
No issues found!
```

## 4. Pengujian pada Perangkat Android

| Keterangan | Hasil |
|---|---|
| Perangkat | Realme 5 Pro (RMX1971) |
| Sistem operasi | Android 11 |
| Instalasi APK | Berhasil |
| Membuka aplikasi | Berhasil |
| Menu Peminjaman | Berhasil |
| Validasi input | Berhasil |
| Tambah/Edit/Hapus | Berhasil |
| File Picker | Berhasil |
| Data API | Berhasil |
| Refresh Data API | Berhasil |

## 5. Pengujian Responsivitas

| Ukuran Layar | Hasil |
|---|---|
| 400 x 800 px | Sudah diuji melalui Chrome Device Toolbar |
| 900 x 800 px | Sudah diuji melalui Chrome Device Toolbar |

Tangkapan layar bukti pengujian akan disimpan pada folder bukti-build.

## 6. Kesimpulan

Berdasarkan pengujian yang telah dilakukan, fitur utama aplikasi SiRuang Kampus berhasil dijalankan pada browser dan perangkat Android.

Fitur CRUD, validasi input, pemilihan lampiran, serta integrasi REST API telah berfungsi dalam pengujian. Seluruh 20 test otomatis juga berhasil dijalankan.

Aplikasi memenuhi hasil pengujian utama sebagai kandidat rilis, dengan keterbatasan berupa belum adanya penyimpanan permanen dan backend peminjaman kampus yang sebenarnya.
