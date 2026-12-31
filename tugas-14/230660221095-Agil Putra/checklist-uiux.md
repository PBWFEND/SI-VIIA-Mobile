# Checklist UI/UX — RuangKita

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | Warna dan tipografi dari tema | Warna ditulis terpisah | Memakai `ColorScheme.fromSeed(Colors.green)` | `main.dart` |
| 2 | Hierarki judul, informasi, aksi | Judul dan isi sama menonjol | Judul tebal, keterangan redup, tombol aksi jelas | `halaman-utama.dart` |
| 3 | Tata letak lebar sempit (<720px) | Terpotong/overflow | 1 kolom vertikal dan bisa di-scroll | `screenshot-responsif.png` |
| 4 | Tata letak lebar ≥720px | Menumpuk ke bawah | 2 kolom (daftar kiri, form kanan) | `screenshot-daftar.png` |
| 5 | Keadaan memuat, kosong, gagal | Hanya loading | Loading, data kosong, error + Coba Lagi | `halaman-utama.dart` |
| 6 | Target sentuh minimal 48px | Tombol standar | Tombol memakai `minimumSize: Size.fromHeight(48)` | `halaman-utama.dart` |
| 7 | Label ikon dan kontras | Ikon tanpa label | Tombol berlabel teks + ikon | Form & tombol kirim |