# Catatan Pengujian

Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA

Catatan ini memuat pengujian yang benar-benar dilakukan pada project, termasuk yang belum sempat diuji. Bagian yang saya tulis "dilaporkan penulis" berarti saya menjalankannya sendiri tetapi tidak memotretnya. Hasil yang tidak punya angka atau tangkapan layar saya tandai terbuka dan saya masukkan ke `laporan-project.md` bagian 5 untuk diulang.

## 1. Informasi pengujian

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | SiLapor Kampus |
| Versi atau commit yang diuji | 1.0.0-rc.1. Versi final 1.0.0 di `final-app/` memiliki kode yang sama, hanya nomor versi yang berbeda |
| Tanggal pengujian | 7 sampai 8 Desember 2026. Dokumen ini disusun 12 Desember 2026 dari hasil tersebut |
| Target pengujian | Chrome (localhost) dan emulator Android Pixel 6, API 33 |
| Versi Flutter dan Dart | Flutter 3.48.0-0.5.pre (channel beta), Dart 3.14.0 (build 3.14.0-95.2.beta) |

## 2. Test case

| ID | Kebutuhan atau fitur | Prasyarat dan data uji | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status |
|:---|:--------------------|:----------------------|:-----------------|:---------------------|:-------------|:------:|
| TC-01 | F-05 daftar laporan | Internet hidup. Data dari API (10 laporan) | Buka aplikasi | Indikator memuat, lalu daftar dengan chip "Semua (10)" dan status tiap kartu | Daftar tampil dengan "Semua (10)", Menunggu (4), Diproses (4), Selesai (2). Kartu memuat chip status berikon. Terlihat di Chrome dan emulator | Lulus |
| TC-02 | F-01 validasi form | Form kosong | Buka Buat Laporan, tekan Kirim laporan tanpa mengisi | Pesan wajib pada lokasi, kategori, tanggal, deskripsi. Laporan tidak terkirim | Keempat pesan wajib muncul. Email dan foto tidak diberi pesan karena opsional | Lulus |
| TC-03 | F-03 filter status | Daftar terisi | Tekan chip Selesai, lalu Semua | Hanya laporan Selesai tampil. Angka pada chip tidak berubah | Dilaporkan penulis: sesuai harapan | Lulus |
| TC-04 | F-01 kirim laporan | Internet hidup. Lokasi "Ruang 6A", kategori AC, tanggal hari ini, deskripsi "AC ruang 6A bocor" | Isi form lengkap, tekan Kirim laporan | Kembali ke daftar, pesan "Laporan berhasil dikirim.", laporan baru di urutan teratas berstatus Menunggu | Dilaporkan penulis: sesuai harapan | Lulus |
| TC-05 | F-06 dan F-03 ubah status | Ada laporan baru dari TC-04 | Buka laporan, pilih Diproses, kembali ke daftar | Status di detail berubah. Di daftar, status dan jumlah pada chip ikut berubah | Dilaporkan penulis: sesuai harapan. Halaman detail ada pada bukti | Lulus |
| TC-06 | F-01 dan F-03 data lokal bertahan | Laporan baru dan status yang diubah dari TC-04 dan TC-05 | Tarik daftar ke bawah (di Android) | Laporan baru dan status tetap ada setelah dimuat ulang | Dilaporkan penulis: sesuai harapan | Lulus |
| TC-07 | Kondisi gagal: daftar | Internet dimatikan, aplikasi dibuka | Buka aplikasi tanpa internet | Pesan gagal terhubung dan tombol Coba Lagi. Setelah internet hidup, Coba Lagi memuat daftar | Muncul ikon awan tercoret, pesan "Tidak dapat terhubung ke server. Periksa koneksi internet Anda.", dan tombol Coba Lagi. Pemuatan ulang setelah internet hidup dilaporkan penulis berhasil | Lulus |
| TC-08 | Kondisi gagal: kirim | Internet dimatikan. Form terisi lengkap | Tekan Kirim laporan | Pesan "Laporan belum terkirim. ...", isian tidak dikosongkan, tombol kembali ke "Kirim laporan" | Pesan "Laporan belum terkirim. Tidak dapat terhubung ke server. Periksa koneksi internet Anda." tampil. Lokasi, kategori, tanggal, dan deskripsi tetap terisi | Lulus |
| TC-09 | F-02 bagian foto | Form kosong | Buka Buat Laporan | Bagian foto menampilkan "Belum ada foto..." dan tombol Kamera dan Galeri | Teks dan kedua tombol tampil | Lulus |
| TC-10 | F-02 foto nyata | Emulator atau perangkat dengan kamera dan galeri | Pilih foto dari kamera dan galeri, periksa pratinjau, hapus, batalkan pemilihan, lalu kirim laporan dan buka detail | Pratinjau tampil di form, batal bukan error, foto tampil di detail | Dilaporkan penulis: sesuai harapan pada semua langkah. Tidak ada tangkapan layar | Lulus |
| TC-11 | F-01 validasi email | Form terisi | Isi email "dina@kampus", kirim | Pesan "Format email tidak valid." | Lulus pada tes otomatis (`widget_form_test.dart`, `regresi_email_test.dart`, 12 tes). Tidak diulang manual | Lulus |
| TC-12 | Tata letak responsif | Daftar terisi | Buka pada lebar sekitar 400 dan 900 px | 400: satu kolom, judul panjang dipotong. 900: dua kolom | Sesuai pada tangkapan layar. Tes otomatis tanpa overflow pada lebar 360, 400, 900, 1200 dan form pada 360 x 640 juga lulus | Lulus |
| TC-13 | Aksesibilitas dasar | Daftar, detail, form pada lebar 400 dp | Jalankan `flutter test test/aksesibilitas_test.dart` | Target sentuh 48 dp, label target sentuh, dan kontras teks memenuhi pedoman Flutter | 3 tes lulus (daftar, detail, form) | Lulus |
| TC-14 | NF-02 waktu tampil daftar | Aplikasi ditutup penuh lalu dibuka, lima percobaan | Ukur waktu dari membuka aplikasi sampai daftar tampil | Kurang dari 3 detik | Dilaporkan penulis: semua percobaan di bawah 3 detik. Waktu tiap percobaan dan jenis jaringan tidak dicatat | Lulus |
| TC-15 | NF-01 jumlah langkah membuat laporan | Penguji mengerjakan tugas membuat laporan tanpa bantuan | Hitung langkah dari halaman utama sampai konfirmasi | Maksimal 6 langkah | Dilaporkan penulis: sesuai harapan. Jumlah langkah tiap percobaan dan identitas penguji tidak dicatat. Jalur terpendek tanpa foto tepat 6 langkah | Lulus |
| TC-16 | Aksesibilitas manual | TalkBack aktif, lalu ukuran font terbesar | Jelajahi daftar, form, dan detail dengan TalkBack, lalu buka ketiganya pada font terbesar | Nama kontrol terbaca, tidak ada teks terpotong | Dilaporkan penulis: sesuai harapan. Jenis perangkat yang dipakai tidak dicatat. Tidak ada tangkapan layar | Lulus |

