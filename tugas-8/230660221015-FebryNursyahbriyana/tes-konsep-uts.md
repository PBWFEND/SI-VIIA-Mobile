# Tes Konsep UTS — Feby Nursyahbriyana 230660221015

## Soal 1 — Konsep Aplikasi Bergerak dalam SI
1. **Karakteristik: Konteks Bergerak**
   **Contoh penerapan:** Mahasiswa dapat mengajukan surat keterangan aktif kuliah langsung dari mana saja (misalnya saat sedang di kelas atau di perpustakaan) tanpa harus datang ke loket administrasi.
2. **Karakteristik: Sesi Penggunaan Singkat**
   **Contoh penerapan:** Antarmuka aplikasi harus dibuat sederhana dan form pengisian surat harus sesingkat mungkin, sehingga pengajuan bisa selesai dalam hitungan menit di sela-sela jam kuliah.
3. **Karakteristik: Konektivitas Terbatas**
   **Contoh penerapan:** Aplikasi dapat menyimpan draft formulir pengajuan surat secara lokal di perangkat. Jika sinyal internet di area kampus lemah, mahasiswa tidak kehilangan data yang sudah diketik dan bisa mengirimnya nanti saat koneksi stabil.

## Soal 2 — Dasar Pemrograman Dart
- `List<String> daftarSurat = []`: Mendeklarasikan variabel berupa list kosong yang hanya bisa menampung tipe data String (teks).
- Parameter `String jenis`: Menerima input teks (nama jenis surat) saat fungsi dipanggil.
- `jenis.isEmpty`: Mengecek apakah teks yang dimasukkan kosong atau tidak.
- `return` pada kondisi error: Menghentikan eksekusi fungsi saat itu juga agar data kosong tidak diproses lebih lanjut.
- `daftarSurat.add(jenis)`: Menambahkan data jenis surat yang valid ke dalam list.
- Perulangan `for`: Menampilkan seluruh data dalam list satu per satu berdasarkan urutan index-nya.
**Kesalahan umum bila isEmpty dihapus:** Aplikasi akan menyimpan data kosong (`""`) ke dalam list, sehingga data yang ditampilkan di layar menjadi kosong atau menyebabkan error saat diproses ke database.

## Soal 3 — Struktur Flutter dan Widget
- `MaterialApp`: Widget akar yang mengatur tema dan konfigurasi global aplikasi.
- `Scaffold`: Menyediakan struktur dasar halaman (seperti AppBar dan Body).
- `AppBar`: Menampilkan judul di bagian atas layar.
- `Column`: Menyusun widget anak secara vertikal (dari atas ke bawah).
- `Text`: Menampilkan teks statis di layar.
- `ListView.builder`: Menampilkan daftar item secara dinamis dan bisa di-scroll.
**Masalah tanpa Expanded:** Akan muncul error `RenderFlex overflowed`. 
**Penyebab:** `Column` mencoba memuat semua isi `ListView` secara vertikal tanpa batas tinggi yang jelas, melebihi ukuran layar HP.
**Perbaikan:** Bungkus `ListView` dengan widget `Expanded` di dalam `Column`.

## Soal 4 — Analisis Kebutuhan dan User Flow
| No. | Permintaan | Fungsional/Nonfungsional | Prioritas | Alasan |
|:---:|:---|:---|:---:|:---|
| 1 | Ajukan surat | Fungsional | Must | Fitur inti aplikasi. Tanpa ini, aplikasi tidak ada gunanya. |
| 2 | Lihat status | Fungsional | Should | Penting agar mahasiswa tidak cemas, tapi bisa ditunda jika waktu terbatas. |
| 3 | Notifikasi | Nonfungsional | Could | Fitur tambahan (nilai plus), bisa dikerjakan jika waktu masih ada. |

**User flow untuk Must (Ajukan surat):**
1. Mahasiswa membuka aplikasi.
2. Mahasiswa memilih menu "Ajukan Surat".
3. Mahasiswa memilih jenis surat yang diinginkan.
4. Mahasiswa mengisi form data diri.
5. Sistem memvalidasi input.
6. Sistem menampilkan notifikasi (SnackBar) berhasil.
7. Data pengajuan tersimpan dan muncul di riwayat.

## Soal 5 — UI/UX Mobile
1. **Prinsip: Hierarki Visual**
   **Keputusan desain:** Menggunakan ukuran font yang lebih besar dan tebal pada nama jenis surat, sedangkan status menggunakan teks berwarna (misal hijau untuk selesai, abu-abu untuk proses).
   **Alasan:** Memudahkan pengguna memindai 20 daftar surat dengan cepat tanpa harus membaca detail satu per satu.
2. **Prinsip: Target Sentuh**
   **Keputusan desain:** Memberikan area kosong (padding) yang cukup di sekitar tombol "Ajukan".
   **Alasan:** Mencegah pengguna salah menekan tombol yang berdekatan di layar kecil.
