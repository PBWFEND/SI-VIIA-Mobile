# Laporan Progress Project UTS (Milestone M4)

| | |
|:--|:--|
| **Nama** | Agil Putra |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Peminjaman Ruang Laboratorium Kampus |
| **Judul Aplikasi** | RuangKita |

---

## 1. Ringkasan Eksekutif Project
Aplikasi **RuangKita** dirancang untuk mengatasi masalah proses peminjaman ruang kelas dan laboratorium di kampus yang masih manual (harus datang ke loket). Aplikasi ini memungkinkan mahasiswa melihat daftar ruangan yang tersedia, mengajukan peminjaman secara digital, dan memantau status pengajuan. Solusi mobile dipilih karena mahasiswa dapat mengajukan peminjaman secara spontan dari mana saja, menghemat waktu, dan mengurangi risiko bentrok jadwal.

## 2. Ketercapaian Milestone (M1 s.d. M3)

| Milestone | Deliverable | Status (Selesai / Sebagian) | Catatan / Bukti |
|:----------|:------------|:----------------------------|:----------------|
| M1: Kebutuhan | Dokumen kebutuhan + User Flow | Selesai | File `dokumen-kebutuhan.md` di folder Tugas 4 |
| M2: UI/UX | Wireframe + Navigasi | Selesai | File `wireframe.png` (Tugas 5) dan `form-interaksi.dart` (Tugas 6) |
| M3: MVP Awal | Model data + CRUD lokal | Selesai | File `crud-lokal.dart` di folder Tugas 7 |

## 3. Matriks Kebutuhan ke Implementasi

| ID Kebutuhan | Deskripsi Kebutuhan | Prioritas MoSCoW | Halaman Pemenuh | Operasi Data Terkait |
|:-------------|:-------------------|:----------------:|:----------------|:---------------------|
| F-01 | Mengajukan peminjaman ruang | Must | Halaman Form Pengajuan | Create |
| F-02 | Melihat daftar pengajuan | Must | Halaman Utama | Read |
| F-06 | Melihat status pengajuan | Must | Halaman Detail / Daftar | Read |
| F-05 | Menyetujui/menolak (Laboran) | Should | Halaman Dashboard | Update |
| F-04 | Menghapus pengajuan | Could | Halaman Utama | Delete |

## 4. Tangkapan Layar Aplikasi Berjalan
*(Catatan: Pastikan kamu sudah mengambil dan memasukkan 3 gambar ini ke dalam folder `tugas-8`)*
1. **Halaman utama / daftar data**: `screenshot-daftar.png`
2. **Halaman form pengisian data**: `screenshot-form.png`
3. **Dialog konfirmasi aksi**: `screenshot-hapus.png`

## 5. Kendala dan Solusi Teknis

| No. | Kendala | Cara Mengatasinya |
|:---:|:--------|:-------------------|
| 1 | Data dari halaman daftar tidak muncul di halaman detail saat menggunakan navigasi `arguments`. | Melakukan *type-checking* (`is`) dan menyediakan *conditional rendering* (jika data `null` tampilkan teks "Data tidak ditemukan"). |
| 2 | Bug saat menghapus data di tengah list karena menggunakan index. | Mengubah kunci operasi hapus dengan menggunakan `id` unik dari setiap objek, dan menggunakan fungsi `removeWhere`. |

## 6. Rencana Pengembangan Milestone M5 (REST API)
Pada Tugas 9 (M5), data statis dan data lokal akan diganti dengan data dari server (REST API). Aplikasi akan melakukan *fetching* (GET) daftar ruangan yang benar-benar tersedia dari database kampus, dan melakukan pengiriman data peminjaman (POST) ke server agar data dapat dilihat oleh petugas laboran secara *real-time*.

## 7. Refleksi Pembelajaran Tengah Semester
Selama 7 minggu pertama, saya belajar bahwa membangun aplikasi bukan hanya soal menulis kode UI, tetapi juga merancang alur pikir pengguna (User Flow) dan mengelola *state* data dengan hati-hati. Tantangan terbesar saya adalah saat mengelola data lokal (CRUD); di mana jika salah menggunakan kunci (index vs id), maka data yang diubah atau dihapus bisa salah sasaran. Memahami struktur widget dan alur data (dari form ke state, lalu ke UI) sangat membantu saya dalam menyelesaikan MVP aplikasi RuangKita ini.

## 8. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka model data, logika CRUD (Create, Read, Update, Delete), validasi form, serta dokumentasi laporan UTS. Seluruh kode dan penjelasan telah diuji dan diverifikasi oleh penulis.