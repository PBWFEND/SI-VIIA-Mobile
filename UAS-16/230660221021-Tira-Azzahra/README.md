# UAS Tugas 16 — SI Perpustakaan Kampus (Final Release v1.0.0)

| | |
|:--|:--|
| **Nama** | Tira Azzahra |
| **NIM** | 230660221021 |
| **Kelas** | SI-VIIA |
| **Mata Kuliah** | Pemrograman Mobile (Project Based Learning) |
| **Project** | SI Perpustakaan Kampus (Modul Pengajuan Peminjaman Buku) |
| **Versi Final** | `1.0.0+1` |

## 1. Deskripsi Aplikasi

**SI Perpustakaan Kampus** adalah aplikasi mobile/web berbasis Flutter untuk mempermudah mahasiswa mengajukan peminjaman buku perpustakaan secara digital serta membantu petugas memantau dan memverifikasi status pengajuan (`Menunggu Verifikasi`, `Disetujui`, `Ditolak`). Pada versi final `1.0.0`, seluruh fitur utama telah terintegrasi menggunakan satu kontrak model data (`PengajuanBuku`) dan satu sumber data terpusat (`PerpustakaanIntegrasiService`), serta dilengkapi dialog konfirmasi penghapusan data (`AlertDialog`) sebagai tindak lanjut evaluasi Tugas 15.

## 2. Struktur Berkas UAS-16

- `README.md` — Ringkasan project, prasyarat, petunjuk instalasi & menjalankan aplikasi, fitur utama, versi, dan batasan.
- `final-app/` — Kode sumber Flutter final (`lib/`, `test/`, dan `pubspec.yaml` versi `1.0.0+1`) tanpa direktori hasil build.
- `laporan-project.md` — Laporan akhir individu lengkap (Judul, Pendahuluan, Metodologi, Hasil & Pemetaan Kebutuhan, Pembahasan, Kesimpulan, serta Refleksi CPMK-5).
- `bukti-pengujian/hasil-pengujian-final.md` — Catatan eksekusi pengujian final (`flutter analyze`, `flutter test`, `flutter build web --release`, dan verifikasi Chrome).

## 3. Prasyarat & Cara Menjalankan

**Prasyarat:**
- Flutter SDK 3.x (Channel Stable) & Dart SDK `>=3.0.0 <4.0.0`
- Google Chrome (target utama pengujian rilis final `1.0.0`)

**Langkah Menjalankan dari Repository:**
1. `git clone https://github.com/PBWFEND/SI-VIIA-Mobile.git`
2. `cd SI-VIIA-Mobile`
3. Salin isi folder `UAS-16/230660221021-Tira-Azzahra/final-app/` (`lib/`, `test/`, dan `pubspec.yaml`) ke dalam workspace Flutter yang memiliki konfigurasi platform `web/`.
4. Jalankan perintah berikut di terminal workspace:
   - `flutter pub get`
   - `flutter analyze`
   - `flutter test`
   - `flutter run -d chrome`
5. Untuk build rilis web:
   - `flutter build web --release`

## 4. Fitur Utama Final Release (`v1.0.0`)

- **Daftar & Filter Pengajuan Real-time:** Menampilkan daftar pengajuan dengan `ChoiceChip` filter (`Semua`, `Menunggu Verifikasi`, `Disetujui`, `Ditolak`) serta penanganan keadaan memuat, kosong, dan gagal koneksi.
- **Form Pengajuan Bervalidator & Keamanan Sesi:** Validasi 6 kolom wajib (nama, NIM 12 digit, email, judul buku, kode katalog, durasi 1–14 hari), batas lampiran foto maksimal `5.0 MB`, validasi HTTPS, dan kontrol sesi aktif (`HTTP 401`).
- **Detail, Verifikasi Status & Konfirmasi Hapus:** Pembaruan status verifikasi (`Setujui` / `Tolak`) yang langsung sinkron ke daftar utama serta dialog konfirmasi `AlertDialog` sebelum penghapusan data.
- **Tata Letak Responsif (`LayoutBuilder`):** Beralih otomatis antara 1 kolom + `ModalBottomSheet` (`< 720 px`, diuji pada `400 px`) dan 2 kolom daftar-detail berdampingan (`>= 720 px`, diuji pada `900 px`).

## 5. Batasan yang Diketahui

- Penyimpanan data menggunakan state memori terpusat pada `PerpustakaanIntegrasiService` sehingga data kembali ke kondisi awal saat halaman browser di-refresh penuh.
- Pengujian dan build rilis dijalankan pada target Web Chrome (`flutter build web --release`); pengujian pada emulator Android dan `flutter build apk --release` belum dijalankan karena Android SDK belum terpasang di lingkungan pengembangan.

## 6. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu menyusun kerangka laporan akhir sesuai template, merapikan matriks pemetaan kebutuhan, serta meninjau kelengkapan dokumentasi; seluruh finalisasi kode sumber, pengujian aplikasi, dan verifikasi build dilakukan secara mandiri oleh penulis.