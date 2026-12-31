# Refleksi Tugas 10

1. **Bagian tersulit:** Bagian tersulit adalah mencocokkan identifier (`userId` dan `roomId`) antar dua list model yang berbeda menggunakan `firstWhere`. Saya harus menyediakan parameter `orElse` agar aplikasi tidak *crash* jika ada data peminjaman yang ID pengguna atau ruangannya tidak ditemukan di endpoint referensi.
2. **Penanganan error/kosong:** Saya membedakan antara state `_pesanError` dan list `_daftar.isEmpty`. Jika data kosong, aplikasi menampilkan teks "Belum ada data", sedangkan jika terjadi error koneksi (misal timeout), aplikasi menampilkan ikon peringatan beserta tombol "Coba Lagi".
3. **Pemisahan Service:** `IntegrasiService` dipisah agar widget UI tidak perlu tahu bagaimana cara `jsonDecode` atau bagaimana `Future.wait` bekerja. Widget hanya memanggil `ambilDataTerintegrasi()` dan menerima hasilnya berupa `List<PeminjamanLengkap>` yang siap ditampilkan.

## Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka logika penggabungan tiga endpoint menggunakan `Future.wait` dan mencocokkan identifier dengan `firstWhere`, serta membantu merapikan struktur model data dan service layer. Kode, pengujian di Chrome, dan penyesuaian dengan domain RuangKita diverifikasi secara manual oleh penulis.