Ringkasan: 16 lulus, 0 gagal, 0 belum diuji. Empat test case terakhir (TC-10, TC-14, TC-15, TC-16) hanya berdasar laporan penulis tanpa angka atau tangkapan layar, jadi bobot buktinya lebih lemah dari TC-01 sampai TC-09.

## 3. Bukti pengujian

Semua bukti ada di `bukti-pengujian/`. Tangkapan layar dan keluaran terminal berasal dari aplikasi dan perintah yang saya jalankan sendiri. Tidak ada token atau data pribadi di dalamnya. TC-10, TC-14, TC-15, dan TC-16 tidak memiliki berkas bukti.

| ID test case | Nama berkas bukti | Informasi yang dibuktikan |
|:-------------|:------------------|:--------------------------|
| TC-01 | `emulator-apk.png`, `daftar-400.png` | Daftar tampil dari API di emulator dan Chrome, jumlah per status |
| TC-02 | `form-validasi.png` | Pesan wajib pada empat kolom |
| TC-05 | `detail.png` | Halaman detail dengan pilihan ubah status (perubahan status sendiri dilaporkan penulis dan dijaga tes otomatis) |
| TC-07 | `daftar-error.png` | Daftar tanpa internet: pesan gagal dan tombol Coba Lagi |
| TC-08 | `kondisi-error.png` | Pesan gagal kirim dan isian form tetap terisi |
| TC-09 | `kondisi-kosong.png`, `form.png` | Bagian foto kosong, tombol Kamera dan Galeri |
| TC-11 | `test.txt` | Tes `regresi_email_test.dart` dan `widget_form_test.dart` lulus |
| TC-12 | `daftar-400.png`, `daftar-900.png`, `test.txt` | Satu kolom dan dua kolom, tes tanpa overflow lulus |
| TC-13 | `aksesibilitas.txt` | Tiga tes aksesibilitas lulus |
| Pemeriksaan project | `analyze.txt`, `test.txt`, `build-web.txt`, `build-apk.txt`, `versi-flutter.txt` | Hasil perintah pemeriksaan di bawah |

