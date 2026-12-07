### 2. `checklist-uiux.md`
```markdown
# Checklist Penyempurnaan UI/UX — SI Perpustakaan Kampus

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | **Warna dan tipografi dari tema** | Beberapa warna kartu dan tombol ditulis manual menggunakan `Colors.blue` / `Colors.green` secara terpisah. | Seluruh warna komponen dan teks merujuk terpusat ke `Theme.of(context).colorScheme` dan `textTheme` Material 3 pada `SiPerpustakaanReleaseApp`. | `lib/main.dart` (kelas `SiPerpustakaanReleaseApp` dan `_warnaStatus`). |
| 2 | **Hierarki judul, informasi, dan aksi** | Form input, tombol kirim, dan riwayat berada dalam satu halaman panjang dengan bobot visual serupa. | Dipisahkan ke dalam kartu sesi, chip filter status, daftar ringkas, panel detail terstruktur, serta satu aksi utama `FloatingActionButton.extended`. | `lib/main.dart` (`HalamanUtamaPerpustakaan`). |
| 3 | **Tata letak pada lebar 400 piksel** | Susunan elemen melebar dan berpotensi padat pada layar ponsel sempit. | Menggunakan `LayoutBuilder` (`constraints.maxWidth < 720`); pada lebar 400 px halaman memakai 1 kolom vertikal (`ListView`) dan detail dibuka via `showModalBottomSheet` tanpa overflow. | Uji ukuran 400 x 800 px pada `test/integrasi_candidate_release_test.dart` dan DevTools Chrome. |
| 4 | **Tata letak pada lebar 900 piksel** | Tampilan pada layar desktop/tablet meregang penuh satu kolom dari kiri ke kanan. | Pada lebar >= 720 px (diuji pada 900 px), `LayoutBuilder` menampilkan tata letak 2 kolom (Daftar kiri `flex: 5`, Detail kanan `flex: 4`) dengan batas lebar maksimal 1120 px. | Uji ukuran 900–1000 px pada Chrome dan widget test. |
| 5 | **Keadaan memuat, kosong, dan gagal** | Hanya menampilkan teks datar saat daftar kosong tanpa penanganan loading atau error koneksi. | Tersedia tampilan khusus untuk keadaan **Memuat** (`CircularProgressIndicator`), **Kosong** (ikon + tombol reset filter), dan **Gagal** (kartu error + tombol **Coba Lagi**). | `lib/main.dart` (`_bangunDaftarPanel`) & ikon simulasi Wi-Fi di AppBar. |
| 6 | **Target sentuh minimal 48 piksel** | Tombol aksi dan ikon hapus menggunakan ukuran bawaan yang relatif kecil. | `FilledButtonThemeData`, `OutlinedButtonThemeData`, dan seluruh `IconButton` dikonfigurasi dengan `minimumSize` / `BoxConstraints` minimal `48 x 48` piksel. | `lib/main.dart` (`ThemeData` dan `IconButton`). |
| 7 | **Label ikon dan kontras teks** | Sebagian `IconButton` belum memiliki keterangan teks dan status hanya dibedakan warna. | Seluruh `IconButton` dilengkapi properti `tooltip`, status menampilkan teks eksplisit (`Menunggu Verifikasi`, `Disetujui`, `Ditolak`), dan warna memakai pasangan `container`/`onContainer`. | `lib/main.dart` (`_warnaStatus`, `_warnaTeksStatus`). |