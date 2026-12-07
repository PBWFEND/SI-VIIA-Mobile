# Dokumentasi Penggunaan — SI Perpustakaan Kampus

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|:-------|:----|
| **Nama aplikasi** | SI Perpustakaan Kampus (Modul Pengajuan Peminjaman Buku) |
| **Masalah yang diselesaikan** | Mempermudah mahasiswa mengajukan peminjaman buku perpustakaan secara digital dengan validasi data otomatis, lampiran foto kondisi buku, serta pemantauan status verifikasi (`Menunggu Verifikasi`, `Disetujui`, `Ditolak`) secara real-time tanpa inkonsistensi data antarhalaman. |
| **Pengguna utama** | Mahasiswa dan petugas verifikasi perpustakaan kampus. |
| **Fungsi utama** | 1) Menampilkan daftar pengajuan peminjaman buku beserta filter status;<br>2) Menampilkan detail pengajuan berdasarkan `id` unik dan memperbarui status verifikasi;<br>3) Menambah pengajuan peminjaman baru dengan 6 validasi input, kontrol sesi akses, dan validasi ukuran lampiran foto (maks. 5 MB);<br>4) Menyesuaikan tata letak secara responsif pada layar sempit (400 px) maupun layar lebar (900 px). |
| **Versi yang didokumentasikan** | `1.0.0-rc.1` |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| **Flutter SDK** | Flutter 3.x (Channel Stable, mendukung Material 3) | `flutter --version` |
| **Dart** | Dart SDK `>=3.0.0 <4.0.0` | `dart --version` |
| **Browser Web** | Google Chrome (target utama pengujian rilis `1.0.0-rc.1`) | `flutter devices` |
| **Android SDK** | Opsional (belum terpasang pada lingkungan laptop pengembangan saat ini) | `flutter doctor` |
| **Akses API** | Simulasi service lokal (`PerpustakaanIntegrasiService`) dengan validasi skema endpoint `https://jsonplaceholder.typicode.com` | Tidak memerlukan koneksi backend eksternal |
| **Akun uji** | Simulasi sesi mahasiswa aktif bawaan aplikasi (`session_230660221021_active`) | Tersedia tombol *Aktifkan Sesi / Logout* pada kartu status sesi di halaman utama |

## 3. Cara Menjalankan

Salin kode sumber dari `tugas-14/230660221021-Tira-Azzahra/` (`lib/`, `test/`, dan `pubspec.yaml`) ke dalam workspace project Flutter yang memiliki konfigurasi platform web (`web/`), lalu jalankan perintah berikut secara berurutan di terminal:

1. `git clone https://github.com/PBWFEND/SI-VIIA-Mobile.git`
2. `cd SI-VIIA-Mobile`
3. `git checkout 230660221021`
4. `cd <folder-workspace-flutter>`
5. `flutter pub get`
6. `flutter analyze`
7. `flutter test`
8. `flutter run -d chrome`

Untuk membuat build release web, jalankan:
- `flutter build web --release`

