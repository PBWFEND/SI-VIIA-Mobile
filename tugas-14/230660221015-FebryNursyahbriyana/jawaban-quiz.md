# Jawaban Quiz Pertemuan 14

**1. Integrasi Fitur**
Integrasi fitur memerlukan satu model data bersama agar data antarhalaman konsisten. Jika setiap halaman punya model sendiri, risikonya adalah *mismatch* data. Misalnya, halaman A mendefinisikan `status` sebagai `String` ("menunggu"), sedangkan halaman B mendefinisikan `status` sebagai `int` (0). Ini akan menyebabkan error parsing dan data gagal ditampilkan.

**2. Sumber Data**
Satu sumber data berarti semua halaman mengambil dan memodifikasi data melalui satu pintu (Service/Repository). Hubungannya: Service bertugas mengambil data dari API, lalu menyimpannya ke dalam State halaman. Widget hanya bertugas menampilkan data dari State tersebut dan meneruskan aksi user (klik) kembali ke State/Service.

**3. Tata Letak Responsif**
`LayoutBuilder` lebih tepat digunakan saat kita ingin menyesuaikan tata letak berdasarkan **ruang fisik (constraints)** yang tersedia pada widget induknya. Sedangkan `MediaQuery.sizeOf` lebih tepat untuk mendapatkan ukuran **layar perangkat secara keseluruhan**. Contoh: Di halaman daftar, jika `LayoutBuilder` mendeteksi lebar induk > 720px, ia menampilkan 2 kolom. Jika < 720px, ia menampilkan 1 kolom.

**4. Keadaan Antarmuka**
- **Memuat (Loading):** Memberi tahu pengguna bahwa sistem sedang bekerja, jadi mereka menunggu.
- **Kosong (Empty):** Memberi tahu bahwa data memang tidak ada (bukan error). Pengguna bisa diarahkan untuk menambah data baru.
- **Gagal (Error):** Memberi tahu bahwa ada masalah koneksi/server. Pengguna butuh tombol "Coba Lagi".
Jika ketiganya disamakan (misal semua menampilkan "Data tidak ada"), pengguna akan bingung. Saat internet putus, mereka akan mengira sistemnya kosong padahal sebenarnya gagal memuat.

**5. Aksesibilitas**
1. **Target Sentuh:** Minimal ukuran 48x48 piksel (contoh: `minimumSize: Size.fromHeight(48)` pada tombol).
2. **Kontras Teks:** Rasio minimal 4.5:1 antara teks dan latar belakang (contoh: gunakan warna dari `ColorScheme` bawaan Flutter yang sudah teruji kontrasnya).
3. **Label Ikon:** Ikon yang hanya berupa gambar harus diberi `tooltip` atau teks pendamping agar pembaca layar (screen reader) bisa membacanya.

**6. Candidate Release**
Komponen catatan rilis: Versi (misal `1.0.0-rc.1`), Tanggal build, Target platform, Fitur utama, Perbaikan, Batasan, dan Cara menjalankan. Versi `rc` (Release Candidate) perlu dicatat dan diuji oleh pihak lain (tester) untuk memastikan tidak ada *bug* kritis yang terlewat sebelum akhirnya dinyatakan sebagai versi final yang siap dirilis ke publik.