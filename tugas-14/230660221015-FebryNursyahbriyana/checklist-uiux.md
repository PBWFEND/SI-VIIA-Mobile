# Checklist UI/UX

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | Warna dan tipografi dari tema | Warna tombol *hardcoded* di setiap file | Menggunakan `ColorScheme.fromSeed` pada `main.dart` | Kode `main.dart` |
| 2 | Hierarki judul, informasi, dan aksi | Ukuran teks acak | Menggunakan `Theme.of(context).textTheme.titleLarge` | Kode `halaman-utama.dart` |
| 3 | Tata letak pada lebar 400 piksel | Tampilan terpotong (overflow) | Menjadi 1 kolom vertikal (bisa di-scroll) | Uji di Chrome (resize) |
| 4 | Tata letak pada lebar 900 piksel | Menumpuk panjang ke bawah | Menjadi 2 kolom (List kiri, Form kanan) | Uji di Chrome (resize) |
| 5 | Keadaan memuat, kosong, dan gagal | Hanya memuat data tanpa penanganan error | Ada `CircularProgressIndicator`, teks kosong, dan tombol Coba Lagi | Kode `_buildListPesanan()` |
| 6 | Target sentuh minimal 48 piksel | Tombol standar | Ditambahkan `minimumSize: Size.fromHeight(48)` | Kode form di `halaman-utama.dart` |
| 7 | Label ikon dan kontras teks | Hanya ikon tanpa teks | Tombol menggunakan `FilledButton.icon` dengan label teks | Kode form |