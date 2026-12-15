# Catatan Pengujian SI RAKUS

## 1. Informasi pengujian

| Bagian | Keterangan |
|---|---|
| Aplikasi | SI RAKUS — Sistem Rak Kampus |
| Identitas | Wendi Feriyanda — 230660221026 — SI-VIIA |
| Versi aplikasi | 1.0.0 |
| Framework | Flutter 3.47.5 stable; Dart 3.13.4 |
| Target utama | HP Android fisik |
| Tanggal pencatatan | 14 Desember 2026 |
| Jenis data | REST API publik dan JSONPlaceholder (data simulasi) |

## 2. Test case manual

Status hanya menyatakan hal yang didukung oleh hasil pemeriksaan atau bukti yang tersedia. Kasus tanpa bukti memadai ditandai belum diuji/perlu verifikasi.

| ID | Fitur/kebutuhan | Langkah pengujian | Hasil yang diharapkan | Hasil aktual yang tercatat | Status | Bukti |
|---|---|---|---|---|---|---|
| TC-01 | Beranda dan navigasi modul | Buka aplikasi SI RAKUS; periksa kartu Katalog, Integrasi Data, dan Pindai Barcode | Beranda tampil dan pengguna dapat memilih modul | Screenshot HP menampilkan beranda dan tiga modul utama | Lulus | `05-menu-modul-si-rakus.jpg`, `06-beranda-si-rakus.jpg` |
| TC-02 | GET katalog REST API | Buka Katalog Buku dan tunggu data dimuat | Data objek dari endpoint simulasi tampil di daftar | Screenshot halaman REST API menampilkan data buku/objek pada katalog | Lulus | `02-katalog-rest-api.jpg` |
| TC-03 | Form POST katalog | Buka Katalog Buku lalu tekan **Kirim Buku (POST)** | Formulir input buku tampil dan siap diisi | Screenshot membuktikan formulir POST terbuka. Bukti respons sesudah menekan Kirim belum disertakan pada paket ini. | Sebagian / perlu bukti submit | `03-form-post-buku.jpg` |
| TC-04 | Integrasi JSONPlaceholder | Buka halaman Integrasi Data dan periksa data pengguna serta aktivitas | Data users dan posts ditampilkan dengan relasi userId | Halaman menampilkan 100 aktivitas simulasi berhasil digabungkan. Pemeriksaan API juga mencatat GET `/posts/1` menghasilkan HTTP 200. | Lulus | `01-integrasi-jsonplaceholder.jpg` dan catatan hasil API |
| TC-05 | Pemindaian barcode | Buka Pindai Barcode, arahkan kamera ke kode uji, lalu periksa hasil | Kode terdeteksi dan tampil; pengguna dapat meneruskannya ke pencarian | Screenshot menampilkan tanda sukses dan kode `DEMO-RAKUS-BOOK-001`, beserta tombol **Gunakan untuk Pencarian** | Lulus | `07-barcode-berhasil-dipindai.jpg` |
| TC-06 | Kondisi katalog kosong | Tampilkan katalog ketika daftar tidak memiliki data | Aplikasi menunjukkan empty state dan petunjuk tindakan | Screenshot menampilkan pesan “Belum ada data buku simulasi” dan petunjuk untuk menambah data | Lulus | `04-kondisi-katalog-kosong.jpg` |
| TC-07 | Responsif beranda dan katalog | Periksa tampilan pada lebar 400 px dan 900 px | Tampilan tidak meluber; kolom menyesuaikan ruang | Pengguna telah mengonfirmasi pemeriksaan pada kedua lebar: satu kolom pada layar sempit dan dua kolom pada layar lebar | Lulus berdasarkan konfirmasi pengguna | Bukti screenshot responsif perlu ditambahkan bila tersedia |
| TC-08 | Unit/widget test Flutter | Jalankan `flutter test` dari root project | Semua test yang tersedia berjalan dan hasilnya dapat dibaca | Hasil pemeriksaan sebelumnya: 19 test lulus | Lulus pada pemeriksaan sebelumnya; ulangi sebelum finalisasi | Simpan output terbaru pada `hasil-terminal-tercatat.md` atau screenshot terminal |
| TC-09 | Analisis statis | Jalankan `flutter analyze` | Tidak ada error analisis baru | Hasil sebelumnya: tidak ada error; terdapat 2 info terkait penamaan file yang belum mengikuti snake_case | Lulus dengan catatan info; ulangi sebelum finalisasi | Simpan output terbaru |
| TC-10 | Dependency | Jalankan `flutter pub get` | Dependency berhasil diselesaikan | Terminal menampilkan `Got dependencies!`; ada pemberitahuan bahwa sejumlah paket lebih baru berada di luar batasan versi saat ini | Lulus | Ringkasan terminal |
| TC-11 | Build Debug | Jalankan `flutter build apk --debug` | APK Debug terbentuk | Build berhasil; file `app-debug.apk` tercatat 169.632.422 byte | Lulus | Ringkasan terminal |
| TC-12 | Build Release | Jalankan `flutter build apk --release` | APK Release terbentuk | Flutter menampilkan `Built build\app\outputs\flutter-apk\app-release.apk (64.3MB)` | Lulus | Ringkasan terminal |
| TC-13 | Instalasi APK Release pada HP | Pindahkan APK Release ke HP dan pasang | APK terpasang di perangkat tanpa gagal instalasi | Pengguna mengonfirmasi APK Release berhasil dipasang pada HP fisik | Lulus untuk instalasi; smoke test semua fitur pada Release belum dibuktikan terpisah | Konfirmasi pengguna; tambahkan screenshot aplikasi Release jika ada |
| TC-14 | Validasi input kosong pada form POST | Buka form, kosongkan field wajib, lalu tekan Kirim | Validasi tampil dan data tidak dikirim | Belum ada hasil aktual/bukti yang dicatat dalam paket ini | Belum diuji | Belum ada |
| TC-15 | Kegagalan jaringan API | Matikan koneksi internet lalu buka/muat ulang katalog atau integrasi | Pesan error tampil dan pengguna dapat mencoba kembali | Belum ada hasil aktual/bukti yang dicatat dalam paket ini | Belum diuji | Belum ada |

