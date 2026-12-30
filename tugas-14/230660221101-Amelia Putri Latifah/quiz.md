Soal 1 — Integrasi Fitur
Integrasi fitur memerlukan satu model data bersama (single domain model) agar seluruh layar dan layanan memaknai struktur atribut, tipe data, aturan validasi, dan nilai status secara seragam saat data mengalir dari pengambilan API, form pengajuan, hingga tampilan daftar dan detail.

Risiko apabila setiap halaman membuat model sendiri:

Inkonsistensi atribut dan tipe data: Perbedaan nama field, format tanggal, atau tipe nullable antarhalaman memicu kesalahan pemetaan (mapping error) atau bug saat data dikirim dari satu layar ke layar lain.

Duplikasi kode dan beban pemeliharaan tinggi: Setiap perubahan kecil pada kontrak data (misalnya penambahan atribut status kehadiran atau lampiran foto pada PresenGo) memaksa pengembang mengubah banyak kelas model secara manual sehingga rawan terlewat.

Ketidaksinkronan status antarmuka: Perubahan data di halaman form atau detail sulit tercermin secara konsisten di halaman daftar karena objek yang dikelola memiliki struktur dan konversi yang berbeda.

Soal 2 — Sumber Data
Satu sumber data (Single Source of Truth) berarti ada satu pusat pengelolaan data aplikasi yang memegang keadaan data paling mutakhir dan sah, sehingga semua halaman membaca dan memperbarui data melalui jalur yang sama—bukan menyimpan salinan terpisah yang saling bertabrakan.

Hubungan antara service, state halaman, dan widget:

Service: Bertugas mengambil, memvalidasi kontrak, mengirim, atau memperbarui data dari sumber eksternal/lokal (misalnya REST API atau penyimpanan sesi) dan mengembalikannya dalam bentuk model domain yang terstruktur.

State halaman (atau state holder): Memanggil service, menyimpan status siklus hidup data (sedang memuat, berhasil beserta daftar model, atau gagal beserta pesan aman), serta memberi tahu kerangka kerja ketika data berubah.

Widget: Bersifat deklaratif; merender tampilan berdasarkan state halaman saat ini dan meneruskan aksi pengguna (seperti tekan tombol simpan, muat ulang, atau pilih item) kembali ke state halaman tanpa memanggil jaringan secara langsung di dalam lapisan tampilan.

Soal 3 — Tata Letak Responsif
LayoutBuilder lebih tepat digunakan daripada MediaQuery.sizeOf ketika keputusan tata letak bergantung pada ruang lebar/tinggi aktual yang tersedia bagi widget induk tertentu, bukan ukuran layar perangkat secara keseluruhan (misalnya ketika widget berada di dalam panel, dialog, drawer, atau area konten yang berbagi ruang dengan bilah navigasi samping).

Contoh kasus pada halaman daftar dan detail:
Pada halaman daftar dan detail pengajuan kegiatan di PresenGo, LayoutBuilder memeriksa constraints.maxWidth milik area konten utama: jika lebar area tersedia kurang dari 720 px, tampilan disusun satu kolom (halaman daftar yang membuka halaman detail saat item diketuk); sedangkan jika lebar tersedia 720 px atau lebih (seperti pada layar desktop/tablet lebar), tata letak beralih menjadi dua panel berdampingan (master-detail: daftar pengajuan di panel kiri dan ringkasan detail kegiatan di panel kanan) tanpa meluap meskipun jendela aplikasi diperkecil sebagian.

Soal 4 — Keadaan Antarmuka
Keadaan memuat (loading), kosong (empty), dan gagal (error) perlu dibedakan karena masing-masing merepresentasikan kondisi sistem yang berbeda dan membutuhkan tindakan lanjut yang berbeda pula dari pengguna:

Loading: Proses pengambilan/pengiriman data sedang berlangsung; pengguna perlu menunggu dengan indikator progres (dan kontrol kirim dinonaktifkan agar tidak terjadi klik ganda).

Empty: Permintaan berhasil diproses, tetapi memang belum ada data yang tersimpan; pengguna diarahkan untuk membuat data pertama atau mengubah filter pencarian.

Error: Terjadi gangguan jaringan, sesi tidak sah, atau kegagalan layanan; pengguna perlu informasi penyebab secara aman serta tombol Coba Lagi (retry) untuk memulihkan proses.

Akibat jika ketiganya menampilkan pesan yang sama (misalnya hanya teks "Tidak ada data"):
Pengguna tidak dapat membedakan apakah aplikasi masih memproses permintaan, benar-benar belum memiliki catatan pengajuan, atau justru gagal terhubung ke server. Akibatnya, pengguna bisa mengira data mereka hilang, menekan tombol berulang kali saat sebenarnya sedang loading, atau meninggalkan aplikasi tanpa melakukan retry saat terjadi gangguan koneksi.

Soal 5 — Aksesibilitas
Tiga pemeriksaan aksesibilitas dasar beserta target praktis dan penerapannya pada Flutter:

Ukuran area sentuh (Touch Target Size):

Target praktis: Minimal 48 × 48 dp dengan jarak antar-tombol yang cukup agar tidak salah tekan.

Cara menerapkan: Memastikan tombol aksi (seperti tombol simpan, muat ulang, dan hapus) memenuhi ukuran minimum standar Material atau mengatur properti minimumSize: Size(48, 48) serta padding yang memadai.

Kontras warna dan keterbacaan teks:

Target praktis: Rasio kontras minimal 4.5:1 untuk teks normal dan 3:1 untuk teks besar/ikon utama, serta tidak bergantung pada warna saja untuk menyampaikan status.

Cara menerapkan: Menggunakan pasangan warna tema yang kontras (ColorScheme), menyertakan teks/ikon pendamping selain warna merah/hijau untuk pesan error atau status sukses, dan menguji tampilan dengan pembesaran ukuran font sistem (text scaling).

Label semantik untuk pembaca layar (Screen Reader):

Target praktis: Setiap tombol ikon, kolom input, dan elemen status memiliki deskripsi makna yang jelas.

Cara menerapkan: Memberikan labelText pada TextFormField, menambahkan tooltip pada IconButton, serta membungkus elemen visual non-teks dengan widget Semantics(label: ...) bila diperlukan.

Soal 6 — Candidate Release
Komponen catatan rilis (release notes) candidate release:

Identitas versi dan penanda rilis (misalnya v1.0.0-rc.1, tanggal rilis, dan referensi branch/commit).

Daftar fitur utama yang terintegrasi pada versi kandidat tersebut.

Daftar perbaikan bug (bug fixes) dari tahap pengujian sebelumnya.

Batasan yang diketahui (known limitations) serta daftar periksa verifikasi (verification checklist) sebelum promosi ke rilis final.

Mengapa versi bertanda rc perlu dicatat dan diuji oleh pihak lain sebelum dinyatakan final:

Menghindari bias pembuat kode (author bias): Pengembang cenderung menguji alur normal yang sudah dihafalnya; penguji lain menjalankan skenario dari sudut pandang pengguna baru sehingga lebih mudah menemukan celah alur, teks membingungkan, atau kasus tepi yang terlewat.

Keterlacakan perubahan (traceability): Pencatatan nomor versi rc, batasan, dan temuan uji memastikan setiap masalah yang muncul sebelum rilis final dapat ditelusuri ke konfigurasi kode tertentu, diperbaiki secara terkendali, dan diverifikasi ulang sebelum versi dinyatakan siap produksi (v1.0.0).