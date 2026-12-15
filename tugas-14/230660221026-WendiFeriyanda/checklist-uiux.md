# Checklist UI/UX SI RAKUS — Tugas 14

Checklist ini merangkum penyempurnaan antarmuka yang diterapkan dan bukti pengujian yang tersedia.

## A. Konsistensi tampilan

- [x] Beranda dan halaman modul menggunakan tema Material 3 yang konsisten.
- [x] Gaya kartu, tombol, input, ikon, dan jarak antarelemen diselaraskan.
- [x] Tombol aksi menggunakan label yang menjelaskan fungsi, seperti Buka Katalog, Buka Integrasi, Buka Pemindai, dan Kirim Buku (POST).
- [x] Halaman katalog memberi keterangan bahwa data merupakan latihan REST API, bukan katalog resmi Libsys.
- [x] Halaman integrasi memberi keterangan bahwa data berasal dari API simulasi JSONPlaceholder.

## B. Status dan umpan balik antarmuka

- [x] Katalog menyediakan indikator/keadaan saat memuat data.
- [x] Katalog menyediakan tampilan error dan aksi mencoba kembali.
- [x] Katalog menyediakan tampilan ketika belum ada data.
- [x] Katalog menyediakan tampilan ketika pencarian tidak menemukan hasil.
- [x] Pengguna dapat melakukan refresh katalog.
- [x] Formulir POST memvalidasi input sebelum data dikirim.
- [x] Hasil pemindaian barcode ditampilkan dan pengguna dapat memilih untuk meneruskannya ke pencarian katalog.

## C. Responsivitas

- [x] Beranda menggunakan `LayoutBuilder` untuk menyesuaikan susunan kartu berdasarkan lebar layar.
- [x] Beranda diperiksa pada lebar sekitar 400 px (satu kolom) dan 900 px (dua kolom), berdasarkan konfirmasi pengguna serta screenshot yang dibagikan.
- [x] Halaman katalog disesuaikan agar susunan kartu berubah menurut lebar layar.
- [x] Pengguna mengonfirmasi responsivitas halaman katalog telah diperiksa; angka viewport khusus katalog tidak dicatat terpisah.
- [x] Dialog/formulir katalog dapat digulir dan menyesuaikan area layar.

## D. Pengujian pada HP Android fisik

- [x] Beranda SI RAKUS dapat dibuka.
- [x] Halaman katalog REST API dapat dibuka.
- [x] Halaman integrasi JSONPlaceholder dapat dibuka.
- [x] Halaman pemindai barcode dapat dibuka.
- [x] Kode `DEMO-RAKUS-BOOK-001` berhasil dipindai dan hasilnya ditampilkan.
- [x] APK Release berhasil dipasang pada HP Android.
- [x] Pengujian aplikasi pada HP fisik dilaporkan berhasil oleh pengguna.

## E. Validasi teknis

- [x] `flutter analyze` dijalankan: tidak ada error, terdapat dua info lint penamaan file.
- [x] `flutter test` dijalankan: 19 tes lulus.
- [x] APK Debug berhasil dibangun.
- [x] APK Release berhasil dibangun.

## F. Catatan bukti

- Screenshot barcode berhasil dipindai tersedia pada `bukti-build/screenshot-hp/09-barcode-berhasil-dipindai.jpg`.
- Screenshot katalog, formulir POST, integrasi data, dan beranda tersedia pada folder screenshot yang sama.
- Output terminal build Debug dan Release telah dibagikan selama pengerjaan. Simpan screenshot terminal dari komputer jika dosen meminta bukti visual terminal.
- Emulator pada laptop tidak digunakan sebagai perangkat pengujian fungsional akhir karena performanya tidak stabil pada RAM host sekitar 3,8 GB. Pengujian akhir dilakukan pada HP Android fisik.

Checklist [x] menunjukkan pekerjaan atau hasil yang telah dikonfirmasi selama pengerjaan. Jangan menambahkan klaim pengujian baru yang belum dilakukan.
