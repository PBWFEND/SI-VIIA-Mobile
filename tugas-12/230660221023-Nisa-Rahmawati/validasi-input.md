# Matriks Validasi Input — Sistem Informasi Perpustakaan Kampus

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA

| Input | Aturan client | Pemeriksaan server | Pesan error |
|:------|:--------------|:-------------------|:------------|
| **Nama Lengkap Mahasiswa** | Wajib diisi (`trim().isNotEmpty`), panjang 3–60 karakter, hanya huruf, spasi, titik, atau koma (`RegExp`). | Sanitasi karakter berbahaya (XSS/SQL injection), validasi panjang kolom database `VARCHAR(60)`, dan pencocokan dengan master data akademik. | `"Nama lengkap mahasiswa wajib diisi."` / `"Nama mahasiswa minimal terdiri dari 3 karakter."` / `"Nama hanya boleh berisi huruf, spasi, titik, atau koma."` |
| **NIM Mahasiswa** | Wajib diisi, tepat 12 digit angka (`^\d{12}$`), keyboard numerik. | Verifikasi keunikan NIM, status keaktifan mahasiswa pada semester berjalan, dan status bebas tanggungan perpustakaan. | `"NIM wajib diisi."` / `"Format NIM tidak valid. Masukkan tepat 12 digit angka."` |
| **Email Mahasiswa** | Wajib diisi, panjang maksimal 100 karakter, memenuhi pola format email standar (`user@domain.tld`). | Validasi domain email institusi, normalisasi huruf kecil (*lowercase*), dan verifikasi kepemilikan email. | `"Email wajib diisi."` / `"Format email tidak valid (contoh: nama@unsap.ac.id)."` |
| **Lama Peminjaman Buku (Hari)** | Wajib diisi, bilangan bulat (`int.tryParse`), berada pada rentang `1` sampai `14` hari. | Validasi ulang batas maksimal durasi pinjam berdasarkan jenis koleksi buku dan kuota pinjam aktif mahasiswa. | `"Lama peminjaman wajib diisi."` / `"Lama peminjaman harus berada pada rentang 1 hingga 14 hari."` |
| **Berkas Lampiran (KTM / Bebas Pustaka)** | Wajib dipilih, ekstensi hanya `.pdf`, `.jpg`, `.jpeg`, atau `.png`, ukuran > 0 Byte dan $\le$ 5 MB (`5.242.880` bytes). | Pemeriksaan MIME-type/magic bytes asli berkas, pemindaian malware, dan penolakan payload melebihi 5 MB pada API server. | `"Berkas lampiran (KTM / Bebas Pustaka) wajib dipilih."` / `"Format file tidak didukung. Gunakan PDF, JPG, atau PNG."` / `"Ukuran file melebihi batas maksimal 5 MB."` |