# Tugas 3 — Halaman Aplikasi Sederhana

| | |
|:--|:--|
| **Nama** | Agil Putra |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita (Peminjaman Ruang/Laboratorium Kampus) |

## 1. Deskripsi Halaman
Halaman ini merupakan halaman utama aplikasi **RuangKita** yang berfungsi untuk menampilkan daftar ruangan atau laboratorium yang ada di kampus. Antarmuka dibangun menggunakan `Scaffold` dengan `AppBar` berjudul "RuangKita". Bagian `body` disusun menggunakan `Column` yang berisi judul halaman dan sebuah `ListView.builder` yang dibungkus `Expanded`. Setiap item ruangan ditampilkan dalam widget `Card` dan `ListTile`. Di dalam `ListTile`, terdapat `Row` pada bagian `trailing` untuk menampilkan *badge* status ketersediaan ruangan (Tersedia/Digunakan/Dipesan) dengan warna yang berbeda-beda (hijau untuk tersedia, merah untuk tidak). Terdapat juga tombol tambah (`FloatingActionButton`) di pojok kanan bawah.

## 2. Data yang Ditampilkan
Aplikasi ini menampilkan 5 entri data statis ruangan:
1. Laboratorium Komputer 1 (30 Orang) - Tersedia
2. Ruang Kuliah 302 (40 Orang) - Digunakan
3. Laboratorium Jaringan (25 Orang) - Tersedia
4. Auditorium Kampus (100 Orang) - Dipesan
5. Ruang Rapat Dosen (15 Orang) - Tersedia

## 3. Widget yang Digunakan
Sesuai dengan ketentuan minimal 3 layout, halaman ini menggunakan:
- **`Column`**: Sebagai layout vertikal utama pada `body`.
- **`ListView.builder`**: Untuk menampilkan daftar ruangan secara dinamis dan bisa digulir (scrollable).
- **`Row`**: Untuk menyusun ikon dan teks pada `ListTile`, serta menampung *badge* status.
- **`Padding`**: Memberikan jarak pada judul halaman.
- **`Expanded`**: Memastikan `ListView` tidak mengalami *RenderFlex overflow* di dalam `Column`.

## 4. Refleksi
Widget layout yang paling sulit saya rangkai adalah saat menyusun `Row` di dalam `trailing` pada `ListTile`. Saya harus memastikan bahwa teks dan *badge* status tidak meluap (overflow) ketika nama ruangan terlalu panjang. Saya harus menggunakan `Container` dengan `padding` dan `BoxDecoration` agar *badge* status terlihat rapi menyerupai tombol label. Selain itu, membungkus `ListView` dengan `Expanded` di dalam `Column` juga menantang, namun hal ini berhasil saya atasi agar daftar ruangan bisa digulir dengan lancar.

## 5. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka tata letak (layout) menggunakan kombinasi `Column`, `Row`, dan `ListView.builder`, serta membantu menyusun logika *conditional styling* pada widget `Container` untuk menampilkan warna status ruangan (Tersedia/Digunakan) di dalam `ListTile`. ChatGPT juga membantu memberikan solusi agar `ListView` tidak mengalami *RenderFlex overflow* saat dimasukkan ke dalam `Column` dengan menggunakan `Expanded`. Seluruh kode, pengujian di browser Chrome, dan pengambilan tangkapan layar (screenshot) diverifikasi secara langsung oleh penulis.