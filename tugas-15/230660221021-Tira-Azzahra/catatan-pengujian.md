# Catatan Pengujian — SI Perpustakaan Kampus

## 1. Informasi Pengujian

| Bagian | Isi |
|:-------|:----|
| **Nama aplikasi** | SI Perpustakaan Kampus (Modul Pengajuan Peminjaman Buku) |
| **Versi atau commit yang diuji** | `1.0.0-rc.1` (Candidate Release Tugas 14) |
| **Tanggal pengujian** | 26 Desember 2026 |
| **Target pengujian** | Google Chrome (Web Desktop & Simulasi Viewport 400 px / 900 px) serta `flutter_test` |
| **Versi Flutter dan Dart** | Flutter 3.x (Stable) • Dart `>=3.0.0 <4.0.0` |

## 2. Test Case

| ID | Kebutuhan atau fitur | Prasyarat dan data uji | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status |
|:---|:--------------------|:----------------------|:-----------------|:---------------------|:-------------|:------:|
| **TC-01** | Menampilkan daftar pengajuan awal & status sesi | Aplikasi baru dibuka pada Chrome (`flutter run -d chrome`) | 1. Buka halaman utama aplikasi.<br>2. Amati indikator sesi dan daftar kartu pengajuan. | Halaman utama tampil tanpa error dengan banner *Sesi Mahasiswa Aktif* dan 2 data awal (`PMJ-2026-001`, `PMJ-2026-002`). | Halaman utama tampil lengkap dengan banner sesi aktif dan 2 kartu pengajuan awal. | Lulus |
| **TC-02** | Validasi input kosong & ukuran lampiran berlebih (Kondisi Gagal) | Halaman `HalamanFormPengajuan` terbuka | 1. Tekan **Ajukan Pinjam**.<br>2. Kosongkan semua input lalu tekan **Simpan & Kirim Pengajuan**.<br>3. Geser slider lampiran ke `6.0 MB`. | Pengiriman diblokir, pesan error validasi muncul di bawah setiap kolom wajib, dan muncul peringatan lampiran maksimal 5.0 MB. | Pengiriman diblokir dan seluruh pesan validasi tampil sesuai aturan tanpa menyimpan data tidak valid. | Lulus |
| **TC-03** | Tambah pengajuan peminjaman baru (Alur Utama Berhasil) | Sesi mahasiswa aktif; data valid (`Tira Azzahra`, `230660221021`, `230660221021@student.unsap.ac.id`, `Arsitektur Sistem Enterprise`, `ASE-402`, durasi `7`, lampiran `1.6 MB`) | 1. Isi semua kolom dengan data uji valid.<br>2. Tekan **Simpan & Kirim Pengajuan**. | Form menutup, muncul notifikasi `SnackBar`, dan pengajuan baru langsung tampil di urutan teratas daftar tanpa reload. | Notifikasi konfirmasi muncul dan item *Arsitektur Sistem Enterprise* langsung tampil di daftar dan panel detail. | Lulus |
| **TC-04** | Ubah status verifikasi pada detail & sinkronisasi ke daftar | Minimal 1 item berstatus *Menunggu Verifikasi* tersedia | 1. Pilih item `Tata Kelola Teknologi Informasi (COBIT)`.<br>2. Tekan tombol **Setujui** pada panel detail. | Lencana status pada panel detail dan kartu daftar berubah menjadi **Disetujui**. | Status item pada panel detail dan kartu daftar langsung berubah menjadi `Disetujui`. | Lulus |
| **TC-05** | Penyaringan status & keadaan daftar kosong | Terdapat data berstatus *Disetujui*, belum ada data berstatus *Ditolak* | 1. Klik chip filter **Ditolak**.<br>2. Klik tombol **Tampilkan Semua Data**. | Saat filter *Ditolak* aktif muncul kartu keadaan kosong (bukan pesan error); saat tombol reset diklik semua data tampil kembali. | Kartu keadaan kosong tampil rapi beserta tombol reset filter yang memulihkan daftar. | Lulus |
| **TC-06** | Penanganan kegagalan koneksi & sesi tidak aktif (Kondisi Gagal) | Halaman utama terbuka | 1. Klik ikon Wi-Fi di AppBar untuk simulasi error koneksi, lalu klik **Coba Lagi**.<br>2. Klik **Logout** pada kartu sesi lalu coba kirim form. | Simulasi error menampilkan kartu merah dengan tombol **Coba Lagi** yang memulihkan data; saat sesi nonaktif pengiriman ditolak dengan pesan HTTP 401. | Kartu error dan pemulihan **Coba Lagi** berfungsi normal, serta pengiriman tanpa sesi ditolak dengan pesan HTTP 401. | Lulus |
| **TC-07** | Tata letak responsif pada lebar 400 px dan 900 px | Aplikasi berjalan di Chrome & widget test | 1. Uji tampilan pada lebar `400 x 800 px`.<br>2. Uji tampilan pada lebar `900 x 800 px`. | Lebar 400 px menampilkan 1 kolom tanpa overflow; lebar 900 px menampilkan 2 kolom daftar-detail berdampingan. | Kedua ukuran layar dirender bersih tanpa garis overflow (`tester.takeException()` bernilai `null`). | Lulus |
| **TC-08** | Pemasangan dan pengujian pada emulator Android (`app-release.apk`) | Android SDK & emulator Android | Jalankan `flutter build apk --release` dan `flutter install`. | APK terpasang dan alur utama berjalan pada emulator Android. | Belum dijalankan karena Android SDK / emulator belum terpasang di laptop pengembangan. | Belum diuji |

