# Jawaban Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak (Pertemuan 14 — CPMK-5)

---

### Soal 1 — Integrasi Fitur

**Mengapa integrasi fitur memerlukan satu model data yang dipakai bersama?**
Satu model data bersama (seperti `DetailPeminjamanModel` yang memuat `id`, identitas anggota, status `StatusTransaksiPustaka`, dan objek `BerkasPengajuanModel`) bertindak sebagai kontrak struktur data tunggal (*single contract*) lintas halaman. Dengan satu model bersama, objek transaksi yang dipilih dari halaman daftar dapat langsung diteruskan ke halaman detail dan diperbarui pada halaman pengajuan berkas tanpa perlu konversi ulang yang rawan kesalahan.

**Risiko apabila setiap halaman memiliki model sendiri:**
1. **Inkonsistensi State dan Data:** Perubahan status transaksi atau berkas yang diunggah pada satu halaman tidak otomatis tercermin pada halaman lain karena masing-masing menyimpan salinan dengan struktur berbeda.
2. **Duplikasi Kode & Mapping Berulang:** Pengembang harus menulis fungsi pemetaan (*mapper*) antar-model di setiap perpindahan halaman (`Navigator.push`/`pop`), yang memperbesar peluang terjadinya *bug* tipe data atau kehilangan atribut (misalnya atribut `id` atau lampiran tertinggal saat dikonversi).
3. **Sulit Dipelihara:** Jika terjadi penambahan atribut baru pada entitas bisnis (misalnya `lamaPinjamHari`), perubahan harus dilakukan di banyak kelas model terpisah.

---

### Soal 2 — Sumber Data

**Pengertian Satu Sumber Data (*Single Source of Truth*):**
Satu sumber data berarti seluruh data bisnis utama berasal dari satu lapisan penyedia data terpusat (kelas *Service*), bukan diambil atau dimanipulasi secara terpisah-pisah di banyak widget.

**Hubungan antara Service, State Halaman, dan Widget:**
1. **Service (`PerpustakaanIntegrasiService` / `BerkasPerangkatService`):** Bertanggung jawab berkomunikasi dengan sumber eksternal (REST API atau sistem berkas perangkat), memvalidasi serta mengubah data mentah menjadi model terstruktur (`DetailPeminjamanModel`).
2. **State Halaman (`StatefulWidget` / `State`):** Memanggil *service*, menyimpan daftar atau objek model aktif di memori, serta mengelola status antarmuka (`_sedangMemuat`, `_pesanError`, dan hasil pembaruan dari halaman anak melalui `setState()`).
3. **Widget (UI):** Bersifat deklaratif dan hanya merender tampilan berdasarkan nilai *state* halaman saat ini serta meneruskan aksi pengguna (seperti klik kartu atau tombol filter) kembali ke pengendali *state*.

---

### Soal 3 — Tata Letak Responsif

**Kapan `LayoutBuilder` lebih tepat digunakan daripada `MediaQuery.sizeOf`?**
`LayoutBuilder` lebih tepat digunakan ketika tata letak sebuah komponen bergantung pada **ruang lebar aktual yang tersedia bagi widget induknya (*parent constraints*)**, bukan ukuran layar perangkat secara keseluruhan. `MediaQuery.sizeOf(context)` selalu mengembalikan ukuran penuh jendela layar, sehingga kurang akurat apabila widget berada di dalam panel terpisah (*split view*), dialog, kartu, atau area dengan *padding* dan *sidebar* tertentu.

**Contoh penerapan pada halaman daftar dan detail:**
Pada `HalamanDaftarPeminjaman`, `LayoutBuilder` membaca `constraints.maxWidth` pada area konten utama: ketika lebar tersedia `400 px` (`< 700 px`), tampilan dirender sebagai `ListView` 1 kolom agar teks judul buku dan NIM terbaca lega tanpa *overflow*; ketika melebar menjadi `900 px` (`>= 700 px`), tampilan otomatis beralih menjadi `GridView` 2 kolom. Pada `HalamanDetailPeminjaman`, `ConstrainedBox(maxWidth: 720)` membatasi lebar kartu detail agar tetap proporsional di tengah layar lebar.

---

### Soal 4 — Keadaan Antarmuka

