# Catatan Pengujian Aplikasi SIAngkut

## 1. Informasi Pengujian

| Keterangan | Informasi |
|---|---|
| Nama Aplikasi | SIAngkut |
| Nama Pengembang | Clara Desmiati |
| NIM | 230660221005 |
| Kelas | SI-VIIA |
| Tanggal Pengujian | 21 Desember 2026 |
| Flutter | 3.26.0-0.1.pre (beta) |
| Dart | 3.6.0-216.1.beta |
| Sistem Operasi | Windows 64-bit |
| Target Pengujian | Google Chrome |

## 2. Hasil Pemeriksaan Project

| No. | Pemeriksaan | Hasil Aktual | Status |
|---|---|---|---|
| 1 | `flutter pub get` | Got dependencies! | Berhasil |
| 2 | `flutter analyze` | No issues found! | Berhasil |
| 3 | `flutter test` | 11 tests passed | Berhasil |
| 4 | `flutter run -d chrome` | Aplikasi berhasil dibuka di Chrome. | Berhasil |

## 3. Skenario Pengujian

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| TC-01 | Membuka aplikasi | Halaman utama tampil. | Halaman utama berhasil ditampilkan. | Berhasil |
| TC-02 | Melihat detail jadwal | Detail jadwal ditampilkan. | Detail jadwal berhasil dibuka. | Berhasil |
| TC-03 | Membuka form laporan | Form laporan tampil. | Form berhasil ditampilkan. | Berhasil |
| TC-04 | Mengirim form kosong | Sistem menampilkan validasi. | Pesan validasi muncul dan laporan tidak dikirim. | Berhasil |
| TC-05 | Mengirim laporan dengan data valid | Sistem menerima laporan. | Pesan laporan berhasil dikirim muncul. | Berhasil |
| TC-06 | Memilih foto laporan | Foto dapat dipilih dari galeri. | Belum diuji secara manual. | Belum diuji |
| TC-07 | Menguji validasi nama, alamat, dan keterangan | Input tidak valid ditolak. | Pengujian unit validasi berhasil. | Berhasil |
| TC-08 | Menguji tampilan awal aplikasi | Aplikasi SIAngkut dapat ditampilkan. | Widget test berhasil. | Berhasil |

## 4. Hasil Pengujian Otomatis

Pengujian otomatis dilakukan menggunakan perintah `flutter test`.

Hasil:
- Total pengujian: 11.
- Pengujian berhasil: 11.
- Pengujian gagal: 0.

Pengujian mencakup validasi nama, alamat, keterangan, dan tampilan awal aplikasi SIAngkut.

## 5. Bukti Pengujian

| No. | Nama Bukti | Keterangan |
|---|---|---|
| 1 | `hasil-flutter-test.txt` | Hasil pengujian otomatis. |
| 2 | `hasil-flutter-analyze.txt` | Hasil pemeriksaan kode. |
| 3 | `halaman-utama.png` | Tampilan halaman utama. |
| 4 | `form-laporan.png` | Tampilan form laporan. |
| 5 | `validasi-form.png` | Hasil validasi form kosong. |
| 6 | `laporan-berhasil.png` | Pesan keberhasilan pengiriman laporan. |
| 7 | `detail-jadwal.png` | Tampilan detail jadwal. |

Seluruh bukti disimpan pada folder `bukti-pengujian`.

## 6. Temuan dan Keterbatasan

1. Pengujian awal menemukan widget test bawaan Flutter masih menggunakan class `MyApp`, sedangkan aplikasi menggunakan `SiAngkutApp`. Pengujian diperbaiki agar sesuai dengan aplikasi.
2. Pengujian widget awal menggunakan teks yang tidak ditemukan pada halaman utama. Teks pengujian kemudian disesuaikan dengan teks `SiAngkut`.
3. Setelah perbaikan, `flutter analyze` berhasil tanpa masalah dan seluruh 11 pengujian berhasil.
4. Penyimpanan laporan masih menggunakan memori aplikasi sehingga data belum tersimpan secara permanen.
5. Pemilihan foto belum diuji secara manual pada pengujian ini.

## 7. Kesimpulan Pengujian

Berdasarkan pemeriksaan dan skenario pengujian yang telah dilakukan, aplikasi SIAngkut berhasil dijalankan pada Google Chrome. Pemeriksaan kode tidak menemukan masalah dan seluruh 11 pengujian otomatis berhasil. Beberapa keterbatasan, khususnya penyimpanan laporan dan pengujian pemilihan foto, masih perlu ditindaklanjuti.