3. **Prinsip: Keterbacaan dan Kontras**
   **Keputusan desain:** Menggunakan latar belakang putih bersih dengan teks hitam pekat, serta warna yang kontras pada badge status.
   **Alasan:** Memastikan informasi tetap terbaca jelas di bawah paparan sinar matahari saat berada di luar ruangan.

## Soal 6 — Navigasi dan Interaksi
- `pushNamed`: Digunakan untuk pindah dari halaman daftar ke halaman form dengan mendaftarkan nama route di awal.
- `push`: Digunakan untuk membuka halaman detail status secara langsung membawa data objek.
- `pop`: Digunakan untuk kembali ke halaman sebelumnya (misal dari form kembali ke daftar) setelah aksi selesai.
**Pengiriman data:** Jenis surat dikirim menggunakan parameter `arguments` pada saat perpindahan halaman, lalu dibaca oleh halaman form untuk ditampilkan judulnya.
**Feedback:** Setelah form dikirim dan validasi berhasil, aplikasi menampilkan `SnackBar` di bawah layar (misal: "Pengajuan berhasil dikirim!").

## Soal 7 — Model Data dan State
- **Field final:** Agar data inti tidak bisa diubah sembarangan di tengah jalan, menjaga integritas data. Jika status berubah, lebih aman membuat objek baru dengan data yang diperbarui.
- **id wajib ada:** Sebagai kunci unik (Primary Key) untuk membedakan satu pengajuan dengan pengajuan lain, terutama saat melakukan update atau delete.
- **StatelessWidget vs StatefulWidget:** Halaman daftar pengajuan harus menggunakan `StatefulWidget` karena datanya dinamis. Jika ada data pengajuan baru yang ditambahkan, tampilan harus bisa berubah (diperbarui).
- **setState:** Memberi tahu Flutter bahwa ada perubahan data di dalam State, sehingga Flutter akan me-render ulang layar dengan data terbaru. Jika tidak dipanggil, layar tidak akan berubah meskipun data di belakang layar sudah bertambah.

## Soal 8 — CRUD Lokal
| Operasi | Method List / mekanisme |
|:---|:---|
| Create | `list.add(objekBaru)` |
| Read | `ListView.builder` membaca `list.length` dan index |
| Update | `list.indexWhere()` untuk mencari index, lalu ganti objek lama dengan objek baru. |
| Delete | `list.removeWhere((p) => p.id == id)` |
**Mengapa id sebagai kunci:** `id` bersifat tetap (tidak berubah) meskipun urutan data berubah.
**Konsekuensi jika pakai index:** Jika ada data yang dihapus, maka urutan index akan bergeser. Jika kita menghapus data berdasarkan index yang sudah bergeser, kita bisa saja menghapus data yang salah.

## Soal 9 — Persistensi Data Lokal
- **Perbedaan:** In-memory disimpan di RAM dan akan hilang saat aplikasi ditutup. Persistensi (`shared_preferences`) disimpan ke penyimpanan fisik HP, sehingga data tetap ada meski aplikasi ditutup.
- **Asinkron (Future):** Karena proses baca/tulis ke memori perangkat butuh waktu (meski singkat), kita tidak boleh memblokir jalannya UI aplikasi.
- **Jika await diabaikan:** Aplikasi mungkin akan ditutup sebelum proses penyimpanan selesai, sehingga data gagal tersimpan.
- **In-memory cukup:** Untuk data sementara seperti keranjang belanja (jika memang ingin di-reset tiap buka aplikasi).
- **Persistensi mutlak:** Untuk data user (login, profil) atau riwayat pesanan agar tidak hilang.

## Soal 10 — Integrasi Konsep Lintas Pertemuan
1. **Arsitektur:** Aplikasi Mobile (Flutter) menjadi frontend. Aplikasi terhubung ke API Backend melalui HTTP Request, dan Backend terhubung ke Database. Aplikasi juga memiliki penyimpanan lokal untuk *cache*.
2. **Kebutuhan & Alur:** 
   - Must 1: Melihat katalog buku. 
   - Must 2: Meminjam buku. 
   - Alur: Buka Aplikasi -> Lihat Katalog -> Pilih Buku -> Klik Pinjam -> Isi Form -> Sukses.
3. **Struktur Komponen:** Halaman Katalog menggunakan `Scaffold` + `ListView.builder`. Halaman Form menggunakan `Scaffold` + `Form`. Navigasi menggunakan `Navigator.pushNamed`.
4. **Data & State:** 
   - Model Buku: `id`, `judul`, `penulis`, `stok`.
   - Create (Pinjam): Mengurangi stok dan menambahkan data ke `List<Peminjaman>` menggunakan `setState`.
   - Read: Menampilkan daftar riwayat peminjaman dari `List<Peminjaman>` menggunakan `ListView.builder`.