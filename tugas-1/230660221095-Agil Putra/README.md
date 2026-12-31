# Tugas 1 — Identifikasi Kebutuhan Aplikasi Bergerak

| | |
|:--|:--|
| **Nama** | Agil Putra Perdiana |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita (Peminjaman Ruang/Laboratorium Kampus) |

## 1. Deskripsi Sistem
Sistem yang akan dibangun adalah **RuangKita**, sebuah aplikasi mobile untuk mempermudah mahasiswa mengajukan peminjaman ruang kelas atau laboratorium untuk kegiatan belajar kelompok maupun organisasi. Pengguna utamanya adalah mahasiswa, dan pengguna lainnya adalah petugas administrasi gedung. Masalah nyata saat ini adalah proses peminjaman yang masih manual (harus datang ke loket atau via pesan WhatsApp), sehingga mahasiswa seringkali kebingungan apakah ruangan tersebut kosong atau sudah dipakai. Solusi ini cocok berbentuk aplikasi mobile karena peminjaman sering dilakukan secara **spontan** saat berada di kampus (konteks bergerak), dan aplikasi mobile menyajikan **sesi penggunaan singkat** di mana mahasiswa hanya butuh beberapa klik untuk mengecek jadwal dan mengajukan pinjaman dari mana saja.

## 2. Diagram Arsitektur
Berikut adalah diagram arsitektur sistem yang menggambarkan alur komunikasi antara aplikasi mobile, backend, dan database:

![Diagram arsitektur](diagram.png)

Alur komunikasinya: Aplikasi mengirim HTTP Request ke backend (misal: mengirim form pengajuan pinjam ruang), backend memproses dan menyimpannya ke database, lalu backend mengirim HTTP Response berupa data pengajuan atau status persetujuan ke aplikasi.

## 3. Tabel Kebutuhan

| No. | Permintaan | Pengguna | Karakteristik Mobile | Fitur Aplikasi | Materi Pemenuh |
|:---:|:-----------|:---------|:---------------------|:---------------|:---------------|
| 1 | Melihat daftar pengajuan peminjaman | Mahasiswa | Layar kecil: daftar ringkas | Halaman daftar (ListView) | Minggu 3 & 5 |
| 2 | Mengajukan peminjaman baru | Mahasiswa | Sesi singkat: form cepat | Form peminjaman | Minggu 6 & 7 |
| 3 | Memantau status (Menunggu/Disetujui) | Mahasiswa | Konektivitas terbatas | Integrasi REST API (GET) | Minggu 9 & 10 |
| 4 | Mengirim form peminjaman ke server | Mahasiswa | Interaksi sentuh | Integrasi REST API (POST) | Minggu 9 & 13 |
| 5 | Melampirkan surat izin (opsional) | Mahasiswa | Konteks bergerak | Kamera / Galeri | Minggu 11 |
| 6 | Notifikasi jika peminjaman disetujui | Mahasiswa | Sesi singkat | Notifikasi lokal | Minggu 11 |
| 7 | Mengelola persetujuan ruangan | Petugas | *(Di luar lingkup mobile)* | Backend / Web Admin | **Di luar lingkup** |

## 4. Bukti Environment Siap
- `flutter doctor -v` sebelum perbaikan: [`flutter-doctor/sebelum.png`](flutter-doctor/sebelum.png)
- `flutter doctor -v` sesudah perbaikan: [`flutter-doctor/sesudah.png`](flutter-doctor/sesudah.png)
- Aplikasi berjalan (target web Chrome): [`aplikasi.png`](aplikasi.png)

## 5. Refleksi
Fitur perangkat yang paling relevan untuk aplikasi RuangKita adalah **Notifikasi**. Notifikasi sangat dibutuhkan karena mahasiswa tidak perlu terus-menerus membuka aplikasi untuk mengecek apakah pengajuan peminjaman mereka sudah disetujui oleh petugas atau masih menunggu. Dengan notifikasi, mahasiswa bisa langsung tahu jika ruangan yang diajukan disetujui atau malah ditolak, sehingga mereka bisa segera mencari alternatif ruangan lain jika diperlukan.