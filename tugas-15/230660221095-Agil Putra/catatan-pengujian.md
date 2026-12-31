# Lembar Pengujian RuangKita

## 1. Data Pelaksanaan

| Unsur | Isi |
|:--|:--|
| Aplikasi | RuangKita |
| Versi yang diuji | 1.0.0-rc.1 pada cabang 230660221095 |
| Waktu pengujian | 17 Desember 2026 |
| Perangkat uji | Chrome (Web) |
| Versi mesin | Flutter 3.47.9, Dart 3.13.7 |

## 2. Daftar Skenario

| Kode | Fitur yang diuji | Persiapan | Cara menguji | Hasil yang diharapkan | Hasil nyata | Kesimpulan |
|:--|:--|:--|:--|:--|:--|:--|
| TC-01 | Menampilkan daftar peminjaman | Jaringan aktif | Buka aplikasi | Daftar peminjaman muncul | Daftar tampil, status "Menunggu" | Lulus |
| TC-02 | Validasi isian wajib | Form tampil | Biarkan form kosong lalu tekan Kirim Peminjaman | Muncul pesan "Ruang wajib diisi" dan "Peminjam wajib diisi" | Pesan muncul, data tidak terkirim | Lulus |
| TC-03 | Mengirim pengajuan | Form terisi benar | Isi kolom lalu tekan Kirim Peminjaman | Notifikasi "Pengajuan berhasil ditambahkan!" muncul | Notifikasi muncul, daftar bertambah | Lulus |
| TC-04 | Tata letak menyesuaikan | Aplikasi terbuka | Kecilkan jendela sampai di bawah 720px | Tampilan berpindah ke satu kolom | Tampilan satu kolom, tanpa luapan | Lulus |
| TC-05 | Gangguan koneksi | Ubah `_baseUrl` ke alamat yang salah | Jalankan ulang aplikasi | Pesan kesalahan dan tombol "Coba Lagi" muncul | Keduanya tampil | Lulus |

## 3. Daftar Bukti

| Kode | Nama berkas | Hal yang dibuktikan |
|:--|:--|:--|
| TC-01 | `bukti-pengujian/tc01-daftar.png` | Daftar peminjaman terisi dari API |
| TC-02 | `bukti-pengujian/tc02-validasi.png` | Peringatan isian wajib |
| TC-03 | `bukti-pengujian/tc03-sukses.png` | Notifikasi sukses dan daftar diperbarui |
| TC-04 | `bukti-pengujian/tc04-responsif.png` | Tata letak satu kolom pada jendela sempit |
| TC-05 | `bukti-pengujian/tc05-error.png` | Pesan kesalahan dan tombol "Coba Lagi" |

## 4. Hasil Pemeriksaan Teknis

| Langkah | Hasil | Keterangan |
|:--|:--|:--|
| `flutter pub get` | Selesai tanpa kendala | `Got dependencies!` |
| `flutter analyze` | Nihil error, 10 catatan informatif | Catatan terkait gaya nama berkas dan API lama |
| `flutter test` | Belum tersedia uji otomatis | Dicatat sebagai tindak lanjut |
| `flutter build apk --release` | Sukses pada tahap Tugas 14 | Menghasilkan `app-release.apk` sekitar 45,6 MB |
| Menjalankan alur utama | Lancar di Chrome | Tangkapan layar `tc01`–`tc05` |

## 5. Catatan Keterbatasan

- Pengujian alur utama baru dilakukan di Chrome; emulator maupun ponsel Android belum dipakai untuk seluruh skenario.
- Beberapa fitur hasil tugas sebelumnya belum dipanggil oleh `main.dart`, sehingga tidak diuji di layar RuangKita Integrated.
- Sumber data masih berasal dari layanan tiruan JSONPlaceholder.
- Penyimpanan bersifat sementara karena hanya menggunakan memori.

## 6. Penutup

Seluruh hasil dicatat sesuai yang benar-benar terjadi. Hal-hal yang belum teruji ditulis di `tindak-lanjut.md` sebagai bahan perbaikan menjelang UAS.