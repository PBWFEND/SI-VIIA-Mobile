# Jawaban Quiz Pertemuan 11

**1. Pemilihan Fitur**
Saya memilih fitur Kamera/Galeri (`image_picker`). Alasannya, dalam proses bisnis KampusFood, pelanggan seringkali membutuhkan fitur untuk melampirkan bukti transfer pembayaran atau memberikan ulasan berupa foto makanan. Fitur ini memberikan data keluaran berupa objek `XFile` (gambar) yang kemudian ditampilkan sebagai *preview*.

**2. Permission**
Fitur perangkat memerlukan permission karena mengakses data atau perangkat keras pribadi pengguna (kamera, lokasi, penyimpanan). Aplikasi harus bisa menangani kondisi: (1) saat diminta (menunggu respon), (2) ditolak (menampilkan pesan instruksi agar mengaktifkan izin di pengaturan), dan (3) tidak tersedia (misal perangkat tidak punya kamera, tampilkan pesan error).

**3. Pembatalan Pemilihan**
Nilai `XFile?` yang bernilai `null` menandakan bahwa pengguna menekan tombol *Cancel* atau menutup aplikasi kamera/galeri sebelum mengambil gambar. Aplikasi tidak boleh menganggap ini sebagai error, melainkan harus mempertahankan state atau gambar sebelumnya yang mungkin sudah dipilih.

**4. Service Layer**
Service layer bertanggung jawab untuk memanggil *package* perangkat dan menangani error di dalamnya (`try-catch`). Pemanggilan package tidak boleh ditulis langsung di widget karena widget seharusnya hanya fokus pada *rendering* UI. Jika ditaruh di widget, kode akan kotor dan sulit diuji secara terpisah.

**5. State Fitur Perangkat**
State minimal yang perlu ditangani:
- **Loading:** Menampilkan indikator (misal `CircularProgressIndicator`) saat kamera/galeri sedang dibuka.
- **Berhasil:** Menampilkan gambar yang dipilih (preview).
- **Dibatalkan:** Halaman tetap, tidak menampilkan error, state sebelumnya aman.
- **Permission Ditolak:** Menampilkan teks peringatan bahwa akses ditolak.
- **Error:** Menampilkan pesan error sistem jika package gagal berjalan.