**Catatan hasil perintah:**
- `flutter pub get`: Mengunduh dependency `flutter` dan `flutter_lints` tanpa peringatan.
- `flutter analyze`: Menampilkan `No issues found!` (0 error, 0 warning).
- `flutter test`: Menampilkan `All tests passed!` (3 skenario widget test lulus).
- `flutter build web --release`: Berhasil menghasilkan bundel rilis pada direktori `build/web/`.

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|:------|:------|:-----------|
| **Akun uji** | Mahasiswa Simulasi (`NIM: 230660221021`, `Nama: Tira Azzahra`, `Email: 230660221021@student.unsap.ac.id`) | Sesi otomatis aktif saat aplikasi dibuka; dapat di-toggle melalui tombol **Logout** / **Aktifkan Sesi** untuk menguji skenario otorisasi HTTP 401. |
| **Kredensial uji** | Token sesi simulasi internal di memori (`PerpustakaanIntegrasiService`) | Tidak menggunakan kata sandi asli maupun rahasia produksi. |
| **Data awal** | 2 data pengajuan bawaan (`PMJ-2026-001` berstatus *Disetujui* dan `PMJ-2026-002` berstatus *Menunggu Verifikasi*) | Otomatis dimuat ulang setiap kali aplikasi dimulai ulang atau tombol **Refresh** ditekan. |

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang terlihat | Bukti / Referensi |
|:-------:|:---------|:--------------------|:------------------|
| **1** | Jalankan `flutter run -d chrome` untuk membuka halaman utama **SI Perpustakaan Kampus**. | Muncul AppBar, kartu indikator *Sesi Mahasiswa Aktif (HTTPS Ready)*, 4 chip filter status, dan 2 kartu data pengajuan awal. | `bukti-pengujian/log-pengujian-dan-verifikasi.md` (`TC-01`) |
| **2** | Tekan tombol **Ajukan Pinjam** di pojok kanan bawah. | Halaman **Form Pengajuan Peminjaman** terbuka menampilkan 6 kolom input wajib dan slider ukuran lampiran foto. | `bukti-pengujian/log-pengujian-dan-verifikasi.md` (`TC-02`) |
| **3** | Isi seluruh kolom dengan data valid (NIM 12 digit, email valid, durasi 1–14 hari, lampiran `<= 5.0 MB`) lalu tekan **Simpan & Kirim Pengajuan**. | Form tertutup, muncul `SnackBar` konfirmasi, dan data baru langsung muncul di urutan teratas daftar. | `bukti-pengujian/log-pengujian-dan-verifikasi.md` (`TC-03`) |
| **4** | Klik salah satu kartu pengajuan di daftar, lalu tekan tombol **Setujui** atau **Tolak** pada panel detail. | Lencana status berubah secara instan pada panel detail maupun pada kartu daftar utama. | `bukti-pengujian/log-pengujian-dan-verifikasi.md` (`TC-04`) |
| **5** | Pilih salah satu chip filter status (`Menunggu Verifikasi`, `Disetujui`, `Ditolak`) atau ubah lebar jendela browser (400 px vs 900 px). | Daftar tersaring sesuai status pilihan (menampilkan kartu kosong bila belum ada data) dan susunan kolom menyesuaikan lebar layar tanpa overflow. | `bukti-pengujian/log-pengujian-dan-verifikasi.md` (`TC-05`, `TC-07`) |

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai contoh | Keterangan |
|:------------|:-------|:-------------|:-----------|
| **Alamat API** | `lib/services/perpustakaan_integrasi_service.dart` (`baseUrl`) | `https://jsonplaceholder.typicode.com` | Divalidasi menggunakan `isEndpointAman()` agar menolak protokol non-HTTPS. |
| **Batas ukuran lampiran** | `lib/validators/pengajuan_validator.dart` (`validasiUkuranLampiran`) | `5.0` (dalam satuan MB) | Menolak pengajuan apabila simulasi foto kondisi buku melebihi 5.0 MB. |
| **Breakpoint responsif** | `lib/main.dart` (`LayoutBuilder`) | `720.0` piksel | `< 720 px` memakai 1 kolom + `ModalBottomSheet`; `>= 720 px` memakai 2 kolom daftar-detail. |

## 7. Batasan

| Batasan | Penjelasan | Target yang sudah diuji | Target yang belum diuji |
|:--------|:-----------|:------------------------|:------------------------|
| **Persistensi penyimpanan** | Data pengajuan disimpan pada list terpusat di memori (`PerpustakaanIntegrasiService`) sehingga ter-reset saat halaman browser di-refresh penuh. | Web (Google Chrome) & `flutter test` | Backend REST API produksi & penyimpanan lokal persisten |
| **Target perangkat Android** | Lingkungan laptop pengembangan belum memiliki instalasi Android SDK / Android Studio emulator. | Web Chrome (`400 px` & `900 px`) & `flutter build web --release` | Emulator Android & build `app-release.apk` |

## 8. Pemecahan Masalah

| Gejala | Kemungkinan penyebab | Tindakan |
|:-------|:---------------------|:---------|
| Muncul pesan *"Sesi akses tidak ditemukan (HTTP 401)"* saat menyimpan form | Pengguna menekan tombol **Logout** pada kartu sesi di halaman utama. | Kembali ke halaman utama lalu tekan tombol **Aktifkan Sesi** pada kartu status sesi. |
| Muncul kartu merah *"Terjadi Kendala Koneksi"* pada daftar utama | Ikon simulasi error koneksi (ikon Wi-Fi di AppBar) sedang aktif. | Tekan tombol **Coba Lagi** pada kartu error atau klik kembali ikon Wi-Fi di AppBar. |
| Import package gagal pada `integrasi_candidate_release_test.dart` | Nama package di `pubspec.yaml` workspace berbeda dengan `si_perpustakaan_kampus`. | Sesuaikan baris `import 'package:.../main.dart';` dengan nama `name:` pada `pubspec.yaml` workspace. |

## 9. Versi

| Komponen | Versi |
|:---------|:------|
| **Aplikasi** | `1.0.0-rc.1` |
| **Flutter** | `3.x (Channel Stable)` |
| **Dart** | `>=3.0.0 <4.0.0` |
| **Tanggal dokumentasi** | 26 Desember 2026 |

## 10. Daftar Periksa Dokumentasi

- [x] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder sesuai repository.
- [x] Data atau akun uji dijelaskan tanpa mengungkap kredensial asli.
- [x] Catatan pengujian dan bukti sesuai versi aplikasi `1.0.0-rc.1` yang diuji.
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi asli, atau data pribadi sensitif.
- [x] Langkah dokumentasi telah diverifikasi ulang dari awal pada workspace bersih (`app_uji`).