# Tes Konsep UTS 

| | |
|:--|:--|
| **Nama** | Agil Putra Perdiana |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita (Peminjaman Ruang/Laboratorium Kampus) |

## Soal 1 — Konsep Aplikasi Bergerak dalam SI
1. **Konektivitas terbatas**: Aplikasi mobile dapat menyimpan data sementara secara lokal (offline). *Contoh*: Mahasiswa dapat mengisi draf formulir pengajuan surat saat jaringan kampus sedang buruk, lalu mengirimnya saat sinyal kembali.
2. **Layar kecil dan interaksi sentuh**: Informasi harus dikemas ringkas dan tombol berukuran besar. *Contoh*: Halaman daftar surat menggunakan `ListView` agar mudah di-scroll dengan jempol, dan tombol "Ajukan" dibuat besar agar tidak salah tekan.
3. **Konteks bergerak (mobile)**: Pengguna dapat mengakses layanan dari mana saja. *Contoh*: Mahasiswa tidak perlu mengantre di loket, mereka bisa mengecek status pengajuan surat langsung dari ponsel saat sedang di angkutan kampus.

## Soal 2 — Dasar Pemrograman Dart
- `List<String> daftarSurat = []`: Mendeklarasikan variabel bernama `daftarSurat` bertipe List yang hanya bisa menampung data teks (String), dalam keadaan kosong.
- `String jenis`: Parameter input yang wajib diberikan saat fungsi `tambahSurat` dipanggil, memastikan data yang masuk adalah teks.
- `jenis.isEmpty`: Fungsi untuk mengecek apakah string yang dimasukkan tidak memiliki karakter (kosong).
- `return` pada kondisi error: Menghentikan eksekusi fungsi saat itu juga agar kode di bawahnya (proses penambahan) tidak dijalankan.
- `daftarSurat.add(jenis)`: Menambahkan data string baru ke dalam antrean terakhir List.
- Perulangan `for`: Digunakan untuk mencetak setiap isi List satu per satu berdasarkan indeksnya (dari 0 sampai panjang list-1).

**Kesalahan umum bila validasi isEmpty dihapus**: Data kosong (string kosong) akan tetap masuk ke dalam List. Hal ini menyebabkan tampilan aplikasi menjadi aneh (baris kosong) dan menyebabkan error saat data kosong tersebut diproses ke database.

## Soal 3 — Struktur Flutter dan Widget
- `MaterialApp`: Widget tingkat tertinggi (root) yang mengatur tema, routing, dan konfigurasi dasar aplikasi Material Design.
- `Scaffold`: Menyediakan struktur dasar halaman (menentukan posisi AppBar di atas, body di tengah, dan FAB di kanan bawah).
- `AppBar`: Menampilkan judul halaman ("Daftar Surat") di bagian atas layar.
- `Column`: Menyusun widget anaknya secara vertikal (dari atas ke bawah).
- `Text`: Menampilkan teks statis ("Pilih jenis surat").
- `ListView.builder`: Menampilkan daftar item secara dinamis dan bisa digulir (scrollable).

**Masalah bila `ListView.builder` di dalam `Column` tanpa `Expanded`**:
- **Penyebab**: `Column` tidak membatasi tinggi anak-anaknya, sedangkan `ListView` mencoba mengambil tinggi tak terbatas (*infinite height*). Akibatnya muncul error *RenderFlex overflowed*.
- **Perbaikan**: Bungkus `ListView.builder` dengan widget `Expanded(child: ListView.builder(...))` agar ListView mengambil sisa ruang yang tersedia di dalam Column.

## Soal 4 — Analisis Kebutuhan dan User Flow
| No. | Permintaan | Fungsional/Nonfungsional | Prioritas MoSCoW | Alasan |
|:---:|:-----------|:-------------------------|:----------------:|:-------|
| 1 | Mengajukan surat | Fungsional | Must Have | Tanpa fitur ini, aplikasi tidak berguna karena tidak bisa mengajukan. |
| 2 | Melihat status | Fungsional | Should Have | Penting, tapi aplikasi masih bisa berjalan (walau pengguna buta status) jika fitur ini ditunda. |
| 3 | Notifikasi | Nonfungsional | Could Have | Fitur tambahan yang bagus, tapi tidak wajib untuk fungsi dasar. |

**User flow untuk kebutuhan Must (Mengajukan surat)**:
1. Mahasiswa membuka aplikasi.
2. Mahasiswa melihat daftar surat.
3. Mahasiswa memilih jenis surat.
4. Mahasiswa mengisi form data diri.
5. Sistem memvalidasi form.
6. Mahasiswa menekan tombol "Kirim".
7. Sistem menampilkan pesan sukses.

## Soal 5 — UI/UX Mobile
1. **Prinsip: Target Sentuh (Touch Target)**.
   *Keputusan desain*: Membuat tombol "Ajukan" berukuran besar dan ikon status yang jelas.
   *Alasan*: Mahasiswa menggunakan jempol, jika tombol terlalu kecil, sering terjadi salah tekan (*fat finger*).
2. **Prinsip: Hierarki Visual**.
   *Keputusan desain*: Menebalkan judul surat dan memberi warna berbeda pada teks status (misal: hijau untuk disetujui).
   *Alasan*: Dalam sesi penggunaan singkat, mahasiswa bisa langsung memindai status tanpa harus membaca detail.
