# Dokumentasi Penggunaan Aplikasi SIAngkut

## 1. Ringkasan Aplikasi

SIAngkut merupakan aplikasi informasi pengangkutan sampah yang membantu warga melihat jadwal pengangkutan dan menyampaikan laporan apabila terdapat kendala dalam proses pengangkutan sampah.

Fitur utama:
- Melihat jadwal pengangkutan sampah.
- Melihat detail jadwal pengangkutan.
- Mengisi dan mengirim laporan pengangkutan.
- Melakukan validasi pada formulir laporan.
- Memilih foto sebagai lampiran laporan.

## 2. Kebutuhan Sistem

Perangkat dan perangkat lunak yang digunakan:
- Sistem operasi: Windows 64-bit.
- Flutter: 3.26.0-0.1.pre (beta).
- Dart: 3.6.0-216.1.beta.
- Browser: Google Chrome.
- Package utama: image_picker 1.1.2.

## 3. Cara Menjalankan Aplikasi

Buka terminal pada folder project, kemudian jalankan:

```bash
flutter pub get
flutter run -d chrome
```

Aplikasi akan dijalankan melalui browser Google Chrome.

Kedua perintah tersebut telah dijalankan pada proses pengerjaan dan pengujian project.

## 4. Alur Penggunaan

### A. Melihat Halaman Utama
1. Jalankan aplikasi SIAngkut.
2. Halaman utama menampilkan informasi dan jadwal pengangkutan sampah.
3. Pilih salah satu jadwal untuk melihat informasi lebih lanjut.

### B. Melihat Detail Jadwal
1. Pilih jadwal pengangkutan pada halaman utama.
2. Aplikasi menampilkan detail jadwal yang dipilih.

### C. Membuat Laporan
1. Tekan tombol **Buat Laporan Pengangkutan**.
2. Isi nama pelapor.
3. Isi alamat.
4. Isi keterangan laporan.
5. Pilih foto apabila diperlukan.
6. Tekan tombol kirim laporan.
7. Aplikasi menampilkan pesan keberhasilan apabila data valid.

### D. Validasi Formulir
Apabila kolom wajib belum diisi atau isian tidak memenuhi ketentuan, aplikasi menampilkan pesan validasi dan laporan tidak dikirim.

## 5. Data Pengujian

Contoh data yang digunakan saat pengujian:

| Kolom | Data |
|---|---|
| Nama | Clara Desmiati |
| Alamat | Tanggulun, Cimalaka |
| Keterangan | Sampah belum diangkut sesuai jadwal |
| Foto | Tidak dilampirkan |

Data tersebut digunakan sebagai data uji, bukan kredensial akun.

## 6. Konfigurasi Aplikasi

Aplikasi menggunakan konfigurasi Flutter dan package yang tercantum pada file `pubspec.yaml`.

Tidak diperlukan API key atau konfigurasi akun eksternal untuk menjalankan fitur yang diuji.

## 7. Keterbatasan Aplikasi

- Data laporan disimpan sementara di memori aplikasi selama aplikasi berjalan.
- Data laporan belum menggunakan database permanen.
- Data dapat hilang ketika aplikasi dimulai ulang.
- Pengujian pemilihan foto secara manual belum dicatat sebagai pengujian berhasil.

## 8. Pemecahan Masalah

| Kendala | Penanganan |
|---|---|
| Package belum tersedia | Jalankan `flutter pub get`. |
| Aplikasi tidak berjalan | Periksa instalasi Flutter dan jalankan kembali melalui terminal. |
| Form tidak dapat dikirim | Periksa kembali kolom wajib dan pesan validasi. |
| Browser tidak terbuka | Pastikan Google Chrome tersedia dan jalankan `flutter run -d chrome`. |

## 9. Versi Dokumentasi

Dokumentasi ini disusun pada 21 Desember 2026 untuk memenuhi Tugas 15 mata kuliah Pemrograman Aplikasi Bergerak.

## 10. Checklist Penggunaan

- [x] Aplikasi berhasil dijalankan di Chrome.
- [x] Halaman utama dapat ditampilkan.
- [x] Detail jadwal dapat dibuka.
- [x] Form laporan dapat ditampilkan.
- [x] Validasi formulir berhasil diperiksa.
- [x] Pengiriman laporan dengan data valid berhasil diperiksa.
- [ ] Pemilihan foto diuji secara manual.
