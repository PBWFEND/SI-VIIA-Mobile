# Pemetaan Kebutuhan Aplikasi SIAngkut

## 1. Tujuan Pemetaan

Pemetaan kebutuhan dilakukan untuk menghubungkan kebutuhan utama aplikasi SIAngkut dengan fitur dan halaman yang telah dikembangkan. Pemetaan ini digunakan untuk memastikan bahwa fungsi aplikasi sesuai dengan tujuan project.

## 2. Pemetaan Kebutuhan dan Fitur

| No. | Kebutuhan | Fitur atau Halaman | Status | Keterangan |
|---|---|---|---|---|
| 1 | Warga membutuhkan informasi jadwal pengangkutan sampah. | Halaman utama | Terpenuhi | Menampilkan jadwal pengangkutan. |
| 2 | Warga membutuhkan informasi lebih lengkap tentang jadwal. | Halaman detail jadwal | Terpenuhi | Menampilkan informasi jadwal yang dipilih. |
| 3 | Warga membutuhkan fasilitas untuk menyampaikan kendala pengangkutan. | Form laporan | Terpenuhi | Warga dapat mengisi dan mengirim laporan. |
| 4 | Data laporan harus memenuhi ketentuan sebelum dikirim. | Validasi input | Terpenuhi | Memeriksa nama, alamat, dan keterangan. |
| 5 | Warga dapat melampirkan foto sebagai bukti laporan. | Fitur pemilihan foto | Tersedia | Menggunakan package image_picker. Pengujian manual pemilihan foto belum dilakukan pada Tugas 15. |
| 6 | Laporan yang dikirim dapat dikelola selama aplikasi berjalan. | LaporanService | Terpenuhi sebagian | Data disimpan sementara di memori, belum menggunakan database permanen. |

## 3. Gambaran Arsitektur Aplikasi

```text
Pengguna
   |
   v
SiAngkutApp
   |
   v
Halaman Utama
   |
   +----------------------+
   |                      |
   v                      v
Halaman Detail       Form Laporan
Jadwal                    |
                          v
                   Validasi Input
                          |
                          v
                    Foto Service
                          |
                          v
                    LaporanService
                    (Penyimpanan
                     sementara)
```

## 4. Keputusan Teknis

### A. Penggunaan Model Jadwal

- **Kebutuhan:** Data jadwal perlu memiliki struktur yang jelas.
- **Keputusan:** Menggunakan class `JadwalPengangkutan` dan enum `StatusPengangkutan`.
- **Alasan:** Data jadwal lebih terstruktur dan status pengangkutan memiliki pilihan yang konsisten.
- **Konsekuensi:** Data jadwal lebih mudah ditampilkan dan dikelola, tetapi perubahan data masih dilakukan melalui kode aplikasi.

### B. Penggunaan Service untuk Laporan

- **Kebutuhan:** Laporan yang dikirim perlu dikelola oleh aplikasi.
- **Keputusan:** Menggunakan class `LaporanService` sebagai pengelola data laporan.
- **Alasan:** Logika pengelolaan laporan dipisahkan dari tampilan formulir.
- **Konsekuensi:** Data laporan dapat digunakan selama aplikasi berjalan, tetapi belum tersimpan secara permanen setelah aplikasi ditutup atau dimulai ulang.

### C. Penggunaan Validasi Input

- **Kebutuhan:** Data laporan harus memenuhi ketentuan sebelum dikirim.
- **Keputusan:** Menggunakan class `ValidasiInput` untuk memeriksa nama, alamat, dan keterangan.
- **Alasan:** Mengurangi kemungkinan data kosong atau tidak sesuai ketentuan.
- **Konsekuensi:** Pengguna mendapatkan pesan validasi sebelum laporan diproses.

## 5. Kesimpulan

Secara umum, fitur utama SIAngkut telah mendukung kebutuhan informasi jadwal dan pelaporan pengangkutan sampah. Namun, penyimpanan laporan masih bersifat sementara sehingga pengembangan database permanen menjadi salah satu tindak lanjut project.
