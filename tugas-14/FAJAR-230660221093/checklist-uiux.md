# Checklist UI/UX

Checklist ini diisi berdasarkan kondisi project Glazent.pro saat Tugas 14 (lanjutan Tugas 12-13).

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | Warna dan tipografi dari tema | Sebagian besar sudah memakai `ColorScheme`/`ThemeData`; form submit button belum punya tinggi target sentuh eksplisit dan form kurang menonjolkan hierarki pada layar lebar. | Tema terpusat dipertahankan (`ColorScheme.fromSeed`, `CardThemeData`, `FilledButtonThemeData`); form memakai `textTheme`/`colorScheme` dan tombol submit tinggi 48px. | `lib/main.dart` (ThemeData), `lib/halaman-validasi-pesanan.dart` (SizedBox height 48) |
| 2 | Hierarki judul, informasi, dan aksi | Aksi buat pengajuan hanya ikon kecil di AppBar; pengguna baru kurang jelas cara menambah pengajuan dari daftar. | FAB "Buat Pengajuan" sebagai aksi utama daftar; ikon AppBar tetap ada sebagai aksi sekunder; header ringkasan tetap menampilkan jumlah/status. | `lib/main.dart` (`FloatingActionButton.extended`, AppBar actions) |
| 3 | Tata letak pada lebar 400 piksel | Daftar sudah 1 kolom (LayoutBuilder), tetapi form memaksakan satu kolom panjang tanpa pengelompokan; filter status belum ada. | Daftar 1 kolom tetap rapi; filter chip wrap ke baris berikutnya; form tetap 1 kolom di layar sempit dengan padding 16 dan tombol penuh lebar. | `lib/main.dart` (LayoutBuilder/Wrap), `lib/halaman-validasi-pesanan.dart` (_BidangResponsif) |
| 4 | Tata letak pada lebar 900 piksel | Daftar sudah 2 kolom; form masih lebar tetap 640 satu kolom sehingga ruang kurang termanfaatkan. | Daftar 2 kolom (>=760px) tetap; form melebar sampai 760px dan field Nama/Email menjadi 2 kolom (>=680px) agar lebih efisien. | `lib/main.dart` (`constraints.maxWidth >= 760`), `lib/halaman-validasi-pesanan.dart` (LayoutBuilder dua kolom) |
| 5 | Keadaan memuat, kosong, dan gagal | Daftar sudah punya loading/error/kosong; kosong belum menawarkan aksi buat pengajuan; tidak ada keadaan kosong khusus hasil filter. | Loading/error/kosong daftar dipertahankan; state kosong menambah aksi "Buat Pengajuan"; filter kosong menampilkan pesan + tombol "Tampilkan Semua". | `lib/main.dart` (`TampilanKosong`, `_TampilanFilterKosong`) |
| 6 | Target sentuh minimal 48 piksel | IconButton AppBar sudah standar; tombol submit form tidak diberi tinggi minimum eksplisit. | Tombol submit form dibungkus `SizedBox(height: 48, ...)`; FAB/OutlinedButton/FilledButton memakai komponen Material (target sentuh standar). | `lib/halaman-validasi-pesanan.dart` (SizedBox height 48), tombol Material di `main.dart` |
| 7 | Label ikon dan kontras teks | Ikon AppBar punya tooltip; beberapa aksi hanya ikon tanpa teks pendamping di daftar. | Tooltip tetap ("Form validasi & keamanan", "Muat ulang"); FAB memiliki label teks "Buat Pengajuan"; status memakai ikon+label berwarna dari `ColorScheme`. | `lib/main.dart` (tooltip, FAB label, ChipStatus) |

## Catatan pengujian UI

- **Web (Chrome, lebar ~400px dan ~900px):** dicek dengan resize jendela browser saat `flutter run -d chrome` / build web. Daftar berubah 1-2 kolom, form berubah 1-2 kolom.
- **Emulator Android:** belum dijalankan pada sesi ini karena tidak ada bukti emulator/SDK device yang aktif tercatat; lihat `catatan-rilis.md` untuk batasan.
- **Perubahan UI/UX utama (>=3):** (1) FAB + aksi kosong "Buat Pengajuan", (2) filter status dengan state kosong filter, (3) form responsif dua kolom + field layanan + tinggi tombol 48px.
