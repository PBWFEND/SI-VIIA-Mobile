# Skenario Uji Penerima — RuangKita

| Langkah | Tindakan | Hasil yang diharapkan | Hasil aktual | Status |
|:--------|:---------|:----------------------|:-------------|:------:|
| 1 | Buka aplikasi di Chrome | Daftar peminjaman tampil dari API | Sesuai harapan | Lulus |
| 2 | Kosongkan form lalu klik Kirim Peminjaman | Pesan validasi tampil, data tidak dikirim | Sesuai harapan | Lulus |
| 3 | Isi form valid lalu klik Kirim Peminjaman | SnackBar "Pengajuan berhasil ditambahkan!" tampil, daftar diperbarui | Sesuai harapan | Lulus |
| 4 | Perkecil jendela <720px | Tampilan berubah 1 kolom tanpa overflow | Sesuai harapan | Lulus |
| 5 | Perbesar jendela ≥720px | Tampilan berubah 2 kolom (daftar + form) | Sesuai harapan | Lulus |
| 6 | Simulasi URL salah | Pesan error + tombol Coba Lagi tampil | Sesuai harapan | Lulus |