## 3. Bukti Pengujian

| ID test case | Nama berkas bukti | Informasi yang dibuktikan |
|:-------------|:------------------|:--------------------------|
| **TC-01 s.d. TC-07** | `bukti-pengujian/log-pengujian-dan-verifikasi.md` | Output eksekusi `flutter analyze` (`No issues found!`), `flutter test` (`All tests passed!`), `flutter build web --release`, serta catatan verifikasi interaktif pada Chrome. |

## 4. Pemeriksaan Project

| Perintah atau pemeriksaan | Hasil aktual | Catatan |
|:--------------------------|:-------------|:--------|
| `flutter pub get` | Berhasil (`Got dependencies!`) | Seluruh dependency terselesaikan tanpa konflik versi. |
| `flutter analyze` | `No issues found!` | 0 error dan 0 warning pada seluruh berkas `lib/` dan `test/`. |
| `flutter test` | `00:03 +3: All tests passed!` | Seluruh 3 skenario pengujian otomatis integrasi dan responsif lulus. |
| Menjalankan alur utama (`flutter run -d chrome`) | Berjalan lancar | Alur tambah pengajuan, detail, ubah status, filter, simulasi error, dan responsif 400/900 px berjalan sesuai harapan. |

## 5. Batasan Pengujian

- **Pengujian pada emulator dan perangkat fisik Android belum dilakukan (`TC-08`):** Lingkungan pengembangan saat ini belum memiliki instalasi Android SDK / Android Studio emulator sehingga perintah `flutter build apk --release` belum dapat dieksekusi dan dicatat jujur pada daftar tindak lanjut.
- **Penyimpanan data masih bersifat in-memory:** Data baru yang ditambahkan akan kembali ke 2 data awal apabila tab browser di-refresh penuh karena endpoint REST API kampus yang persisten belum diintegrasikan.

## 6. Catatan

Seluruh test case `TC-01` hingga `TC-07` telah dijalankan pada Candidate Release `1.0.0-rc.1`. Test case `TC-08` (pengujian pada target Android) ditandai **Belum diuji** dan dijadwalkan pada dokumen `tindak-lanjut.md` sebelum finalisasi proyek.