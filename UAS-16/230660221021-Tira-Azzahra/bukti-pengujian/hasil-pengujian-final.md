# Bukti Pengujian Final — SI Perpustakaan Kampus (v1.0.0+1)

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA
- **Tanggal Pengujian:** 2 Januari 2027
- **Versi Aplikasi:** `1.0.0+1` (Final Release UAS-16)

## 1. Hasil Analisis Statis (`flutter analyze`)

- **Perintah dijalankan:** `flutter analyze` pada direktori workspace `D:\SI-VIIA\app_uji`
- **Keluaran terminal:**
  - `Analyzing app_uji...`
  - `No issues found! (ran in 2.6s)`

## 2. Hasil Pengujian Otomatis (`flutter test`)

- **Perintah dijalankan:** `flutter test` pada direktori workspace `D:\SI-VIIA\app_uji`
- **Keluaran terminal:**
  - `00:01 +0: Alur integrasi: tambah pengajuan muncul di daftar dan detail`
  - `00:02 +1: Ubah status pada detail langsung memperbarui daftar & filter`
  - `00:03 +2: Tata letak responsif pada lebar sempit 400 px tanpa overflow`
  - `00:03 +3: All tests passed!`

## 3. Hasil Build Rilis Web (`flutter build web --release`)

- **Perintah dijalankan:** `flutter build web --release` pada direktori workspace `D:\SI-VIIA\app_uji`
- **Keluaran terminal:**
  - `Compiling lib\main.dart for the Web... 19.2s`
  - `✓ Built build\web`

## 4. Ringkasan Verifikasi Fitur Final pada Google Chrome

- **TC-01 & TC-03 (Daftar & Tambah Pengajuan):** Halaman utama tampil dengan indikator *Sesi Mahasiswa Aktif (HTTPS Ready)* dan 2 data awal; pengisian formulir dengan data valid menambahkan item baru ke urutan pertama daftar dan panel detail tanpa reload.
- **TC-02 & TC-06 (Kondisi Gagal & Keamanan):** Validasi kolom wajib, batas ukuran lampiran foto `> 5.0 MB`, simulasi error koneksi (ikon Wi-Fi + tombol **Coba Lagi**), serta penolakan pengiriman saat sesi nonaktif (`HTTP 401`) berjalan sesuai aturan.
- **TC-04 & TC-05 (Sinkronisasi Status & Filter):** Perubahan status menjadi `Disetujui` langsung memperbarui tampilan pada detail maupun kartu daftar; chip filter `Ditolak` menampilkan kartu keadaan kosong beserta tombol **Tampilkan Semua Data**.
- **TC-07 (Dialog Konfirmasi Hapus — Tindak Lanjut Tugas 15):** Menekan ikon hapus menampilkan `AlertDialog` konfirmasi (*"Hapus Pengajuan?"*); tombol **Batal** mempertahankan item dan tombol **Hapus** menghapus item disertai notifikasi `SnackBar`.
- **TC-08 (Tata Letak Responsif):** Perubahan lebar viewport antara `400 px` (1 kolom + `ModalBottomSheet`) dan `900 px` (2 kolom daftar-detail berdampingan) dirender bersih tanpa overflow.