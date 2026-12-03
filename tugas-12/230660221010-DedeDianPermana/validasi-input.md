# Validasi Input - SiRuang Kampus

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Tugas:** 12 - Security Checklist dan Validasi Project  
**Nama:** Dede Dian Permana  
**NIM:** 230660221010  
**Kelas:** SI-VIIA  

## 1. Tujuan Validasi

Validasi input diterapkan untuk memastikan data peminjaman ruangan dan dokumen pendukung sesuai dengan aturan yang ditentukan. Validasi dilakukan pada sisi aplikasi (client-side) sebelum data diproses.

## 2. Tabel Aturan Validasi Input

| Input | Aturan Client | Pemeriksaan Server | Pesan Error |
|---|---|---|---|
| Nama Ruangan | Wajib diisi, minimal 2 dan maksimal 50 karakter. | Belum tersedia karena backend peminjaman belum diterapkan. | Nama ruangan wajib diisi; Nama ruangan minimal 2 karakter; Nama ruangan maksimal 50 karakter. |
| Kategori | Wajib diisi, minimal 3 dan maksimal 40 karakter. | Belum tersedia karena backend peminjaman belum diterapkan. | Kategori wajib diisi; Kategori minimal 3 karakter; Kategori maksimal 40 karakter. |
| Tanggal | Wajib diisi, menggunakan format DD-MM-YYYY atau DD NamaBulan YYYY, dan harus merupakan tanggal kalender yang valid. | Belum tersedia karena backend peminjaman belum diterapkan. | Tanggal wajib diisi; Gunakan format DD-MM-YYYY atau DD NamaBulan YYYY; Tanggal tidak valid. |
| Waktu | Wajib diisi, menggunakan format HH.mm - HH.mm. Waktu selesai harus setelah waktu mulai. | Belum tersedia karena backend peminjaman belum diterapkan. | Waktu wajib diisi; Waktu harus berformat HH.mm - HH.mm; Waktu selesai harus setelah waktu mulai. |
| Tujuan | Wajib diisi, minimal 5 dan maksimal 200 karakter. | Belum tersedia karena backend peminjaman belum diterapkan. | Tujuan wajib diisi; Tujuan minimal 5 karakter; Tujuan maksimal 200 karakter. |
| Dokumen Lampiran | Hanya menerima PDF, DOC, dan DOCX dengan ukuran maksimal 5 MB. | Belum tersedia karena dokumen belum diunggah ke server. | Format dokumen harus PDF, DOC, atau DOCX; Ukuran dokumen maksimal 5 MB. |

## 3. Implementasi Validator

Validator diterapkan pada file `lib/crud_lokal.dart`, yaitu:

1. `validasiTeksWajib()` untuk memeriksa input kosong.
2. `validasiPanjangTeks()` untuk memeriksa batas panjang karakter.
3. `validasiNamaRuangan()` untuk memeriksa nama ruangan.
4. `validasiKategori()` untuk memeriksa kategori ruangan.
5. `validasiTanggal()` untuk memeriksa format dan tanggal kalender.
6. `validasiWaktu()` untuk memeriksa format dan rentang waktu.
7. `validasiTujuan()` untuk memeriksa tujuan peminjaman.

Validator dokumen diterapkan melalui `lib/services/file_service.dart` untuk memeriksa ekstensi dan ukuran file.

## 4. Hasil Pengujian Validasi

Pengujian dilakukan langsung pada aplikasi SiRuang Kampus melalui Chrome.

| No. | Skenario Pengujian | Hasil yang Diharapkan | Hasil Aktual |
|---|---|---|---|
| 1 | Semua kolom formulir dikosongkan | Input ditolak dan pesan wajib diisi ditampilkan. | Berhasil |
| 2 | Tanggal diisi 31-02-2026 | Tanggal ditolak karena tidak valid. | Berhasil |
| 3 | Waktu diisi 15.00 - 13.00 | Waktu ditolak karena jam selesai lebih awal. | Berhasil |
| 4 | Nama ruangan diisi satu karakter | Input ditolak karena kurang dari 2 karakter. | Berhasil |
| 5 | Tujuan diisi Tes | Input ditolak karena kurang dari 5 karakter. | Berhasil |
| 6 | Semua input diisi dengan data valid | Data peminjaman berhasil disimpan atau diperbarui. | Berhasil |
| 7 | Memilih PDF berukuran 900 KB | Dokumen diterima. | Berhasil |
| 8 | Memilih dokumen lebih dari 5 MB | Dokumen ditolak. | Berhasil |
| 9 | Pengguna membatalkan pemilihan dokumen | Pembatalan ditangani tanpa error. | Berhasil |
| 10 | Memilih file TXT | File tidak tersedia sebagai pilihan. | Berhasil |

## 5. Lokasi Implementasi

| File | Fungsi |
|---|---|
| `lib/crud_lokal.dart` | Validator input peminjaman, formulir, serta proses tambah dan edit data. |
| `lib/services/file_service.dart` | Pembatasan ekstensi dan ukuran dokumen. |
| `lib/main.dart` | Penanganan pesan kesalahan umum pada integrasi API. |

## 6. Keterbatasan Validasi

Validasi yang diterapkan saat ini masih berada di sisi aplikasi (client-side). Pemeriksaan ulang di server belum dapat dilakukan karena backend khusus peminjaman ruangan belum tersedia.

Data CRUD peminjaman masih disimpan sementara di dalam memori aplikasi. Dokumen pendukung juga belum diunggah dan diperiksa oleh server.

Oleh karena itu, validasi sisi server, penyimpanan permanen, serta pemeriksaan keamanan dokumen di server masih menjadi bagian yang perlu dikembangkan.
