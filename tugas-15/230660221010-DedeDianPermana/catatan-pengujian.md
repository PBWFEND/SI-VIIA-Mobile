# Catatan Pengujian SiRuang Kampus

## 1. Informasi Pengujian

| Informasi | Keterangan |
|---|---|
| Nama aplikasi | SiRuang Kampus — Sistem Informasi Peminjaman Ruang Kelas |
| Versi aplikasi | 1.0.0+1 |
| Tanggal pengujian | 24 Desember 2026 |
| Target pengujian langsung | Google Chrome pada Windows |
| Versi Google Chrome | 159.0.8154.113 |
| Flutter SDK | 3.47.4 |
| Dart SDK | 3.13.3 |
| Lokasi proyek yang diuji | `D:\Praktikum-Flutter\pab_p1_230660221010` |

Pengujian dilakukan menggunakan proyek utama Flutter. Pengujian mencakup pemeriksaan dependensi, analisis kode, pengujian otomatis, dan pengujian penggunaan fitur melalui Google Chrome.

## 2. Hasil Pengujian Fitur

| ID | Fitur/Kebutuhan | Prasyarat/Data Uji | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|---|
| TC-01 | Membuka halaman peminjaman | Aplikasi berhasil dijalankan | Buka aplikasi dan pilih menu Peminjaman | Halaman peminjaman ditampilkan | Halaman peminjaman berhasil ditampilkan di Chrome | Lulus |
| TC-02 | Membuka formulir peminjaman | Berada di halaman Peminjaman | Tekan tombol tambah | Formulir peminjaman ditampilkan | Formulir berhasil ditampilkan | Lulus |
| TC-03 | Validasi input | Formulir peminjaman terbuka | Masukkan nama ruangan kurang dari 2 karakter dan tujuan kurang dari 5 karakter, kemudian simpan | Sistem menampilkan pesan validasi | Pesan validasi nama ruangan dan tujuan ditampilkan | Lulus |
| TC-04 | Menambahkan data peminjaman | Formulir terbuka dan data memenuhi validasi | Isi formulir dengan data valid, kemudian tekan Simpan | Data baru muncul pada daftar peminjaman | Data peminjaman berhasil ditampilkan pada daftar | Lulus |
| TC-05 | Integrasi REST API | Koneksi internet tersedia | Buka menu Data API dan tunggu proses pemuatan | Data API ditampilkan | Data dari API berhasil ditampilkan pada halaman Data API | Lulus |
| TC-06 | Pemilihan dokumen | Halaman Data API terbuka | Tekan ikon lampiran, pilih dokumen, dan periksa hasilnya | Informasi dokumen terpilih ditampilkan | Informasi nama dan ukuran dokumen ditampilkan | Lulus |
| TC-07 | Analisis kode Flutter | Proyek utama tersedia | Jalankan `flutter analyze` | Tidak ditemukan masalah analisis kode | Muncul pesan `No issues found!` | Lulus |
| TC-08 | Pengujian otomatis | Proyek utama tersedia | Jalankan `flutter test` | Seluruh pengujian otomatis berhasil | `00:06 +20: All tests passed!` | Lulus |
| TC-09 | Resolusi dependensi | Koneksi internet tersedia | Jalankan `flutter pub get` | Dependensi proyek berhasil diselesaikan | Muncul pesan `Got dependencies!`; terdapat informasi 18 package yang memiliki versi lebih baru tetapi tidak sesuai batasan dependensi | Lulus |
| TC-10 | Mengubah dan menghapus data peminjaman | Data peminjaman tersedia | Pengujian khusus edit dan hapus | Data dapat diperbarui dan dihapus | Belum dilakukan pengujian khusus pada rangkaian pengujian ini | Belum diuji |
| TC-11 | Penanganan kegagalan koneksi API | Koneksi API terputus | Jalankan halaman Data API tanpa koneksi internet | Pesan kegagalan dan tombol coba lagi ditampilkan | Belum dilakukan pengujian khusus pada rangkaian pengujian ini | Belum diuji |

