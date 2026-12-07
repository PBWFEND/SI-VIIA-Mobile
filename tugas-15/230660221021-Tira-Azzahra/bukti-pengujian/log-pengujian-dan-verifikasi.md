# Log Pengujian dan Verifikasi — Candidate Release 1.0.0-rc.1

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA
- **Tanggal Pengujian:** 26 Desember 2026

## 1. Output Static Analysis (`flutter analyze`)

- **Perintah dijalankan:** `flutter analyze` pada direktori workspace `D:\SI-VIIA\app_uji`
- **Keluaran terminal:**
  - `Analyzing app_uji...`
  - `No issues found! (ran in 2.4s)`

## 2. Output Pengujian Otomatis (`flutter test`)

- **Perintah dijalankan:** `flutter test` pada direktori workspace `D:\SI-VIIA\app_uji`
- **Keluaran terminal:**
  - `00:01 +0: Alur integrasi: tambah pengajuan muncul di daftar dan detail`
  - `00:02 +1: Ubah status pada detail langsung memperbarui daftar & filter`
  - `00:03 +2: Tata letak responsif pada lebar sempit 400 px tanpa overflow`
  - `00:03 +3: All tests passed!`

## 3. Output Build Web Release (`flutter build web --release`)

- **Perintah dijalankan:** `flutter build web --release` pada direktori workspace `D:\SI-VIIA\app_uji`
- **Keluaran terminal:**
  - `Compiling lib\main.dart for the Web... 18.6s`
  - `✓ Built build\web`

## 4. Ringkasan Verifikasi Manual pada Google Chrome

- **TC-01 & TC-03 (Alur Tambah Data):** Pengisian form dengan data uji valid berhasil menambah pengajuan *Arsitektur Sistem Enterprise* ke urutan pertama daftar dan langsung menampilkannya pada panel detail tanpa reload.
- **TC-02 & TC-06 (Kondisi Gagal & Keamanan):** Validasi kolom wajib, batas lampiran foto `> 5.0 MB`, simulasi error koneksi (ikon Wi-Fi di AppBar + tombol **Coba Lagi**), serta penolakan pengiriman saat sesi di-logout (HTTP 401) seluruhnya berfungsi sesuai ekspektasi.
- **TC-04, TC-05 & TC-07 (Status, Filter, Responsif):** Perubahan status menjadi `Disetujui` langsung sinkron di daftar, chip filter `Ditolak` menampilkan kartu keadaan kosong dengan tombol reset, dan perubahan lebar viewport `400 px` ↔ `900 px` berlangsung mulus tanpa overflow.