**Mengapa keadaan kosong, keadaan gagal, dan keadaan memuat perlu dibedakan?**
1. **Keadaan Memuat (*Loading*):** Memberi sinyal bahwa aplikasi sedang bekerja mengambil data dari jaringan sehingga pengguna bersabar menunggu dan tidak menekan tombol berulang kali.
2. **Keadaan Kosong (*Empty*):** Menunjukkan bahwa sistem berjalan normal dan permintaan berhasil, tetapi memang belum ada data yang cocok (misalnya belum ada transaksi pada filter status tertentu), sehingga pengguna diarahkan untuk mengatur ulang filter atau menambah data.
3. **Keadaan Gagal (*Error*):** Memberi tahu bahwa terjadi gangguan teknis (seperti koneksi terputus atau izin ditolak) sehingga pengguna perlu melakukan tindakan pemulihan seperti menekan tombol **Coba Lagi**.

**Akibat jika ketiganya ditampilkan dengan pesan yang sama:**
Pengguna akan kebingungan membedakan apakah aplikasi masih memproses data, datanya memang kosong, atau sedang mengalami gangguan jaringan. Akibatnya, pengguna bisa mengira aplikasi rusak saat data sebenarnya masih dimuat, atau terus menunggu tanpa menekan tombol **Coba Lagi** ketika jaringan sebenarnya sudah gagal.

---

### Soal 5 — Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar beserta target praktis dan penerapannya pada aplikasi perpustakaan:
1. **Ukuran Target Sentuh Minimal (`48 x 48 piksel`):**
   - **Target Praktis:** Seluruh elemen interaktif (tombol simpan, tombol pilih berkas, ikon *refresh*, dan chip filter) memiliki luas area sentuh minimal `48 dp/px` agar mudah ditekan tanpa salah klik.
   - **Penerapan:** Mengatur `minimumSize: const Size.fromHeight(48)` pada `FilledButton`/`OutlinedButton`, `constraints: const BoxConstraints(minWidth: 48, minHeight: 48)` pada `IconButton`, dan `MaterialTapTargetSize.padded` pada `ChoiceChip`.
2. **Label Semantik pada Ikon (`tooltip` / `semanticLabel`):**
   - **Target Praktis:** Setiap ikon tanpa teks pendamping wajib memiliki deskripsi teks yang dapat dibaca oleh pembaca layar (*screen reader* seperti TalkBack/VoiceOver).
   - **Penerapan:** Menambahkan `tooltip: 'Muat Ulang Data API'` pada `IconButton` AppBar serta `semanticLabel: 'Buka Detail'` pada `Icon(Icons.chevron_right)` di setiap kartu transaksi.
3. **Kontras Warna Teks dan Latar Belakang:**
   - **Target Praktis:** Rasio kontras teks terhadap latar belakang memenuhi standar keterbacaan (minimal `4.5:1` untuk teks normal) dan tidak bergantung pada warna semata untuk menyampaikan status.
   - **Penerapan:** Menggunakan pasangan warna terstandar dari `Theme.of(context).colorScheme` (seperti `primaryContainer` dengan `onPrimaryContainer`) serta menampilkan label teks status secara eksplisit di dalam `Chip`.

---

### Soal 6 — Candidate Release

**Komponen utama dalam Catatan Rilis (*Release Notes*) Candidate Release:**
1. **Nomor Versi & Tanggal Build** (misalnya `1.0.0-rc.1`).
2. **Target Platform & Lingkungan Runtime** (versi Flutter, Dart, Web Chrome, dan Emulator/APK Android).
3. **Daftar Fitur Utama yang Terintegrasi.**
4. **Perbaikan dan Penyempurnaan pada Versi Ini** (perbaikan bug dan UI/UX).
5. **Batasan Pengujian / Masalah yang Diketahui (*Known Limitations*).**
6. **Petunjuk Menjalankan / Memasang Aplikasi.**

**Mengapa versi bertanda `rc` (*Release Candidate*) perlu dicatat dan diuji oleh pihak lain sebelum dinyatakan final?**
Label `rc` menandakan bahwa seluruh fitur inti sudah terintegrasi dan siap menjadi kandidat rilis produksi, tetapi masih membutuhkan validasi akhir di luar lingkungan pengembang. Catatan rilis memberi panduan jelas mengenai fitur yang harus diuji dan batasan yang sudah diketahui, sementara pengujian oleh pihak lain (dosen, penguji, atau pengguna penerima) membantu menemukan *bug* alur, ketidaksesuaian instruksi, atau masalah tampilan pada perangkat berbeda yang sering luput dari sudut pandang pembuat kode sebelum versi final (`1.0.0`) dirilis.