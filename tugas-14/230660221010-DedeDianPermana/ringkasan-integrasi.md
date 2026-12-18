
# Ringkasan Integrasi Project SiRuang Kampus

**Nama:** Dede Dian Permana
**NIM:** 230660221010
**Kelas:** SI-VIIA
**Mata Kuliah:** Pemrograman Aplikasi Bergerak
**Tugas:** 14 — Integrasi Project dan Candidate Release

## 1. Gambaran Umum Integrasi

SiRuang Kampus merupakan aplikasi berbasis Flutter yang dikembangkan untuk mendukung proses peminjaman ruang kelas di lingkungan kampus.

Pada Tugas 14, fitur-fitur dari tugas sebelumnya diintegrasikan ke dalam satu aplikasi utama. Integrasi mencakup CRUD peminjaman, validasi input, pemilihan dokumen menggunakan File Picker, serta integrasi data melalui REST API.

Halaman utama menggunakan navigasi bawah dengan dua menu, yaitu Peminjaman dan Data API. Navigasi menggunakan IndexedStack untuk mempertahankan keadaan halaman ketika pengguna berpindah menu.

## 2. Ringkasan Alur Integrasi

| Nama Alur | Halaman | Model Data | Status | Fitur Terintegrasi | Keterbatasan |
|---|---|---|---|---|---|
| Pengelolaan peminjaman | HalamanUtama → DaftarPeminjamanPage → Form tambah/edit | Peminjaman | Berhasil diuji | CRUD, validasi input, File Picker | Data masih disimpan sementara di memori aplikasi. |
| Pemilihan lampiran | Form Peminjaman → FileService | FileTerpilih | Berhasil diuji | Pemilihan PDF, DOC, DOCX maksimal 5 MB | Isi dokumen belum disimpan secara permanen. |
| Integrasi data API | HalamanUtama → HalamanIntegrasi → IntegrasiService | DataUser dan DataPengajuan | Berhasil diuji | REST API, penggabungan data pengguna dan pengajuan, Refresh | Menggunakan JSONPlaceholder sebagai API demonstrasi. |

## 3. Diagram Alur Integrasi

```text
                 SI RUANG KAMPUS
                        |
                   HalamanUtama
                        |
             Navigasi Bawah (Menu)
                 /             \
                /               \
         Peminjaman             Data API
              |                    |
     DaftarPeminjamanPage    HalamanIntegrasi
              |                    |
       Tambah / Edit          IntegrasiService
              |                    |
       Validasi Input          REST API
              |                    |
         FileService         DataUser + DataPengajuan
              |
       Pilih Lampiran
              |
       Simpan Peminjaman
              |
        Daftar Data CRUD
```

## 4. Integrasi Data dan Penggunaan ID

Fitur peminjaman menggunakan model Peminjaman dengan atribut ID, nama ruangan, kategori, tanggal, waktu, tujuan, status, nama dokumen, dan ukuran dokumen.

Setiap data peminjaman memiliki ID sebagai identitas. Data peminjaman baru memperoleh ID berdasarkan waktu dalam mikrodetik.

Ketika pengguna memilih fitur Edit, objek Peminjaman diteruskan melalui fungsi tampilkanForm(data: data). ID lama dipertahankan dan digunakan untuk mencari data yang akan diperbarui.

Pada fitur API, model DataPengajuan memiliki atribut ID dan userId. Nilai userId digunakan untuk menghubungkan data pengajuan dengan data pengguna melalui IntegrasiService.

Aplikasi belum mempunyai halaman detail peminjaman tersendiri. Informasi peminjaman ditampilkan pada daftar dan diteruskan ke form ketika pengguna melakukan perubahan.

## 5. Fitur yang Berhasil Diintegrasikan

### A. CRUD Peminjaman

Pengguna dapat menambahkan, melihat, mengubah, dan menghapus data peminjaman. Data baru mendapatkan status awal Menunggu, sedangkan status data yang diedit tetap dipertahankan.

### B. Validasi Input

Form peminjaman memiliki validasi nama ruangan, kategori, tanggal, waktu, dan tujuan. Data yang tidak memenuhi ketentuan ditolak sebelum disimpan.

### C. File Picker

Pengguna dapat memilih dokumen PDF, DOC, atau DOCX dengan ukuran maksimal 5 MB. Nama dan ukuran dokumen ditampilkan pada form. Lampiran sebelumnya juga tetap ditampilkan ketika form Edit dibuka.

### D. Integrasi REST API

Aplikasi mengambil data pengguna dan pengajuan dari JSONPlaceholder. Data ditampilkan melalui menu Data API dan dapat dimuat ulang menggunakan tombol Refresh.

## 6. Hasil Pengujian Integrasi

Pengujian dilakukan melalui Google Chrome dan perangkat Android Realme 5 Pro dengan Android 11.

Hasil pengujian yang diperoleh:

- Navigasi menu Peminjaman dan Data API berhasil digunakan.
- Penambahan data peminjaman berhasil.
- Validasi input berhasil menolak data yang tidak valid.
- Pemilihan lampiran berhasil dilakukan.
- Perubahan data melalui fitur Edit berhasil disimpan.
- Lampiran tetap ditampilkan ketika data diedit.
- Penghapusan data berhasil dilakukan.
- Data API berhasil dimuat dan diperbarui melalui tombol Refresh.
- Pengujian otomatis menghasilkan 20 test lulus.
- Flutter analyze menghasilkan No issues found.
- APK release berhasil dibuat dan dipasang pada Realme 5 Pro.
- Pengujian alur peminjaman dan API pada perangkat Android berhasil dilakukan.
- Pengujian tampilan dilakukan pada ukuran layar 400 px dan 900 px.

## 7. Keterbatasan Integrasi

Beberapa keterbatasan aplikasi yang masih ada:

1. Data CRUD peminjaman masih dikelola di dalam memori aplikasi dan belum menggunakan database permanen.
2. File Picker baru menyimpan informasi nama dan ukuran dokumen pada data peminjaman. Isi dokumen belum diunggah ke server atau disimpan secara permanen.
3. REST API menggunakan JSONPlaceholder sebagai sumber data demonstrasi, bukan backend peminjaman kampus yang sebenarnya.
4. Aplikasi belum mempunyai autentikasi pengguna dan pengelolaan hak akses petugas maupun mahasiswa.

## 8. Kesimpulan

Integrasi Tugas 14 berhasil menyatukan fitur pengelolaan peminjaman, validasi input, pemilihan lampiran, dan integrasi REST API dalam satu aplikasi SiRuang Kampus.

Aplikasi telah berhasil dianalisis, diuji menggunakan 20 pengujian otomatis, dibangun menjadi APK release, serta dipasang dan diuji pada perangkat Android Realme 5 Pro.

Hasil integrasi ini merupakan kandidat rilis aplikasi dengan beberapa keterbatasan yang masih dapat dikembangkan, terutama pada penyimpanan permanen, backend peminjaman, dan pengelolaan akun pengguna.
