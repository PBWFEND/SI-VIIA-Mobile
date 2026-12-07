# Jawaban Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA
- **Project:** SI Perpustakaan Kampus (Pengajuan Peminjaman Buku)

## Soal 1 — Integrasi Fitur
Integrasi fitur memerlukan satu model data yang dipakai bersama agar seluruh halaman (daftar, detail, form, dan filter) membaca struktur field dan tipe data yang identik. Apabila setiap halaman memiliki model sendiri, akan muncul risiko ketidakcocokan nama atau tipe field (misalnya satu halaman memakai `String status` sementara halaman lain memakai `int statusCode`), duplikasi logika konversi data, serta bug ketika objek dikirim antarhalaman.

## Soal 2 — Sumber Data
Satu sumber data (*single source of truth*) berarti seluruh operasi pengambilan, penambahan, pembaruan, dan penghapusan data berpusat pada satu service atau repository, bukan disimpan terpisah di masing-masing halaman. Hubungannya: **Service** mengelola penyimpanan dan pembaruan data; **State halaman** memanggil service dan menyimpan snapshot data terbaru untuk dirender; **Widget** hanya menampilkan state tersebut dan meneruskan aksi pengguna kembali ke state/service.

## Soal 3 — Tata Letak Responsif
`LayoutBuilder` lebih tepat daripada `MediaQuery.sizeOf` ketika keputusan susunan tata letak bergantung pada **ruang lebar yang tersedia pada widget induk**, bukan ukuran layar keseluruhan (misalnya ketika halaman berada di dalam panel split-screen atau dibatasi `ConstrainedBox`). Contohnya pada halaman daftar dan detail SI Perpustakaan Kampus: menggunakan `LayoutBuilder` dengan titik henti `constraints.maxWidth >= 720` untuk beralih dari susunan 1 kolom (400 px) ke 2 kolom daftar-detail berdampingan (900 px).

## Soal 4 — Keadaan Antarmuka
Keadaan **memuat**, **kosong**, dan **gagal** harus dibedakan karena masing-masing membutuhkan respons tindakan yang berbeda dari pengguna. Jika ketiganya ditampilkan dengan pesan yang sama, pengguna akan bingung apakah aplikasi sedang memproses data, memang belum ada data yang tersimpan, atau sedang terjadi gangguan jaringan sehingga pengguna tidak tahu harus menunggu, menambah data baru, atau menekan tombol **Coba Lagi**.

## Soal 5 — Aksesibilitas
1. **Target sentuh memadai** — *Target praktis:* minimal `48 x 48` piksel — *Cara menerapkan:* mengatur `minimumSize: const Size(48, 48)` pada tema tombol dan `BoxConstraints` pada `IconButton`.
2. **Kontras teks yang terbaca** — *Target praktis:* rasio kontras minimal `4.5:1` untuk teks normal — *Cara menerapkan:* menggunakan pasangan warna `ColorScheme` seperti `errorContainer` dengan `onErrorContainer`.
3. **Label aksi & makna non-warna** — *Target praktis:* setiap ikon interaktif memiliki label dan status tidak hanya mengandalkan warna — *Cara menerapkan:* menambahkan `tooltip` pada `IconButton` serta menampilkan teks label status (`Disetujui`, `Ditolak`).

## Soal 6 — Candidate Release
Komponen catatan rilis *candidate release* meliputi: **nomor versi**, **tanggal build**, **target platform**, **daftar fitur utama**, **perbaikan yang dilakukan**, **batasan pengujian**, **cara menjalankan**, serta **versi Flutter dan Dart**. Versi bertanda `rc` (*release candidate*) perlu dicatat dan diuji oleh pihak lain sebelum dinyatakan final untuk memastikan seluruh alur terintegrasi berjalan stabil di luar lingkungan pengembang, menemukan bug antarmuka atau alur yang terlewat, serta mendokumentasikan batasan yang diketahui secara transparan.