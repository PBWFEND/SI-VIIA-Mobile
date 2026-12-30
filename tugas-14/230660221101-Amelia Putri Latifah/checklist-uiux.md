# Checklist UI/UX — PresenGo (`1.0.0-rc.1`)

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Warna dan tipografi dari tema | Sebagian nilai gaya masih terpisah | Menggunakan `Theme.of(context).colorScheme` dan `textTheme` terpusat | `lib/main.dart` (`AplikasiPresenGo`) |
| 2 | Hierarki judul, informasi, dan aksi | Judul, status, dan aksi belum terstruktur seragam | Judul halaman, informasi inti, filter/detail, dan tombol aksi tersusun jelas | `HalamanIntegrasiPresenGo` & `HalamanDetailPengajuan` |
| 3 | Tata letak pada lebar 400 piksel | Risiko terpotong atau menumpuk sempit | Tata letak satu kolom dapat digulir dengan jarak 16 px | Pengujian lebar sempit (`400 px`) di `lib/main.dart` |
| 4 | Tata letak pada lebar 900 piksel | Hanya satu kolom | `LayoutBuilder` (`>= 720 px`) menampilkan daftar dan panel detail berdampingan | Pengujian lebar luas (`900 px`) di `lib/main.dart` |
| 5 | Keadaan memuat, kosong, dan gagal | Pesan kosong/gagal belum dipisahkan jelas | Keadaan `memuat`, `kosong` (dengan reset filter), dan `gagal` (dengan `Coba Lagi`) dibedakan | `_bangunIsiKeadaan` pada `lib/main.dart` |
| 6 | Target sentuh minimal 48 piksel | Beberapa tombol aksi lebih kecil dari 48 dp | Tombol utama, aksi status, dan kontrol `TextButton`/`OutlinedButton` memakai tinggi/ukuran minimal 48 | Properti `minimumSize` pada `lib/main.dart` |
| 7 | Label ikon dan kontras teks | Beberapa ikon belum memiliki deskripsi tooltip | `IconButton` memakai `tooltip` dan teks status menyertakan label eksplisit | `lib/main.dart` (`tooltip` & label status) |