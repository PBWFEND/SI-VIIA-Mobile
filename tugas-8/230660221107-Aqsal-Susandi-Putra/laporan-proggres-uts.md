# Laporan Progress Project UTS (Milestone M4)

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Absensi pekerja di lingkungan Perum DAMRI |
| **Judul Aplikasi** | Absensi Pekerja DAMRI |
| **Tautan Repository** | https://github.com/<username-github-anda>/SI-VIIA-Mobile/tree/230660221107/tugas-8/230660221107-Aqsal-Susandi-Putra |

---

## 1. Ringkasan Eksekutif Project

Absensi Pekerja DAMRI adalah aplikasi mobile untuk mencatat kehadiran pekerja Perum DAMRI, terutama pekerja lapangan seperti pengemudi dan kondektur yang jadwal dan titik kerjanya berbeda sesuai trayek. Masalah yang diselesaikan adalah absensi yang terikat pada lokasi atau alat tertentu, sehingga pekerja yang bertugas di luar lokasi tersebut rawan dicatat terlambat atau secara susulan, dan atasan serta pengelola memerlukan waktu lebih lama untuk memeriksa data. Pengguna utamanya adalah pekerja lapangan (Persona 1), dengan pengguna pendukung berupa atasan langsung yang memutuskan pengajuan izin (Persona 2) dan admin SDM yang mengelola data dan rekap di sisi backend.

Solusi berbentuk aplikasi mobile dipilih karena pekerja berada dalam konteks bergerak dan selalu membawa ponsel, jaringan di lapangan tidak selalu stabil sehingga absen harus dapat tersimpan di perangkat terlebih dahulu, dan absen dilakukan dalam sesi singkat saat tiba atau pulang. Pada akhir Minggu 7, aplikasi telah memiliki MVP awal dengan data lokal: absen masuk dari form, riwayat kehadiran, absen pulang, status kirim, dan hapus dengan konfirmasi.

## 2. Ketercapaian Milestone (M1 s.d. M3)

| Milestone | Deliverable | Status (Selesai / Sebagian) | Catatan / Bukti |
|:----------|:------------|:----------------------------|:----------------|
| M1: Kebutuhan | Dokumen kebutuhan + User Flow | Selesai | `dokumen-kebutuhan.md` dan `user-flow.png` di Tugas 4: 2 persona, 12 kebutuhan fungsional, 4 nonfungsional terukur, MoSCoW (5 Must have), pemetaan ke antarmuka, user flow 14 langkah dan 4 keputusan |
| M2: UI/UX | Wireframe + Navigasi | Selesai | Tugas 5: `information-architecture.md`, `wireframe.png`, `halaman-utama.dart`, `catatan-keputusan-ui.md`. Tugas 6: `navigation-flow.md`, `form-interaksi.dart` (route bernama, arguments, form login bervalidasi, `SnackBar`). Login bersifat simulasi |
| M3: MVP Awal | Model data + CRUD lokal | Selesai | `crud-lokal.dart` di Tugas 7: model `Kehadiran`, `StatefulWidget`, Create, Read, Update, Delete dengan `id` sebagai kunci dan konfirmasi hapus. Catatan: data masih di memori, persistensi `shared_preferences` belum dikerjakan |

## 3. Matriks Kebutuhan ke Implementasi

Seluruh kebutuhan fungsional Tugas 4 ditelusuri ke halaman dan operasi data. Kolom status dicantumkan agar jelas fitur mana yang sudah berjalan.

| ID Kebutuhan | Deskripsi Kebutuhan | Prioritas MoSCoW | Halaman Pemenuh | Operasi Data Terkait | Status |
|:-------------|:-------------------|:----------------:|:----------------|:---------------------|:-------|
| F-01 | Masuk dengan akun masing-masing | Must | Halaman login | — (autentikasi di backend) | Sebagian: form dan validator ada, masuk bersifat simulasi |
| F-02 | Mencatat absen masuk dari halaman utama | Must | Beranda absensi + form absen masuk | Create | Selesai |
| F-03 | Mencatat absen pulang setelah absen masuk | Must | Beranda absensi (tombol Absen Pulang) | Update | Selesai |
| F-04 | Menyertakan lokasi pada absen | Should | Form absen masuk | Create (field `lokasi`) | Sebagian: lokasi diisi manual, otomatis menunggu Minggu 11 |
| F-05 | Mencatat absen saat jaringan tidak tersedia | Must | Beranda absensi (status kirim) | Create + Update | Sebagian: status "Menunggu kirim" menjadi "Terkirim" masih simulasi dan data di memori |
| F-06 | Melihat riwayat kehadiran | Must | Beranda absensi, Halaman riwayat kehadiran | Read | Selesai |
| F-07 | Mengajukan izin | Should | Halaman form pengajuan izin | Create | Belum: baru dirancang (Tugas 4–5) |
| F-08 | Atasan menyetujui atau menolak izin | Should | Halaman daftar pengajuan masuk (atasan) | Update | Belum |
| F-09 | Melihat status pengajuan izin | Should | Halaman status pengajuan (pekerja) | Read | Belum: baru ada wireframe |
| F-10 | Atasan melihat kehadiran tim hari ini | Could | Halaman kehadiran tim (atasan) | Read | Belum |
| F-11 | Menerima pengingat absen | Could | Halaman pengaturan pengingat | — (notifikasi) | Belum |
| F-12 | Melampirkan swafoto pada absen | Won't | — | — | Ditunda (alasan di dokumen kebutuhan) |

