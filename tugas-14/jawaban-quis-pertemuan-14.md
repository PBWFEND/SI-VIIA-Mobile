# Jawaban Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 14  
**CPMK:** CPMK-5

### 1. Integrasi Fitur

Integrasi fitur memerlukan satu model data bersama agar seluruh halaman menggunakan struktur dan format data yang sama. Dengan begitu, data yang ditampilkan, ditambahkan, diubah, atau dihapus pada satu halaman dapat digunakan oleh halaman lainnya secara konsisten.

Apabila setiap halaman memiliki model sendiri, dapat terjadi perbedaan nama atribut, format data, dan status. Akibatnya, data sulit disinkronkan, terjadi duplikasi, dan perubahan pada satu halaman belum tentu terlihat pada halaman lainnya.

Contohnya, halaman Beranda dan halaman Surat API menggunakan model `SuratMasuk` yang sama agar perubahan status surat dapat ditampilkan secara konsisten.

### 2. Sumber Data

Satu sumber data (*single source of truth*) adalah konsep ketika data utama aplikasi dikelola melalui satu tempat sehingga seluruh halaman menggunakan data yang sama.

Hubungan antara service, state halaman, dan widget adalah:
- Service bertugas mengambil, mengirim, atau mengelola data dari sumber tertentu, seperti API atau repository.
- State halaman menyimpan dan mengatur kondisi data yang digunakan halaman.
- Widget menampilkan data dan perubahan kondisi kepada pengguna.

Contohnya, `SuratRepository` menyimpan data surat. Halaman mengambil data dari repository, kemudian widget menampilkan daftar surat berdasarkan data tersebut.

### 3. Tata Letak Responsif

`LayoutBuilder` lebih tepat digunakan ketika tata letak perlu menyesuaikan ruang yang tersedia pada widget atau bagian tertentu dari halaman. Sementara itu, `MediaQuery.sizeOf` lebih tepat digunakan ketika penyesuaian didasarkan pada ukuran keseluruhan layar perangkat.

Contohnya, pada halaman daftar dan detail, `LayoutBuilder` dapat digunakan untuk menampilkan daftar dan detail secara berdampingan ketika ruang cukup luas. Jika ruang sempit seperti pada layar ponsel, daftar dan detail dapat ditampilkan secara vertikal atau menggunakan navigasi halaman terpisah.

Dengan demikian, tampilan dapat menyesuaikan ukuran ruang tanpa menyebabkan konten terpotong.

### 4. Keadaan Antarmuka

Keadaan memuat (*loading*), kosong (*empty*), dan gagal (*error*) perlu dibedakan karena masing-masing menunjukkan kondisi aplikasi yang berbeda.

- Loading: Data sedang diproses atau diambil dari sumber data, sehingga aplikasi menampilkan indikator pemuatan.
- Empty: Proses berhasil, tetapi belum ada data yang tersedia, sehingga aplikasi menampilkan pesan seperti "Belum ada surat masuk".
- Error: Proses gagal karena masalah jaringan atau server, sehingga aplikasi menampilkan pesan kesalahan dan tombol coba lagi.

Jika ketiganya ditampilkan dengan pesan yang sama, pengguna akan kesulitan memahami kondisi aplikasi dan tidak mengetahui tindakan yang harus dilakukan.

### 5. Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile adalah:

1. **Ukuran area sentuh:** Target praktis minimal 48 × 48 dp agar tombol mudah ditekan. Penerapannya dengan mengatur ukuran tombol dan area interaksinya.
2. **Kontras warna:** Rasio kontras teks normal minimal 4,5:1 agar tulisan mudah dibaca. Penerapannya dengan memilih kombinasi warna teks dan latar belakang yang memiliki kontras cukup.
3. **Label aksesibilitas:** Setiap tombol atau ikon interaktif perlu memiliki keterangan yang jelas agar dapat dikenali oleh pembaca layar. Penerapannya dapat menggunakan `Semantics` atau `tooltip` pada widget yang sesuai.

Pemeriksaan tersebut membantu aplikasi lebih mudah digunakan oleh berbagai pengguna.

### 6. Candidate Release

Catatan rilis (*release notes*) candidate release umumnya mencakup:
1. Nomor versi aplikasi, misalnya `1.0.0-rc.1`.
2. Daftar fitur baru atau perubahan.
3. Perbaikan bug.
4. Batasan atau masalah yang masih diketahui.
5. Hasil pengujian.
6. Petunjuk instalasi dan menjalankan aplikasi.

Versi bertanda `rc` (*release candidate*) merupakan versi calon rilis final yang dianggap sudah cukup stabil, tetapi masih membutuhkan pengujian lebih lanjut.

Versi tersebut perlu dicatat dan diuji oleh pihak lain untuk menemukan bug, memastikan fitur berjalan sesuai kebutuhan, serta memeriksa kompatibilitas dan pengalaman pengguna. Jika tidak ditemukan masalah penting, versi tersebut dapat ditetapkan sebagai versi final.