TC-03, TC-04, TC-06 tidak punya tangkapan layar. Hasilnya dilaporkan penulis dan juga dijaga tes otomatis (`integrasi_alur_test.dart` dan `repository_test.dart`).

## 4. Pemeriksaan project

| Perintah atau pemeriksaan | Hasil aktual | Catatan |
|:--------------------------|:-------------|:--------|
| `flutter pub get` | Berhasil. Proses pengambilan paket terlihat di awal `analyze.txt` | Tidak dicatat sebagai berkas tersendiri |
| `flutter analyze` | No issues found! (34,2 detik) | `analyze.txt` |
| `flutter test` | 77 tes lulus, "All tests passed!" | `test.txt`. Rinciannya di bawah. Dua peringatan "tap() would not hit test" muncul pada dua tes form di `integrasi_alur_test.dart`. Tes tetap lulus. Targetnya sudah saya ganti di berkas tes, tetapi `test.txt` ini dibuat sebelum penggantian itu |
| `flutter test test/aksesibilitas_test.dart` | 3 tes lulus | `aksesibilitas.txt`. Dijalankan terpisah setelah `test.txt` dibuat |
| `flutter build web --release` | Berhasil, `build\web` (386,9 detik) | `build-web.txt`. Teks merah di PowerShell berasal dari peringatan "Wasm dry run" yang lewat `2>&1`, bukan kegagalan |
| `flutter build apk --release` | Berhasil, `app-release.apk` 49,5 MB | `build-apk.txt`. Percobaan pertama gagal (Gradle tidak menemukan jalur berkas di folder `build`), Flutter mengulang otomatis dan percobaan kedua berhasil |
| Menjalankan alur utama | Berjalan di Chrome dan emulator Pixel 6 (API 33) | TC-01 sampai TC-09 |

Rincian 77 tes pada `test.txt`:

| Berkas tes | Jumlah | Isi |
|:-----------|:------:|:----|
| `integrasi_alur_test.dart` | 13 | Alur daftar, detail, form, kondisi kosong dan gagal, tanpa overflow |
| `keamanan_test.dart` | 4 | Tanpa `http://`, tanpa `print`, tanpa secret di source |
| `regresi_email_test.dart` | 12 | Regresi BUG-01 untuk email |
| `repository_test.dart` | 9 | Repository: muat, tambah, ubah status, data lokal bertahan |
| `sumber_data_api_test.dart` | 6 | Sumber data dengan `MockClient` |
| `validator_laporan_test.dart` | 28 | Enam validator beserta batas nilainya |
| `widget_form_test.dart` | 5 | Form: kondisi awal, pesan wajib, deskripsi, email |

## 5. Batasan pengujian

- Hasil TC-10, TC-14, TC-15, dan TC-16 berasal dari laporan penulis. Waktu tiap percobaan, jumlah langkah, jenis perangkat, dan identitas penguji tidak dicatat, dan tidak ada tangkapan layar.
- `FotoService` belum punya tes otomatis. Format GIF dan berkas lebih dari 5 MB hanya dijaga tes validator, tidak diuji manual.
- Pengujian pada ponsel fisik tidak dicatat dengan jelas. Belum diuji pada iOS, desktop, maupun Flutter channel stable. Build memakai channel beta.
- Dokumentasi penggunaan belum dicoba oleh orang lain di mesin bersih.
- Fitur F-04, F-07, F-08, F-09, F-10 belum ada, jadi tidak ada test case untuknya. Daftar lengkapnya di `laporan-project.md` bagian 4.
- Tes otomatis memakai sumber data palsu. Perilaku dengan jaringan asli hanya terbukti lewat pengujian manual TC-01, TC-07, dan TC-08.

## 6. Catatan

Satu bug nyata ditemukan saat menjalankan aplikasi pertama kali pada rc.1: tombol "Buat Laporan" tidak membuka form karena tipe route (`MaterialPageRoute<Object?>`) tidak cocok dengan `pushNamed<Laporan>`. `flutter analyze` tidak melaporkan apa pun karena itu kesalahan tipe saat dijalankan, bukan saat dikompilasi. Perbaikannya satu baris di `lib/main.dart`, dan alur membuka form kini dijaga tes `integrasi_alur_test.dart` ("form menambah laporan baru ke daftar").