## 3. Pemeriksaan terminal

| Perintah | Hasil yang tercatat | Catatan |
|---|---|---|
| `flutter pub get` | `Got dependencies!` | Dependency berhasil diunduh/dipulihkan. |
| `flutter analyze` | Tidak ada error; 2 info pada pemeriksaan sebelumnya | Info terkait konvensi nama file. Jalankan ulang sebelum push. |
| `flutter test` | 19 test lulus pada pemeriksaan sebelumnya | Jalankan ulang pada source/branch yang akan dikumpulkan dan simpan output terkini. |
| `flutter build apk --debug` | Berhasil | Ukuran yang tercatat 169.632.422 byte. |
| `flutter build apk --release` | Berhasil | Ukuran yang dilaporkan 64,3 MB. |
| Instalasi APK Release | Pengguna mengonfirmasi berhasil | Dilakukan pada HP fisik. |

## 4. Bukti

Berkas screenshot berada pada folder `bukti-pengujian/`. Nama file dan keterangannya:

- `01-integrasi-jsonplaceholder.jpg` — halaman integrasi; menunjukkan data simulasi digabungkan.
- `02-katalog-rest-api.jpg` — halaman katalog REST API.
- `03-form-post-buku.jpg` — formulir POST buku terbuka.
- `04-kondisi-katalog-kosong.jpg` — empty state katalog.
- `05-menu-modul-si-rakus.jpg` dan `06-beranda-si-rakus.jpg` — navigasi dan beranda.
- `07-barcode-berhasil-dipindai.jpg` — pemindaian berhasil untuk `DEMO-RAKUS-BOOK-001`.
- `hasil-terminal-tercatat.md` — ringkasan hasil terminal yang telah dilaporkan; bukan screenshot terminal mentah.

## 5. Batasan pengujian

1. Pengujian akhir dilakukan pada HP fisik. Emulator Android tidak dipakai sebagai target akhir karena keterbatasan RAM/performa laptop.
2. Bukti POST yang tersedia memperlihatkan formulir terbuka, tetapi belum memperlihatkan respons hasil submit. Karena itu TC-03 dicatat sebagian.
3. Validasi form untuk input kosong dan kondisi layanan tidak tersedia belum diuji dalam bukti yang tersedia.
4. Instalasi APK Release telah dikonfirmasi, tetapi pengujian ulang semua fitur secara terpisah pada APK Release belum didokumentasikan.
5. Data dari REST API dan JSONPlaceholder adalah data simulasi; hasilnya tidak membuktikan integrasi dengan Libsys.

## 6. Kesimpulan pengujian

Fitur utama yang memiliki bukti langsung meliputi navigasi beranda, tampilan katalog, integrasi data simulasi, empty state, dan pemindaian barcode. Proses dependency, test otomatis yang tercatat sebelumnya, build Debug, build Release, dan pemasangan APK Release juga telah dilaporkan berhasil. Beberapa skenario perlu dilengkapi sebelum UAS, terutama bukti submit POST, validasi input kosong, kegagalan jaringan, serta smoke test yang dicatat khusus untuk APK Release.
