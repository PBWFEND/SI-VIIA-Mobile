# Tugas 13 — Test Case dan Bug Fixes

## Identitas

- **Nama:** Lala Jalaliah
- **NIM:** 230660221019
- **Kelas:** SI-VIIA

## Deskripsi

Tugas ini berisi pengujian pada Aplikasi Pengelolaan Surat Masuk UKM menggunakan Flutter Widget Test dan pengujian manual melalui browser Google Chrome.

Pengujian dilakukan untuk memeriksa tampilan aplikasi, validasi input, pengelolaan surat, hak akses pengguna, serta fitur dokumentasi foto.

## Isi Folder

- `test-case.md` — Dokumentasi skenario dan hasil pengujian.
- `bug-report.md` — Dokumentasi masalah yang ditemukan selama pengujian dan langkah perbaikannya.
- `test/` — Berisi file pengujian otomatis.
- `README.md` — Dokumentasi pengerjaan dan hasil pengujian.
- `refleksi.md` — Refleksi pengerjaan dan deklarasi penggunaan AI.

## Hasil Pengujian Otomatis

Pengujian otomatis dilakukan menggunakan Flutter Widget Test dengan hasil:

- Jumlah widget test: 5.
- Berhasil: 5.
- Gagal: 0.
- Status: All tests passed!

Perintah pengujian dijalankan dari folder `aplikasi_surat_ukm`:

```powershell
flutter test ..\tugas-13\test
```

## Hasil Analisis Statis

Analisis kode dilakukan menggunakan perintah:

```powershell
flutter analyze
```

Hasil:

```text
No issues found!
```

Hasil tersebut menunjukkan bahwa Flutter Analyze tidak menemukan masalah pada kode yang diperiksa.

## Hasil Pengujian Manual

Pengujian manual melalui Google Chrome menunjukkan hasil berikut:

- Penambahan, pencarian, pengeditan, dan penghapusan surat berhasil diuji.
- Hak akses Pengurus dan Sekretaris berjalan sesuai ketentuan aplikasi.
- Perubahan status pemeriksaan surat berhasil dilakukan oleh Sekretaris.
- Validasi judul maksimal 100 karakter berjalan sesuai harapan.
- Kondisi daftar surat kosong ditampilkan dengan benar.
- File uji berukuran 6 MB ditolak dengan pesan kesalahan.
- Foto berukuran di bawah 5 MB berhasil disimpan dan ditampilkan pada halaman detail surat.
- Pembatalan pemilihan foto tidak menyebabkan aplikasi mengalami crash.

## Masalah Pengujian dan Perbaikan

Pada pengujian otomatis TC-05, test awalnya gagal menemukan surat yang baru ditambahkan. Hal tersebut terjadi karena `ListView.builder` membangun item secara dinamis sesuai kebutuhan area tampilan.

Masalah diperbaiki dengan menambahkan langkah scroll pada kode pengujian sebelum memeriksa keberadaan surat baru.

Perbaikan dilakukan pada kode pengujian otomatis, bukan pada fitur aplikasi. Setelah perbaikan, seluruh lima widget test berhasil dijalankan.

Dokumentasi masalah dan perbaikan dapat dilihat pada file `bug-report.md`.

## Catatan Pengujian

Pengujian penolakan izin kamera (TC-08) belum dilakukan pada perangkat yang menampilkan permintaan izin kamera. Saat diuji melalui Google Chrome, aplikasi langsung membuka File Explorer sehingga skenario penolakan izin kamera belum dapat diperiksa.

Dengan demikian, hasil pengujian TC-08 tetap dicatat sebagai belum diuji.