3. **Prinsip: Feedback**.
   *Keputusan desain*: Menampilkan indikator loading atau animasi saat tombol "Ajukan" ditekan.
   *Alasan*: Memberi tahu pengguna bahwa proses sedang berjalan, mencegah mereka menekan tombol berulang kali.

## Soal 6 — Navigasi dan Interaksi
- `push`: Digunakan untuk berpindah halaman secara langsung (misal ke halaman form) dengan membawa data objek yang spesifik (jika menggunakan `MaterialPageRoute`).
- `pushNamed`: Digunakan untuk berpindah halaman berdasarkan nama route yang sudah didaftarkan di `MaterialApp` (misal: `Navigator.pushNamed(context, '/form')`).
- `pop`: Digunakan untuk kembali ke halaman sebelumnya (misal setelah form berhasil dikirim).

**Pengiriman data jenis surat ke halaman form**: Menggunakan parameter `arguments` pada `Navigator.pushNamed(context, '/form', arguments: surat)`. Di halaman form, data dibaca menggunakan `ModalRoute.of(context)?.settings.arguments`.

**Feedback setelah form dikirim**: Menampilkan widget `SnackBar` di bagian bawah layar bertuliskan "Pengajuan berhasil dikirim" sebelum memanggil `Navigator.pop()`.

## Soal 7 — Model Data dan State
- **Mengapa final**: Agar data yang sudah dibuat tidak bisa diubah secara sembarangan (immutable). Jika ingin mengubah status, kita membuat objek baru (menggantikan objek lama).
- **Mengapa id wajib**: Sebagai kunci unik (Primary Key) untuk membedakan satu pengajuan dengan pengajuan lain, terutama saat melakukan Update atau Delete.
- **Perbedaan Stateless vs Stateful**: `StatelessWidget` bersifat statis (tidak berubah). `StatefulWidget` bisa berubah karena memiliki state dan `setState`.
- **Halaman daftar menggunakan**: `StatefulWidget`. *Alasan*: Daftar harus bisa diperbarui secara dinamis saat ada data baru ditambahkan atau dihapus.
- **Fungsi setState**: Memberi tahu Flutter bahwa ada perubahan data di dalam state, sehingga Flutter akan merender ulang UI.
- **Jika tanpa setState**: Data di dalam List akan berubah, tetapi tampilan di layar tidak akan pernah diperbarui.

## Soal 8 — CRUD Lokal
| Operasi | Method List / mekanisme |
|:--------|:------------------------|
| Create  | `List.add()` |
| Read    | `ListView.builder` (membaca index) |
| Update  | `List[index] = objekBaru` (setelah mencari index via `indexWhere`) |
| Delete  | `List.removeWhere()` atau `List.removeAt()` |

**Mengapa id digunakan sebagai kunci**: Karena `id` bersifat unik dan tetap. 
**Konsekuensi bila index digunakan**: Jika index digunakan sebagai kunci, saat kita menghapus data di urutan ke-1, maka data urutan ke-2 akan bergeser menjadi urutan ke-1. Jika kita ingin menghapus data urutan ke-2, kita justru akan menghapus data yang salah.

## Soal 9 — Persistensi Data Lokal
- **Perbedaan in-memory dan persistensi**: In-memory (List biasa) hanya menyimpan data selama aplikasi berjalan; jika aplikasi ditutup, data hilang. Persistensi (`shared_preferences`) menyimpan data ke penyimpanan fisik HP, sehingga data tetap ada meski aplikasi ditutup.
- **Mengapa asinkron (Future)**: Karena proses baca/tulis ke memori perangkat membutuhkan waktu, aplikasi tidak boleh membeku (freeze) menunggu proses tersebut selesai.
- **Jika await diabaikan**: Perintah selanjutnya akan dieksekusi sebelum data selesai disimpan. Jika aplikasi tiba-tiba ditutup, data bisa hilang/corrupt.
- **In-memory cukup**: Menyimpan data sementara untuk filter pencarian di satu halaman.
- **Persistensi mutlak**: Menyimpan sesi login pengguna (token) atau menyimpan daftar riwayat agar tidak hilang saat HP di-restart.

## Soal 10 — Integrasi Konsep Lintas Pertemuan
1. **Arsitektur**: Aplikasi Mobile (Flutter) berkomunikasi dengan Backend (REST API) via HTTP Request. Backend terhubung ke Database. Untuk mendukung *offline mode*, aplikasi mobile menyimpan cache data terakhir di penyimpanan lokal (seperti `shared_preferences` atau SQLite).
2. **Kebutuhan Must Have**: 
   - F-01: Mahasiswa dapat mencari katalog buku.
   - F-02: Mahasiswa dapat meminjam buku.
   - *Alur*: Buka Aplikasi -> Cari Buku -> Klik Buku -> Klik Pinjam -> Konfirmasi -> Selesai.
3. **Struktur Komponen**: Halaman Katalog menggunakan `Scaffold` + `ListView.builder`. Halaman Form menggunakan `Scaffold` + `Form`. Navigasi antar halaman menggunakan `Navigator.pushNamed`.
4. **Data & State**: Model `Buku` (`id`, `judul`, `penulis`, `stok`).
   - Create (Meminjam): Menambahkan objek ke `List<Peminjaman>` menggunakan `setState`.
   - Read (Riwayat): Menampilkan `List<Peminjaman>` di halaman riwayat menggunakan `ListView.builder`.