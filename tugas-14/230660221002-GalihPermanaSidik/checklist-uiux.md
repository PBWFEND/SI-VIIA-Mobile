# Checklist UI/UX

Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA

Kolom "Sebelum" menggambarkan keadaan di Tugas 13. Kolom "Sesudah" adalah perubahan di kode Tugas 14. Semua berkas bukti ada di `bukti-build/`.

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:------------|:--------|:--------|:------|
| 1 | Warna dan tipografi dari tema | Tema ditulis di `main.dart`, form memakai nilai jarak dan warna langsung per widget | Satu `buatTema()` di `lib/ui/tema.dart`. Warna status diambil dari `ColorScheme`, jarak dari kelas `Jarak` (8, 16, 24) | `daftar-400.png`, `detail.png` (warna chip status dan tombol seragam dari tema teal). Kode `tema.dart`, `tampilan_status.dart` |
| 2 | Hierarki judul, informasi, dan aksi | Form berdiri sendiri tanpa daftar. Aksi utama hanya "Kirim laporan" | Daftar punya aksi utama jelas (tombol "Buat Laporan"). Detail: judul besar, status, data pelapor, deskripsi, baru aksi ubah status | `detail.png`, `form.png`. Tes alur di `integrasi_alur_test.dart` |
| 3 | Tata letak pada lebar 400 piksel | Daftar satu kolom, form satu kolom, belum diuji sistematis | Satu kolom. Judul panjang dipotong dengan elipsis, tidak overflow | `daftar-400.png`, `emulator-apk.png`. Tes "daftar dan detail tanpa overflow pada lebar 400.0" |
| 4 | Tata letak pada lebar 900 piksel | Daftar dan form melebar penuh, baris teks terlalu panjang | Daftar dua kolom mulai 720 px. Detail dan form dibatasi 640 px dan di tengah | `daftar-900.png`, `detail.png`, `form.png`. Tes lebar 900 dan 1200 |
| 5 | Keadaan memuat, kosong, dan gagal | Ada di Tugas 9 dan 10 tetapi terpisah dari form. Filter tanpa hasil belum dibedakan dari data kosong | Empat kondisi di satu halaman, ditambah pesan khusus saat filter tidak punya hasil. Error memberi tombol "Coba Lagi". Tombol kirim berubah jadi "Mengirim..." dan nonaktif | Daftar gagal dimuat dengan tombol Coba Lagi: `daftar-error.png`. Gagal kirim: `kondisi-error.png`. Pesan wajib: `form-validasi.png`. Kondisi memuat dan daftar kosong dibuktikan tes (tidak difoto) |
| 6 | Target sentuh minimal 48 piksel | Tinggi tombol mengikuti bawaan Flutter | `filledButtonTheme` dan `outlinedButtonTheme` memakai tinggi minimal 48. `ChoiceChip` dan `ListTile` memakai ukuran bawaan Material | Tes `aksesibilitas_test.dart` (`androidTapTargetGuideline` dan `labeledTapTargetGuideline`) lulus pada daftar, detail, dan form, hasilnya di `bukti-build/aksesibilitas.txt`. Kode `tema.dart` |
| 7 | Label ikon dan kontras teks | Ikon hapus foto punya tooltip. Status dibedakan terutama lewat teks | Status punya ikon dan teks, tidak bergantung pada warna saja. Warna teks status memakai pasangan `onXContainer` dari tema | `daftar-400.png` (tiap status: ikon plus teks). Tes `textContrastGuideline` lulus pada daftar, detail, dan form (`aksesibilitas.txt`). Kode `ChipStatus` |

## Tiga perbaikan terpenting yang saya catat

1. Perubahan status di detail langsung terlihat di daftar tanpa muat ulang.
2. Tata letak menyesuaikan lebar: dua kolom di layar lebar, konten dibatasi 640 px agar baris tidak terlalu panjang.
3. Status tidak lagi bergantung pada warna: ikon dan teks selalu ada.