Operasi **Delete** (hapus dengan konfirmasi) tidak berasal dari kebutuhan Tugas 4, tetapi diturunkan dari F-05 sebagai koreksi absen yang belum terkirim. Hapus dibatasi pada data berstatus "Menunggu kirim". Hal ini dicatat sebagai revisi dokumen kebutuhan di `model-data.md` (Tugas 7).

## 4. Tangkapan Layar Aplikasi Berjalan

Seluruh tangkapan layar diambil dari `crud-lokal.dart` (Tugas 7) pada target web (Chrome).

**1. Halaman utama / daftar data** (entri hasil tambah tampil di atas):

![Daftar kehadiran](screenshot-daftar.png)

**2. Halaman form pengisian data dengan validasi** (lokasi kosong menampilkan pesan kesalahan):

![Form absen masuk dengan validasi](screenshot-form.png)

**3. Dialog konfirmasi hapus:**

![Dialog konfirmasi hapus](screenshot-hapus.png)

## 5. Kendala dan Solusi Teknis

| No. | Kendala | Cara Mengatasinya |
|:---:|:--------|:-------------------|
| 1 | Flutter SDK versi terbaru gagal dijalankan di macOS 13 dengan pesan `VM initialization failed: Current Mac OS X version 13.0 is lower than minimum supported version 14.0` | Membaca pesan error dan menyadari bahwa Flutter versi itu mensyaratkan macOS 14 atau lebih baru. Solusinya memperbarui macOS ke versi yang didukung, lalu menjalankan ulang `flutter --version` hingga versi Flutter dan Dart tampil. Alternatifnya adalah mengunduh Flutter versi yang lebih lama |
| 2 | Aplikasi di Chrome tetap menampilkan tampilan tugas sebelumnya padahal kode sudah diganti | Memeriksa bahwa `flutter run` selalu menjalankan `lib/main.dart`, sehingga kode baru yang hanya disalin ke file lain atau proses lama yang belum dihentikan tidak berpengaruh. Solusinya menghentikan proses lama (`q`), memeriksa isi file dengan `head -3 lib/main.dart`, lalu menjalankan file tertentu dengan `flutter run -d chrome -t lib/tugas7.dart` |
| 3 | `unzip` gagal dengan pesan `cannot find or open ... .zip` saat memasang Flutter SDK | Menjalankan `ls ~/Downloads` dan menemukan bahwa Safari sudah mengekstrak file secara otomatis menjadi folder `flutter`, sehingga yang dibutuhkan adalah memindahkan folder dengan `mv ~/Downloads/flutter ~/development/`, bukan mengekstrak ulang |

## 6. Rencana Pengembangan Milestone M5 (REST API)

Pada Minggu 9–10, data yang sekarang disimpan di memori akan dipindahkan ke layanan backend Sistem Informasi melalui REST API. Rancangan awal data dan layanan yang dibutuhkan (nama endpoint bersifat rencana):

| Data / Fungsi | Contoh endpoint | Kebutuhan terkait | Menggantikan |
|:--------------|:----------------|:------------------|:-------------|
| Masuk dan token sesi | `POST /auth/login` | F-01 | Login simulasi |
| Absen masuk dan pulang | `POST /absensi`, `PATCH /absensi/{id}` | F-02, F-03 | Daftar `_daftar` di memori |
| Riwayat kehadiran per bulan | `GET /absensi?bulan=...` | F-06 | Data awal statis |
| Pengiriman absen yang tertunda | `POST /absensi/sinkron` | F-05 | Tombol kirim simulasi |
| Titik kerja dan jadwal shift | `GET /lokasi`, `GET /jadwal` | F-04 | Konstanta `batasJamMasuk` dan lokasi manual |
| Pengajuan dan keputusan izin | `POST /izin`, `GET /izin`, `PATCH /izin/{id}` | F-07 sampai F-09 | Belum ada |
| Kehadiran tim hari ini | `GET /tim/kehadiran` | F-10 | Belum ada |

Layanan backend yang dibutuhkan: autentikasi, layanan absensi, layanan izin dan persetujuan, serta master data pegawai, lokasi, dan jadwal yang dikelola admin SDM, dengan database di sisi server. Di aplikasi, data akan dibaca melalui permintaan HTTP asinkron (`Future`), dengan penanganan kondisi memuat, gagal, dan kosong. Persistensi lokal tetap diperlukan agar F-05 (absen tanpa jaringan) terpenuhi sepenuhnya.

## 7. Refleksi Pembelajaran Tengah Semester

Saya memahami bahwa aplikasi Flutter tersusun dari widget bersarang seperti `MaterialApp`, `Scaffold`, `Column`, dan `ListView.builder`, dan tampilan selalu dibangun ulang dari data yang dipegang `State`. Pengelolaan state dengan `setState` terlihat sederhana, tetapi setiap perubahan data harus dibungkus `setState` dan dikenali lewat `id` agar tampilan tetap sinkron serta operasi ubah dan hapus tidak mengenai data yang salah. Tantangan terbesar saya adalah menjaga konsistensi antara dokumen kebutuhan, rancangan, dan kode, misalnya ketika operasi hapus harus diturunkan dari kebutuhan absen tanpa jaringan. Karena itu saya belajar menelusuri setiap fitur kembali ke kebutuhan dan mencatat setiap keputusan beserta alasannya.

---