## 3. Bukti Pengujian

Seluruh bukti tangkapan layar disimpan di folder `bukti-pengujian/`.

| ID Pengujian | Nama File Bukti | Keterangan |
|---|---|---|
| TC-01 | `01-halaman-peminjaman.png` | Membuktikan halaman peminjaman berhasil ditampilkan |
| TC-02 | `02-form-peminjaman.png` | Membuktikan formulir peminjaman berhasil dibuka |
| TC-03 | `03-validasi-input.png` | Membuktikan pesan validasi input ditampilkan |
| TC-04 | `04-data-peminjaman.png` | Membuktikan data peminjaman berhasil ditambahkan |
| TC-05 | `05-integrasi-api.png` | Membuktikan data API berhasil ditampilkan |
| TC-06 | `06-file-picker.png` | Membuktikan dokumen berhasil dipilih dan informasinya ditampilkan |
| TC-07 | `07-flutter-analyze.png` | Bukti hasil analisis kode Flutter |
| TC-08 | `08-flutter-test.png` | Bukti hasil pengujian otomatis |
| TC-09 | `09-flutter-pub-get.png` | Bukti penyelesaian dependensi proyek |

## 4. Pemeriksaan Proyek

Pemeriksaan dilakukan dari direktori proyek utama:

`D:\Praktikum-Flutter\pab_p1_230660221010`

| Perintah | Hasil Aktual | Status | Catatan |
|---|---|---|---|
| `flutter pub get` | `Got dependencies!` | Lulus | Terdapat pemberitahuan 18 package memiliki versi lebih baru yang tidak sesuai batasan dependensi saat ini. |
| `flutter analyze` | `No issues found!` | Lulus | Tidak ditemukan masalah analisis kode. |
| `flutter test` | `00:06 +20: All tests passed!` | Lulus | Sebanyak 20 pengujian otomatis berhasil. |
| `flutter run -d chrome` | Aplikasi berhasil tampil di Chrome | Lulus | Pengujian penggunaan aplikasi dilakukan melalui browser Chrome. |

## 5. Batasan Pengujian

1. Pengujian penggunaan aplikasi pada rangkaian ini dilakukan melalui Google Chrome.
2. Perangkat Android tidak terdeteksi pada pemeriksaan `flutter devices` tanggal 24 Desember 2026, sehingga pengujian Android tidak dilakukan ulang pada rangkaian ini.
3. Pengujian pada Windows Desktop dan Microsoft Edge belum dilakukan.
4. Pengujian khusus proses edit dan hapus data belum dilakukan pada rangkaian ini.
5. Pengujian khusus kondisi API gagal atau tanpa koneksi internet belum dilakukan pada rangkaian ini.
6. Data CRUD masih dikelola secara lokal di memori aplikasi dan belum menggunakan database permanen.
7. Integrasi JSONPlaceholder merupakan layanan API demonstrasi, bukan backend produksi SiRuang Kampus.
8. File Picker digunakan untuk memilih dokumen dan menampilkan informasinya, bukan untuk mengunggah dokumen secara permanen ke server.

## 6. Catatan Pengujian

Berdasarkan pengujian yang telah dilakukan, aplikasi SiRuang Kampus berhasil menjalankan pemeriksaan dependensi, analisis kode, dan pengujian otomatis. Sebanyak 20 pengujian otomatis berhasil tanpa kegagalan.

Pengujian penggunaan melalui Google Chrome juga menunjukkan bahwa halaman peminjaman, formulir, validasi input, penambahan data, integrasi API, dan pemilihan dokumen dapat digunakan sesuai skenario yang diuji.

Pengujian ini belum mencakup seluruh kondisi penggunaan aplikasi. Pengujian edit dan hapus data, kegagalan koneksi API, serta pengujian pada perangkat dan browser lain masih perlu dilakukan.
