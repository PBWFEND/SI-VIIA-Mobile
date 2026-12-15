# HASIL PENGUJIAN APLIKASI

## 1. Tujuan Pengujian

Pengujian dilakukan untuk mengetahui respons aplikasi dalam proses pengambilan dan pengolahan data dari REST API. Pengujian mencakup kondisi pemuatan data (loading), penanganan kegagalan akibat timeout, keberhasilan menampilkan data, serta fungsi refresh untuk memuat ulang data.

## 2. Lingkungan Pengujian

| Komponen | Keterangan |
|---|---|
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Browser | Google Chrome |
| Platform Pengujian | Web |
| Project | UAS-16/final-app |

## 3. Hasil Pengujian Fungsional

Pengujian fungsional dilakukan dengan menjalankan aplikasi melalui browser Google Chrome. Hasil pengujian disajikan pada tabel berikut.

| No. | Skenario Pengujian | Hasil Pengamatan | Bukti |
|---|---|---|---|
| 1 | Memuat data ketika terjadi timeout | Aplikasi menampilkan pesan Gagal Memuat Data dan informasi TimeoutException setelah batas waktu 15 detik. | screenshot-error.png |
| 2 | Menampilkan indikator loading | Indikator loading tampil ketika aplikasi sedang mengambil data dari REST API. | screenshot-loading.png |
| 3 | Memuat data dengan berhasil | Aplikasi berhasil menampilkan daftar data pengajuan beserta nama pengguna, ID pengguna, judul, dan deskripsi. | screenshot-sukses.png |
| 4 | Menggunakan tombol refresh | Aplikasi berhasil melakukan pemuatan ulang dan menampilkan kembali data dari REST API setelah tombol refresh ditekan. | screenshot-sukses.png |

## 4. Pengujian Otomatis

Pengujian otomatis dilakukan menggunakan perintah berikut:

```bash
flutter test
```

Hasil pengujian:

```text
00:18 +4: All tests passed!
```

Berdasarkan hasil tersebut, seluruh empat pengujian otomatis berhasil dilewati tanpa ditemukan kegagalan.

## 5. Pemeriksaan Kode

Pemeriksaan kode dilakukan menggunakan perintah:

```bash
flutter analyze
```

Hasil pemeriksaan:

```text
No issues found!
```

Hasil tersebut menunjukkan bahwa Flutter Analyzer tidak menemukan masalah pada kode aplikasi.

## 6. Kesimpulan Pengujian

Berdasarkan pengujian yang telah dilakukan, aplikasi dapat menjalankan proses pemuatan data dari REST API, menampilkan indikator loading, serta menangani kegagalan permintaan data akibat timeout. Aplikasi juga berhasil menampilkan data pengguna dan data pengajuan yang telah digabungkan berdasarkan userId.

Selain itu, fungsi refresh berhasil digunakan untuk memuat ulang data. Hasil pengujian otomatis menunjukkan bahwa seluruh empat pengujian berhasil dilewati, sedangkan pemeriksaan kode menggunakan Flutter Analyzer tidak menemukan masalah.

Dengan demikian, fitur utama aplikasi telah berhasil diuji sesuai dengan skenario pengujian yang telah ditentukan.