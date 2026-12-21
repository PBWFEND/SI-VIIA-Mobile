# Tugas 3 — Halaman Aplikasi Sederhana

| | |
|:--|:--|
| **Nama aplikasi** | Absensi Pekerja DAMRI |
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Absensi pekerja di lingkungan Perum DAMRI (sama dengan Tugas 1 dan 2) |
| **Berkas kode** | [`halaman_aplikasi.dart`](halaman_aplikasi.dart) |

## Deskripsi Halaman

Halaman utama aplikasi Absensi Pekerja DAMRI menampilkan ringkasan status kehadiran hari ini dalam sebuah kartu di bagian atas, lalu daftar riwayat kehadiran enam hari terakhir di bawahnya. Setiap baris riwayat memuat tanggal, lokasi kerja, jam masuk dan pulang, serta status (Hadir, Terlambat, atau Izin) yang dibedakan dengan ikon dan warna. Halaman disusun dengan `MaterialApp` dan `Scaffold` yang berisi `AppBar`, `body` berupa `Column`, dan tombol mengambang "Absen". Layout yang dipakai adalah `Column`, `Row`, `Stack`, `Padding`, dan `ListView.builder` (dibungkus `Expanded`), dengan data berupa daftar statis di dalam kode.

## Widget Tree

![Widget tree halaman Absensi Pekerja DAMRI](widget-tree.png)

File sumber diagram: [`widget-tree.mmd`](widget-tree.mmd).

## Screenshot Halaman

![Screenshot halaman aplikasi](screenshot-halaman.png)

## Cara Menjalankan

```bash
# salin halaman_aplikasi.dart ke lib/main.dart pada project Flutter, lalu:
flutter run -d chrome
```

Alternatif: tempel seluruh isi `halaman_aplikasi.dart` ke [DartPad](https://dartpad.dev/?template=app) lalu tekan **Run**.

## Refleksi

Widget layout yang paling sulit saya rangkai adalah `Stack` beserta `Positioned` pada kartu ringkasan hari ini. Posisi tiap lapisan harus diatur dengan `left`, `right`, `top`, dan `bottom`, dan jika batas kanan tidak diberikan maka teks bisa melebar menimpa ikon bus. Berbeda dengan `Column` dan `Row` yang menyusun anak secara berurutan, `Stack` menumpuk anak sehingga saya harus membayangkan sendiri posisi setiap lapisan.

---

