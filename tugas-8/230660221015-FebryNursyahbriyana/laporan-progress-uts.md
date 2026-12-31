# Laporan Progress Project UTS (Milestone M4)

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA  |
| **Domain SI** | Kantin Kampus (Multi-Vendor Food Ordering) |
| **Judul Aplikasi** | KampusFood |
| **Tautan Repository** | ? |

## 1. Ringkasan Eksekutif Project
Aplikasi KampusFood adalah aplikasi mobile yang dirancang untuk mempermudah mahasiswa dalam memesan makanan dari berbagai mitra pedagang di sekitar kampus. Masalah utamanya adalah waktu istirahat mahasiswa yang terbatas namun harus berhadapan dengan antrean panjang atau harus berkeliling mencari makan. Solusi mobile dipilih karena memungkinkan mahasiswa memesan secara *real-time* langsung dari ponsel, memanfaatkan interaksi layar sentuh untuk pemesanan cepat, dan memantau status pesanan tanpa harus menunggu di depan toko.

## 2. Ketercapaian Milestone (M1 s.d. M3)

| Milestone | Deliverable | Status | Catatan / Bukti |
|:---|:---|:---|:---|
| M1: Kebutuhan | Dokumen kebutuhan + User Flow | Selesai | Tersedia di Tugas 4 (`dokumen-kebutuhan.md`) |
| M2: UI/UX | Wireframe + Navigasi | Selesai | Tersedia di Tugas 5 & 6 (`wireframe.png`, `navigation-flow.md`) |
| M3: MVP Awal | Model data + CRUD lokal | Selesai | Tersedia di Tugas 7 (`crud-lokal.dart`) |

## 3. Matriks Kebutuhan ke Implementasi

| ID Kebutuhan | Deskripsi Kebutuhan | Prioritas | Halaman Pemenuh | Operasi Data Terkait |
|:---|:---|:---:|:---|:---|
| F-01 | Melihat daftar mitra pedagang | Must | Halaman Beranda | Read |
| F-02 | Mencari nama toko/menu | Must | Halaman Beranda (AppBar) | - (Filter UI) |
| F-03 | Memasukkan menu ke keranjang | Must | Halaman Detail Toko | Create |
| F-04 | Melakukan checkout pesanan | Must | Halaman Form Checkout | Create |
| F-05 | Melacak status & riwayat pesanan | Must | Halaman Riwayat Pesanan | Read, Update, Delete |

## 4. Tangkapan Layar Aplikasi Berjalan
*(Kamu bisa melampirkan gambar-gambar yang sudah kamu screenshot di tugas sebelumnya, atau screenshot ulang aplikasi `crud-lokal.dart`)*
1. **Halaman Utama:** `screenshot-daftar.png` (Dari Tugas 7)
2. **Halaman Form:** `screenshot-feedback.png` (Dari Tugas 6)
3. **Dialog Konfirmasi:** `screenshot-hapus.png` (Dari Tugas 7)

## 5. Kendala dan Solusi Teknis

| No. | Kendala | Cara Mengatasinya |
|:---:|:---|:---|
| 1 | Terjadi `RenderFlex Overflow` saat menaruh list menu di halaman detail toko. | Membungkus widget `ListView` dengan `Expanded` di dalam `Column` agar tingginya menyesuaikan sisa layar. |
| 2 | Data keranjang hilang saat pindah halaman dari toko ke form checkout. | Menggunakan variabel `List` global sementara untuk menyimpan data keranjang agar bisa diakses lintas halaman sebelum disimpan permanen. |

## 6. Rencana Pengembangan Milestone M5 (REST API)
Pada Milestone M5, aplikasi akan diintegrasikan dengan backend melalui REST API. Data seperti daftar mitra pedagang dan daftar menu tidak lagi di-*hardcode*, melainkan diambil secara dinamis menggunakan HTTP Request (JSON). Selain itu, proses Checkout pesanan akan mengirimkan data POST ke server agar pesanan masuk ke database backend secara *real-time*.

## 7. Refleksi Pembelajaran Tengah Semester
Selama mengerjakan project dari Minggu 1 hingga 7, saya menyadari bahwa membangun aplikasi tidak hanya soal menulis kode agar tampil di layar, tetapi sangat bergantung pada perancangan arsitektur state dan alur data yang tepat. Kesulitan terbesar saya adalah menjaga konsistensi data antar layar (seperti membawa data keranjang) sebelum mengenal sistem database. Ke depannya, pemahaman tentang pemisahan komponen UI (Widget) dan manajemen state akan sangat membantu saya saat mengintegrasikan aplikasi ini dengan backend API.

## 8. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: Chat GPT — membantu dalam menyusun struktur kode navigasi, implementasi CRUD lokal, dan merapikan dokumen laporan; seluruh hasil telah diverifikasi dan dipahami oleh penulis.