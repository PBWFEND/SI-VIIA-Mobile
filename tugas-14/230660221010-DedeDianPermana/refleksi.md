# Refleksi Tugas 14 — Integrasi Project dan Candidate Release

**Nama:** Dede Dian Permana
**NIM:** 230660221010
**Kelas:** SI-VIIA
**Mata Kuliah:** Pemrograman Aplikasi Bergerak

## 1. Pengalaman Pengerjaan

Pada Tugas 14, saya mengintegrasikan fitur-fitur yang telah dikembangkan pada tugas sebelumnya ke dalam satu aplikasi SiRuang Kampus.

Fitur yang diintegrasikan meliputi pengelolaan data peminjaman, validasi input, pemilihan lampiran menggunakan File Picker, dan pengambilan data melalui REST API.

Selama proses integrasi, saya belajar bahwa setiap fitur yang sebelumnya dibuat secara terpisah perlu disesuaikan agar dapat digunakan bersama dalam satu aplikasi. Saya juga memahami pentingnya menjaga struktur kode dan penggunaan model data agar integrasi lebih terarah.

## 2. Kendala yang Dihadapi

Beberapa kendala yang saya temui selama pengerjaan adalah:

1. Halaman CRUD dan halaman integrasi API sebelumnya masih memiliki entry point masing-masing sehingga perlu dibuat navigasi utama.
2. Fitur File Picker perlu dihubungkan langsung ke form peminjaman agar pengguna dapat memilih lampiran ketika mengajukan peminjaman.
3. Proses build APK sempat gagal karena NDK Android belum terpasang.
4. Setelah NDK dipasang, muncul kendala kompilasi Kotlin akibat masalah incremental cache pada plugin File Picker.
5. Data API pada Android awalnya gagal dimuat karena izin akses internet belum ditambahkan pada AndroidManifest.xml.

## 3. Solusi yang Dilakukan

Untuk mengatasi kendala tersebut, saya melakukan beberapa perbaikan:

1. Membuat halaman utama dengan NavigationBar untuk mengakses menu Peminjaman dan Data API.
2. Menghubungkan File Picker dengan form tambah dan edit peminjaman.
3. Memasang NDK versi 28.2.13676358 melalui Android Studio SDK Manager.
4. Menonaktifkan kompilasi incremental Kotlin dan membersihkan hasil build lama.
5. Mengaktifkan Developer Mode pada Windows agar Flutter dapat menggunakan symlink plugin.
6. Menambahkan izin INTERNET pada AndroidManifest.xml.
7. Mengubah nama aplikasi Android menjadi SiRuang Kampus.

Setelah perbaikan dilakukan, APK berhasil dibangun dan dipasang pada perangkat Realme 5 Pro.

## 4. Pembelajaran yang Diperoleh

Dari pengerjaan Tugas 14, saya memperoleh beberapa pembelajaran:

- Memahami cara mengintegrasikan beberapa halaman Flutter ke dalam satu aplikasi.
- Memahami penggunaan NavigationBar dan IndexedStack untuk navigasi.
- Memahami penggabungan fitur CRUD, validasi input, dan File Picker.
- Memahami penggunaan model data dan ID untuk mempertahankan identitas data ketika diedit.
- Memahami proses pengambilan data REST API dan penanganan kondisi loading, empty, serta error.
- Memahami tahapan build APK release dan instalasi aplikasi pada perangkat Android.
- Memahami bahwa pengujian aplikasi perlu dilakukan pada browser dan perangkat fisik.

## 5. Evaluasi dan Pengembangan Selanjutnya

Walaupun fitur utama sudah berhasil diintegrasikan dan diuji, aplikasi masih memiliki keterbatasan.

Data peminjaman masih disimpan sementara di dalam memori aplikasi. Isi dokumen lampiran juga belum disimpan secara permanen. Selain itu, JSONPlaceholder masih digunakan sebagai API demonstrasi dan belum menjadi backend sistem peminjaman kampus yang sebenarnya.

Pengembangan selanjutnya dapat difokuskan pada penggunaan database permanen, pembuatan backend, penyimpanan dokumen, serta autentikasi dan pembagian hak akses pengguna.

## 6. Kesimpulan

Pengerjaan Tugas 14 memberikan pengalaman dalam menggabungkan fitur-fitur aplikasi yang telah dibuat pada tugas sebelumnya menjadi satu aplikasi yang lebih terintegrasi.

Melalui proses pengembangan dan pengujian, saya menjadi lebih memahami tahapan integrasi, pemecahan masalah, pengujian, dan persiapan aplikasi menjadi kandidat rilis.

Saya menyadari bahwa sebuah aplikasi tidak hanya perlu memiliki fitur yang berjalan, tetapi juga perlu diuji, didokumentasikan, dan dievaluasi agar dapat dikembangkan lebih lanjut.
