# Jawaban Quiz Pertemuan 14
## Integrasi Project dan Penyempurnaan UI/UX

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 14

### 1. Integrasi Fitur

Menurut saya, integrasi fitur membutuhkan satu model data yang dipakai bersama supaya setiap halaman menggunakan bentuk dan susunan data yang sama. Dengan begitu, data yang ditampilkan pada halaman daftar, halaman detail, dan halaman lainnya tetap sesuai.

Jika setiap halaman memiliki model sendiri, bisa terjadi perbedaan nama atau tipe data. Contohnya, halaman daftar menyimpan harga sebagai angka, tetapi halaman detail menyimpannya sebagai teks. Perbedaan seperti ini dapat menyebabkan data tidak cocok, kesalahan saat mengambil atau mengirim data, dan pekerjaan menjadi lebih sulit ketika ada perubahan. Karena itu, model data bersama membantu aplikasi menjadi lebih konsisten dan mudah dirawat.

### 2. Sumber Data

Satu sumber data pada aplikasi Flutter berarti data utama dikelola dari satu tempat, sehingga bagian aplikasi tidak membuat atau menyimpan salinan data yang berbeda-beda tanpa pengaturan. Misalnya, data produk diambil melalui satu service yang berhubungan dengan API atau database.

Hubungan ketiganya dapat dijelaskan seperti berikut:

1. **Service** bertugas mengambil, mengirim, atau mengolah data dari sumber data, misalnya API.
2. **State halaman** menyimpan kondisi data yang sedang dibutuhkan halaman, misalnya data sedang dimuat, berhasil didapatkan, atau gagal diambil.
3. **Widget** bertugas menampilkan tampilan berdasarkan state tersebut.

Contohnya, halaman daftar produk meminta data melalui service. Selama data diambil, state menunjukkan proses memuat. Setelah data diterima, state diperbarui dan widget menampilkan daftar produk. Dengan cara ini, widget lebih fokus pada tampilan, sedangkan proses pengambilan data ditangani oleh service.

### 3. Tata Letak Responsif

Menurut pemahaman saya, `LayoutBuilder` lebih tepat digunakan ketika ukuran ruang yang tersedia untuk sebuah widget perlu diketahui. Sementara itu, `MediaQuery.sizeOf` lebih cocok jika kita membutuhkan ukuran layar perangkat secara keseluruhan.

Contohnya pada halaman daftar dan detail:

- **Halaman daftar:** Jika daftar berada di dalam area yang lebarnya bisa berubah, `LayoutBuilder` dapat digunakan untuk memeriksa lebar area tersebut. Saat ruang cukup lebar, daftar bisa ditampilkan dalam dua kolom. Jika sempit, daftar ditampilkan dalam satu kolom.
- **Halaman detail:** `LayoutBuilder` dapat digunakan untuk menyesuaikan susunan gambar dan informasi produk berdasarkan lebar area halaman. Pada ruang sempit, gambar dan informasi ditampilkan bertumpuk. Pada ruang lebar, keduanya dapat ditampilkan berdampingan.

Jadi, `LayoutBuilder` melihat batas ruang yang diterima widget, sedangkan `MediaQuery.sizeOf` melihat ukuran layar perangkat.

### 4. Keadaan Antarmuka

Keadaan memuat, kosong, dan gagal perlu dibedakan karena masing-masing menunjukkan kondisi yang berbeda.

- **Keadaan memuat (loading):** Aplikasi masih mengambil atau memproses data. Contohnya, aplikasi menampilkan indikator loading.
- **Keadaan kosong (empty):** Proses berhasil, tetapi belum ada data yang bisa ditampilkan. Contohnya, tulisan “Belum ada produk”.
- **Keadaan gagal (error):** Aplikasi tidak berhasil mengambil atau memproses data. Contohnya, muncul pesan “Gagal memuat data” dan tombol untuk mencoba lagi.

Jika ketiganya ditampilkan dengan pesan yang sama, pengguna akan bingung dan tidak tahu apa yang sedang terjadi. Pengguna bisa mengira datanya memang tidak ada, padahal sebenarnya koneksi internet sedang bermasalah atau aplikasi masih memuat data. Dengan membedakan ketiganya, pengguna lebih mudah memahami kondisi aplikasi dan mengetahui tindakan yang bisa dilakukan.

### 5. Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile menurut saya adalah:

1. **Ukuran teks dan keterbacaan**
   - **Target praktis:** Teks mudah dibaca dan tidak terpotong ketika ukuran teks perangkat diperbesar.
   - **Cara menerapkan:** Gunakan ukuran teks yang cukup jelas, hindari ukuran terlalu kecil, dan pastikan tata letak tetap menyesuaikan ketika pengguna mengubah ukuran teks.

2. **Ukuran tombol atau area sentuh**
   - **Target praktis:** Tombol mudah disentuh dan tidak terlalu berdekatan. Sebagai acuan praktis, area sentuh dapat dibuat sekitar 48 × 48 dp.
   - **Cara menerapkan:** Berikan tinggi dan lebar yang cukup pada tombol, serta jarak antar tombol agar pengguna tidak salah menekan.

3. **Kontras warna dan keterangan elemen**
   - **Target praktis:** Tulisan dapat dibedakan dengan jelas dari latar belakang, dan ikon atau gambar penting memiliki keterangan yang dapat dikenali pembaca layar.
   - **Cara menerapkan:** Gunakan kombinasi warna dengan kontras yang baik, jangan hanya mengandalkan warna untuk menyampaikan informasi, dan tambahkan label semantik seperti `Semantics` atau label yang sesuai pada elemen interaktif.

Pemeriksaan tersebut membantu aplikasi digunakan oleh lebih banyak orang, termasuk pengguna yang memiliki keterbatasan penglihatan atau kesulitan menggunakan layar sentuh.

### 6. Candidate Release

Candidate release atau versi kandidat rilis adalah versi aplikasi yang sudah mendekati versi final, tetapi masih perlu diuji untuk memastikan tidak ada masalah penting. Komponen catatan rilis candidate release dapat mencakup:

1. **Nama dan nomor versi**, misalnya `1.0.0-rc.1`.
2. **Tanggal pembuatan rilis.**
3. **Perubahan atau fitur baru** yang sudah ditambahkan.
4. **Perbaikan bug** yang dilakukan.
5. **Masalah yang masih diketahui**, jika masih ada.
6. **Informasi pengujian**, seperti perangkat atau versi sistem operasi yang digunakan dan hasil pengujian.
7. **Catatan instalasi atau hal khusus**, jika ada langkah yang perlu diperhatikan saat mencoba versi tersebut.

Tanda `rc` berarti *release candidate*, yaitu calon versi final. Versi ini perlu dicatat agar pengembang mengetahui versi mana yang sedang diuji dan perubahan apa saja yang ada di dalamnya. Pengujian oleh pihak lain juga penting karena orang lain mungkin menemukan kesalahan yang tidak disadari oleh pembuat aplikasi. Jika hasil pengujian sudah baik dan tidak ada masalah penting, versi tersebut dapat dilanjutkan menjadi versi final.

---

**Catatan:** Jawaban ditulis menggunakan bahasa sederhana dari sudut pandang mahasiswa yang masih belajar, sehingga penjelasan dibuat berdasarkan pemahaman dasar dan disertai contoh penerapan.
