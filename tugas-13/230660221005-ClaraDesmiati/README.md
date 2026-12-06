# TUGAS 13 — Pengujian dan Debugging Aplikasi

## Identitas Mahasiswa

| Keterangan | Identitas |
|---|---|
| Nama | Clara Desmiati |
| NIM | 230660221005 |
| Kelas | SI-VIIA |
| Mata Kuliah | Pemrograman Aplikasi Bergerak |
| Nama Proyek | SIAngkut |

## 1. Deskripsi Proyek

Tugas 13 merupakan tahap pengujian dan debugging pada aplikasi **SIAngkut**, yaitu aplikasi sederhana untuk membantu proses pelaporan pengangkutan sampah.

Pengujian dilakukan untuk memastikan fitur aplikasi berjalan sesuai kebutuhan, terutama pada validasi data laporan, pemilihan foto bukti, serta proses pengiriman laporan. Selain itu, dilakukan identifikasi dan perbaikan bug agar aplikasi menjadi lebih baik dan mengurangi kesalahan saat digunakan.

## 2. Tujuan Pengujian

1. Memastikan setiap input laporan telah melalui proses validasi.
2. Memastikan aplikasi dapat menangani input kosong dan input yang tidak sesuai.
3. Memastikan fitur pemilihan foto dapat menangani kondisi berhasil maupun pembatalan.
4. Menemukan dan memperbaiki kesalahan pada aplikasi.
5. Memastikan perbaikan tidak menimbulkan masalah baru melalui pengujian ulang atau regression testing.

## 3. Fitur yang Diuji

- **Validasi nama pelapor:** Memeriksa input kosong, panjang minimal 3 karakter, dan maksimal 50 karakter.
- **Validasi alamat:** Memeriksa input kosong, panjang minimal 5 karakter, dan maksimal 120 karakter.
- **Validasi keterangan:** Memeriksa input kosong, panjang minimal 10 karakter, dan maksimal 500 karakter.
- **Pemilihan foto:** Menguji proses pemilihan foto bukti laporan dari galeri.
- **Pengiriman laporan:** Memastikan tombol pengiriman tidak dapat diproses berulang kali ketika proses sedang berlangsung.

## 4. Struktur Folder

```text
230660221005-ClaraDesmiati/
├── lib/
│   ├── main.dart
│   └── services/
│       ├── foto_service.dart
│       └── validasi_input.dart
├── test/
│   └── validasi_input_test.dart
├── test-case.md
├── bug-report.md
├── jawaban-quiz-pertemuan-13.md
├── pubspec.yaml
├── README.md
└── refleksi.md
```

## 5. Teknologi dan Tools

| Teknologi/Tools | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| Visual Studio Code | Editor kode program |
| Flutter Test | Menjalankan pengujian otomatis |
| Flutter Analyze | Memeriksa kualitas dan kesalahan kode |
| Git dan GitHub | Pengelolaan serta pengumpulan kode |
| ChatGPT (OpenAI) | Membantu memahami materi, menyusun skenario pengujian, dan proses debugging |

## 6. Cara Menjalankan Aplikasi

Pastikan Flutter SDK sudah terpasang. Buka terminal pada folder proyek, kemudian jalankan perintah berikut.

Mengunduh dependensi:

```bash
flutter pub get
```

Menjalankan aplikasi:

```bash
flutter run
```

## 7. Cara Menjalankan Pengujian

**A. Analisis kode**

```bash
flutter analyze
```

Hasil pengujian:

```text
No issues found!
```

**B. Pengujian otomatis**

```bash
flutter test
```

Hasil pengujian:

```text
00:18 +10: All tests passed!
```

Pengujian otomatis mencakup 10 unit test pada fungsi validasi nama, alamat, dan keterangan laporan, termasuk pengujian input valid, input kosong, serta batas minimal dan maksimal karakter.

## 8. Hasil Pengujian dan Debugging

Berdasarkan pengujian, ditemukan masalah pada tombol pengiriman laporan yang masih dapat ditekan berulang kali ketika proses pengiriman berlangsung.

Perbaikan dilakukan dengan menambahkan variabel status `_mengirimLaporan` untuk membatasi proses pengiriman. Selama proses berlangsung, tombol dinonaktifkan dan menampilkan indikator loading dengan tulisan "Mengirim...".

Setelah perbaikan, dilakukan pengujian ulang menggunakan `flutter analyze` dan `flutter test`. Hasilnya, Flutter Analyze menunjukkan tidak ditemukan masalah pada kode program dan seluruh 10 unit test berhasil dijalankan tanpa kegagalan.

Detail identifikasi bug dan perbaikannya terdapat pada file `bug-report.md`.

## 9. Batasan Pengujian

1. Pengujian otomatis difokuskan pada fungsi validasi input.
2. Fitur pemilihan foto memerlukan pengujian manual pada perangkat atau emulator yang mendukung akses galeri.
3. Aplikasi masih berupa implementasi sederhana dan belum menggunakan backend untuk menyimpan laporan ke server.
4. Hasil pengujian otomatis belum mencakup seluruh interaksi aplikasi secara menyeluruh.

## 10. Pernyataan Penggunaan AI

Dalam pengerjaan Tugas 13 menggunakan **ChatGPT dari OpenAI** sebagai alat bantu berbasis kecerdasan buatan (Artificial Intelligence/AI).

AI digunakan untuk:
1. Membantu memahami materi pengujian dan debugging aplikasi.
2. Membantu menyusun skenario test case berdasarkan fitur aplikasi.
3. Membantu mengidentifikasi kemungkinan penyebab bug.
4. Memberikan saran perbaikan kode dan penyusunan dokumentasi.
5. Membantu memahami proses pengujian ulang setelah perbaikan.

Seluruh kode, hasil pengujian, dan dokumentasi tetap diperiksa serta disesuaikan kembali oleh mahasiswa. AI digunakan sebagai alat bantu, bukan sebagai pengganti proses pengerjaan dan pemahaman mahasiswa.