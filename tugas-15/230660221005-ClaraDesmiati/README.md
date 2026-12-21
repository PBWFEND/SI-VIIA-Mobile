# Tugas 15 — Dokumentasi dan Pengujian Project SIAngkut

## Identitas Mahasiswa

| Keterangan | Data |
|---|---|
| Nama | Clara Desmiati |
| NIM | 230660221005 |
| Kelas | SI-VIIA |
| Mata Kuliah | Pemrograman Aplikasi Bergerak |
| Nama Project | SIAngkut |

## Deskripsi Project

SIAngkut merupakan aplikasi informasi pengangkutan sampah yang membantu warga melihat jadwal pengangkutan dan menyampaikan laporan apabila terjadi kendala dalam proses pengangkutan sampah.

Tugas 15 berfokus pada dokumentasi penggunaan, pemetaan kebutuhan, pengujian aplikasi, pencatatan bukti pengujian, dan tindak lanjut pengembangan project dari Tugas 1–14.

## Daftar Berkas

| No. | Berkas | Keterangan |
|---|---|---|
| 1 | `README.md` | Informasi umum tugas dan project. |
| 2 | `dokumentasi-penggunaan.md` | Panduan penggunaan aplikasi. |
| 3 | `pemetaan-kebutuhan.md` | Pemetaan kebutuhan dengan fitur aplikasi. |
| 4 | `catatan-pengujian.md` | Skenario dan hasil pengujian. |
| 5 | `bukti-pengujian/` | Screenshot dan log hasil pengujian. |
| 6 | `tindak-lanjut.md` | Daftar temuan dan rencana perbaikan. |
| 7 | `refleksi.md` | Refleksi pengerjaan tugas. |

## Teknologi yang Digunakan

- Flutter 3.26.0-0.1.pre (beta).
- Dart 3.6.0-216.1.beta.
- Google Chrome.
- Package `image_picker`.
- Visual Studio Code.

## Hasil Pengujian

| Pemeriksaan | Hasil |
|---|---|
| `flutter pub get` | Berhasil |
| `flutter analyze` | No issues found |
| `flutter test` | 11 tests passed |
| `flutter run -d chrome` | Aplikasi berhasil dijalankan |

Pengujian manual juga dilakukan pada halaman utama, form laporan, validasi form kosong, pengiriman laporan valid, dan detail jadwal.

## Cara Menjalankan Project

Buka folder project aplikasi SIAngkut, kemudian jalankan:

```bash
flutter pub get
flutter run -d chrome
```

## Keterbatasan Project

Penyimpanan laporan masih menggunakan memori aplikasi dan belum menggunakan database permanen. Pengujian manual pemilihan foto dan pengujian pada perangkat Android juga belum dilakukan.

## Pernyataan Penggunaan AI

Dalam pengerjaan Tugas 15, ChatGPT digunakan sebagai alat bantu untuk menyusun dokumentasi, membantu memahami hasil pengujian, memperbaiki kesalahan pada pengujian widget, dan menyusun skenario pengujian. Seluruh proses pengujian dijalankan dan hasilnya diperiksa berdasarkan aplikasi yang dikerjakan.

## Penutup

Dokumentasi ini dibuat sebagai catatan penggunaan, pemetaan kebutuhan, hasil pengujian, dan evaluasi aplikasi SIAngkut sebagai bagian dari penyelesaian Tugas 15 mata kuliah Pemrograman Aplikasi Bergerak.
