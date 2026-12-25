# Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak

## 1. Mengapa integrasi fitur membutuhkan satu model data yang sama? Apa risikonya jika setiap halaman memiliki model sendiri?

Integrasi membutuhkan model data yang sama agar seluruh bagian aplikasi menggunakan struktur informasi yang konsisten. Pada aplikasi Penjualan Warung, model `Barang` menyimpan ID, nama, kategori, harga, stok, batas stok minimum, dan foto produk.

Jika setiap halaman memiliki model sendiri, struktur dan tipe data dapat berbeda. Akibatnya, data berisiko tidak sinkron dan dapat menimbulkan kesalahan ketika informasi dikirim atau diperbarui antarhalaman.

## 2. Jelaskan single source of data pada Flutter dan hubungan service, page state, serta widget.

*Single source of data* adalah prinsip menggunakan satu sumber data utama sebagai acuan agar informasi tidak berbeda antarbagian aplikasi.

- **Service:** menangani proses akses atau pengolahan data.
- **Page state:** mengelola data dan kondisi yang digunakan halaman.
- **Widget:** menampilkan informasi dan menerima interaksi pengguna.

Pada aplikasi Penjualan Warung, dashboard mengelola daftar barang menggunakan `setState`. Formulir mengembalikan data barang kepada dashboard, kemudian dashboard memperbarui daftar tersebut.

## 3. Kapan LayoutBuilder lebih tepat daripada MediaQuery.sizeOf? Berikan contoh pada halaman daftar dan detail.

`LayoutBuilder` lebih tepat digunakan ketika tata letak harus menyesuaikan ruang yang tersedia dari widget induknya.

Contohnya, halaman daftar barang dapat menampilkan satu kolom ketika ruang sempit dan beberapa kolom ketika ruang cukup lebar.

Sementara itu, `MediaQuery.sizeOf` lebih tepat ketika keputusan tampilan bergantung pada ukuran keseluruhan jendela aplikasi, misalnya mengatur padding berdasarkan lebar layar.

Pada halaman detail, foto dan informasi barang dapat ditampilkan bertumpuk pada layar sempit atau berdampingan pada layar lebar.

## 4. Mengapa kondisi empty, failure, dan loading perlu dibedakan? Apa dampaknya jika menggunakan pesan yang sama?

Ketiga kondisi tersebut memiliki arti berbeda:

- **Loading:** aplikasi sedang memproses atau mengambil data.
- **Empty:** belum ada data yang dapat ditampilkan.
- **Failure:** proses mengalami kegagalan.

Jika menggunakan pesan yang sama, pengguna akan kesulitan memahami kondisi aplikasi dan tindakan yang harus dilakukan. Pesan yang berbeda membantu pengguna mengetahui apakah harus menunggu, menambahkan data, atau mencoba kembali.

## 5. Sebutkan tiga pemeriksaan aksesibilitas dasar beserta target praktis dan penerapannya.

1. **Ukuran target sentuh:** tombol interaktif sebaiknya memiliki ukuran minimal 48 × 48 *logical pixels* agar mudah disentuh.
2. **Kontras teks:** teks normal sebaiknya memiliki rasio kontras minimal 4,5:1 terhadap latar belakang agar mudah dibaca.
3. **Label ikon:** ikon tindakan perlu memiliki label semantik atau *tooltip*, misalnya ikon hapus diberi keterangan "Hapus barang".

Pemeriksaan tambahan dapat mencakup ukuran teks yang dapat diperbesar, urutan fokus yang jelas, dan penggunaan informasi selain warna untuk membedakan status.

## 6. Apa saja komponen catatan rilis candidate release? Mengapa versi RC perlu dicatat dan diuji pihak lain sebelum final?

Catatan rilis *candidate release* memuat nama aplikasi, nomor versi, tanggal build, target platform, fitur utama, perbaikan, batasan yang diketahui, lingkungan pengembangan, serta petunjuk menjalankan dan menguji aplikasi.

RC merupakan kandidat rilis yang masih perlu diuji, bukan versi final. Pencatatan versi membantu melacak perubahan, sedangkan pengujian oleh pihak lain membantu menemukan masalah yang mungkin tidak ditemukan oleh pengembang sendiri.

Setelah perbaikan, versi kandidat dapat diperbarui, misalnya dari `1.0.0-rc.1` menjadi `1.0.0-rc.2`.