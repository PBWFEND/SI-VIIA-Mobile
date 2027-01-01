# UAS 16 — Project Akhir Individu

## Identitas Mahasiswa

| Informasi | Keterangan |
|---|---|
| Nama | Dede Dian Permana |
| NIM | 230660221010 |
| Kelas | SI-VIIA |
| Mata Kuliah | Pemrograman Aplikasi Bergerak |
| Nama Project | SiRuang Kampus |
| Fungsi | Sistem Informasi Peminjaman Ruang Kelas |
| Versi Aplikasi | 1.0.0+1 |

## 1. Deskripsi Project

SiRuang Kampus merupakan aplikasi Flutter untuk membantu pengelolaan data peminjaman ruang kelas. Aplikasi dikembangkan sebagai project akhir individu dengan melanjutkan pengembangan dari Tugas 1 sampai Tugas 15.

Aplikasi memiliki menu Peminjaman untuk mengelola data peminjaman secara lokal dan menu Data API untuk menampilkan data dari layanan REST API JSONPlaceholder. Aplikasi juga menyediakan validasi formulir dan fitur pemilihan dokumen pendukung.

## 2. Struktur Berkas

UAS-16/
- README.md
- final-app/
- laporan-project.md
- bukti-pengujian/

Folder `final-app/` berisi source project Flutter lengkap beserta konfigurasi platform, dependency, dan file pengujian otomatis.

Folder `bukti-pengujian/` berisi tangkapan layar hasil pengujian final.

## 3. Prasyarat

| Komponen | Versi/Keterangan |
|---|---|
| Sistem operasi pengembangan | Windows 10/11 |
| Flutter SDK | 3.47.4 |
| Dart SDK | 3.13.3 |
| Google Chrome | Digunakan untuk pengujian aplikasi web |
| Git | Untuk mengambil repository |
| Koneksi internet | Diperlukan untuk mengunduh dependency dan mengakses REST API |

## 4. Dependency

| Package | Versi pada pubspec.yaml | Fungsi |
|---|---|---|
| http | ^1.6.0 | Komunikasi HTTP dengan REST API |
| file_picker | ^13.4.1 | Memilih dokumen dari perangkat |
| cupertino_icons | ^1.0.8 | Ikon aplikasi |
| flutter_test | SDK Flutter | Pengujian otomatis |
| flutter_lints | ^6.0.0 | Pemeriksaan kualitas kode |

Versi dependency yang terkunci tercatat di `final-app/pubspec.lock`.

## 5. Cara Menjalankan Aplikasi

Buka terminal pada root repository, kemudian jalankan:

`cd UAS-16/final-app`

Jalankan perintah berikut secara berurutan:

`flutter pub get`

`flutter analyze`

`flutter test`

`flutter run -d chrome`

Untuk menjalankan aplikasi pada perangkat Android:

`flutter devices`

`flutter run -d <id-perangkat>`

Untuk membuat APK release:

`flutter build apk --release`

## 6. Fitur Utama

1. Pengelolaan Peminjaman: menambahkan, menampilkan, mengubah, dan menghapus data peminjaman.
2. Validasi Formulir: memeriksa nama ruangan, kategori, tanggal, waktu, dan tujuan peminjaman.
3. Navigasi Aplikasi: berpindah antara menu Peminjaman dan Data API.
4. Integrasi REST API: mengambil dan mengolah data dari JSONPlaceholder melalui endpoint `/users` dan `/posts`.
5. Penanganan Kondisi API: menampilkan loading, kondisi data kosong, pesan error, dan tombol coba lagi atau refresh.
6. File Picker: memilih dokumen PDF, DOC, atau DOCX dengan batas ukuran maksimal 5 MB.
7. Pengujian Regresi: memeriksa penanganan kegagalan pemilihan dokumen agar data lampiran lama tidak tetap ditampilkan.

## 7. Hasil Pengujian Final

Pengujian pada project final menghasilkan:

- `flutter pub get`: Berhasil.
- `flutter analyze`: No issues found!
- `flutter test`: 21 test berhasil.
- Pengujian penggunaan: Tambah, edit, hapus, validasi, integrasi API, File Picker, dan penanganan koneksi API telah dilakukan melalui Google Chrome.

Bukti pengujian tersedia dalam folder `bukti-pengujian/`.

## 8. Batasan Project

1. Data CRUD peminjaman masih menggunakan penyimpanan dalam memori aplikasi dan belum menggunakan database permanen.
2. JSONPlaceholder merupakan API demonstrasi, bukan backend produksi SiRuang Kampus.
3. Belum tersedia autentikasi dan pengaturan hak akses mahasiswa maupun petugas.
4. Pemeriksaan benturan jadwal dan ketersediaan ruang belum terintegrasi secara khusus.
5. File Picker digunakan untuk memilih dokumen dan menampilkan informasinya, belum mengunggah dokumen secara permanen ke server.
6. Pengujian final penggunaan dilakukan melalui Google Chrome. Platform lain belum seluruhnya diuji ulang pada tahap UAS.

## 9. Versi Final

| Informasi | Nilai |
|---|---|
| Versi aplikasi | 1.0.0+1 |
| Flutter SDK | 3.47.4 |
| Dart SDK | 3.13.3 |
| Tanggal finalisasi dan pengujian | 1 Januari 2027 |

## 10. Pernyataan Penggunaan AI

ChatGPT digunakan sebagai alat bantu dalam memahami instruksi tugas, mendiskusikan rancangan dan perbaikan kode, menyusun dokumentasi, serta membantu pemecahan masalah teknis dan skenario pengujian.

Penggunaan AI tidak menggantikan proses pengerjaan dan pemeriksaan project. Kode, perubahan, hasil pengujian, dan bukti akhir diperiksa serta diverifikasi oleh mahasiswa berdasarkan project yang dijalankan.
