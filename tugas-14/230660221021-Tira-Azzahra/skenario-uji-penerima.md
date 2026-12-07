# Skenario Uji Penerima (UAT) — SI Perpustakaan Kampus v1.0.0-rc.1

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA

| Langkah | Tindakan | Hasil yang diharapkan | Hasil aktual | Status |
|:-------:|:---------|:----------------------|:-------------|:------:|
| **1** | Buka aplikasi melalui `flutter run -d chrome` atau hasil `build/web`. | Halaman utama **SI Perpustakaan Kampus** tampil dengan banner *Sesi Mahasiswa Aktif*, filter status, dan 2 data awal pengajuan tanpa error. | Halaman utama tampil lengkap dengan 2 data awal dan indikator sesi aktif. | Lulus |
| **2** | Tekan tombol **Ajukan Pinjam** di pojok kanan bawah. | Halaman **Form Pengajuan Peminjaman** terbuka dengan 6 kolom input dan slider ukuran lampiran foto. | Halaman form terbuka dengan seluruh kolom input dan validator siap digunakan. | Lulus |
| **3** | Kosongkan semua kolom lalu tekan **Simpan & Kirim Pengajuan**. | Pengiriman diblokir dan pesan validasi muncul di bawah setiap kolom wajib. | Pesan error validasi muncul di bawah kolom wajib dan data tidak tersimpan. | Lulus |
| **4** | Isi Nama (`Tira Azzahra`), NIM (`230660221021`), Email (`230660221021@student.unsap.ac.id`), Judul (`Arsitektur Sistem Enterprise`), Kode (`ASE-402`), Durasi (`7`), lalu tekan **Simpan & Kirim Pengajuan**. | Form menutup, muncul notifikasi `SnackBar`, dan item baru langsung muncul di urutan teratas daftar. | Notifikasi konfirmasi muncul dan item baru langsung tampil di daftar tanpa reload. | Lulus |
| **5** | Klik item yang baru ditambahkan, lalu tekan tombol **Setujui** pada panel detail. | Status item berubah menjadi **Disetujui** baik di panel detail maupun pada kartu daftar utama. | Status item pada detail dan daftar langsung berubah menjadi `Disetujui`. | Lulus |
| **6** | Klik chip filter **Ditolak** pada bagian atas daftar. | Daftar menyaring item dan menampilkan keadaan kosong beserta tombol **Tampilkan Semua Data** (bukan pesan error). | Tampilan keadaan kosong muncul dengan penjelasan dan tombol reset filter. | Lulus |
| **7** | Ubah lebar jendela browser menjadi **400 px** dan **900 px**, lalu klik ikon Wi-Fi di AppBar untuk menguji keadaan gagal. | Pada 400 px tampil 1 kolom tanpa overflow; pada 900 px tampil 2 kolom; saat simulasi gagal aktif muncul kartu error dengan tombol **Coba Lagi**. | Tata letak menyesuaikan mulus pada 400 px dan 900 px tanpa overflow, serta tombol **Coba Lagi** memulihkan daftar. | Lulus |