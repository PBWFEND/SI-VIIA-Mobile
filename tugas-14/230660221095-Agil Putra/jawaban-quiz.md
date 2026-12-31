# Jawaban Quiz Pertemuan 14

**1. Integrasi Fitur dan Model Data**
Integrasi fitur memerlukan satu model data bersama agar data antarhalaman konsisten. Jika setiap halaman punya model sendiri, risikonya terjadi *mismatch* field (misal status sebagai `String` di satu halaman dan `int` di halaman lain) sehingga data gagal ditampilkan.

**2. Sumber Data**
Satu sumber data berarti semua halaman mengambil dan memodifikasi data melalui satu service. Service mengambil data dari API, menyimpannya ke state halaman, lalu widget menampilkan data dari state tersebut dan meneruskan aksi pengguna kembali ke service/state.

**3. Tata Letak Responsif**
`LayoutBuilder` lebih tepat saat tata letak perlu menyesuaikan ruang induk (`constraints`), sedangkan `MediaQuery.sizeOf` untuk ukuran layar keseluruhan. Contoh: `LayoutBuilder` mendeteksi lebar ≥720px → tampilkan 2 kolom (daftar + form); <720px → 1 kolom.

**4. Keadaan Antarmuka**
- **Memuat:** pengguna tahu sistem sedang bekerja.
- **Kosong:** data memang tidak ada; pengguna diarahkan menambah data.
- **Gagal:** ada masalah koneksi/server; pengguna butuh tombol "Coba Lagi".
Jika ketiganya disamakan, pengguna bisa mengira sistem kosong padahal sebenarnya gagal memuat.

**5. Aksesibilitas**
1. Target sentuh minimal 48×48 px (`minimumSize: Size.fromHeight(48)`).
2. Kontras teks memadai (warna dari `ColorScheme`).
3. Label ikon jelas (tombol memakai teks pendamping atau `tooltip`).

**6. Candidate Release**
Komponen catatan rilis: versi, tanggal build, target, fitur utama, perbaikan, batasan, cara menjalankan, versi Flutter/Dart. Versi `rc` dicatat dan diuji pihak lain untuk memastikan tidak ada bug kritis sebelum versi final.