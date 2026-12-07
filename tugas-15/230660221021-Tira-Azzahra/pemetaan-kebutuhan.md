# Pemetaan Kebutuhan dan Arsitektur Project — SI Perpustakaan Kampus

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA

## 1. Tabel Pemetaan Kebutuhan ke Implementasi

| Kebutuhan | Fitur atau halaman | Status | Alasan atau catatan |
|:----------|:------------------|:------:|:--------------------|
| **KB-01:** Mahasiswa dapat melihat seluruh daftar pengajuan peminjaman buku beserta status terkininya. | `HalamanUtamaPerpustakaan` (`_bangunDaftarPanel` pada `lib/main.dart`) | Selesai | Menampilkan daftar kartu pengajuan lengkap dengan judul buku, nama pemohon, NIM, dan label status (`TC-01`). |
| **KB-02:** Mahasiswa dapat mengajukan peminjaman buku baru dengan validasi format input dan lampiran foto kondisi buku. | `HalamanFormPengajuan` (`lib/main.dart`) & `PengajuanValidator` (`lib/validators/pengajuan_validator.dart`) | Selesai | Memvalidasi nama, NIM 12 digit, email, judul buku, kode katalog, durasi 1–14 hari, serta batas lampiran 5.0 MB (`TC-02`, `TC-03`). |
| **KB-03:** Pengguna dapat melihat rincian pengajuan dan memperbarui status verifikasi (`Disetujui` / `Ditolak`) secara sinkron. | `_bangunDetailKartu` (`lib/main.dart`) & `PerpustakaanIntegrasiService.ubahStatus` | Selesai | Menggunakan `id` unik (`PMJ-2026-xxx`) sehingga perubahan status pada panel/sheet detail langsung memperbarui daftar (`TC-04`). |
| **KB-04:** Pengguna dapat menyaring daftar pengajuan berdasarkan status tanpa mengubah data sumber. | `_bangunBilanganFilter` & getter `_daftarTersaring` (`lib/main.dart`) | Selesai | Menyaring tampilan menggunakan `ChoiceChip` dan menampilkan keadaan kosong bila tidak ada data yang cocok (`TC-05`). |
| **KB-05:** Aplikasi menjamin keamanan akses dasar (validasi sesi & protokol HTTPS) serta menangani kondisi gagal koneksi. | `PerpustakaanIntegrasiService` & kartu error koneksi di `lib/main.dart` | Selesai | Menolak pengiriman tanpa sesi aktif (HTTP 401) dan menyediakan tombol **Coba Lagi** saat koneksi gagal (`TC-06`). |
| **KB-06:** Antarmuka aplikasi responsif pada layar ponsel sempit (400 px) maupun layar lebar (900 px) tanpa overflow. | `LayoutBuilder` pada `HalamanUtamaPerpustakaan` dan `HalamanFormPengajuan` | Selesai | Beralih otomatis antara tata letak 1 kolom (`< 720 px`) dan 2 kolom berdampingan (`>= 720 px`) (`TC-07`). |
| **KB-07:** Data pengajuan tersimpan secara persisten ke database/REST API kampus dan diuji pada perangkat Android. | Integrasi HTTP eksternal & build APK Android | Sebagian | Saat ini berjalan stabil dengan service memori terpusat di Web Chrome; persistensi API nyata dan uji APK Android masuk ke daftar tindak lanjut UAS. |

## 2. Alur Arsitektur Implementasi

1. **Presentation Layer (`HalamanUtamaPerpustakaan` & `HalamanFormPengajuan` di `lib/main.dart`)**
   - Bertugas merender tampilan daftar, filter status, panel detail, serta form pengajuan peminjaman, sekaligus menyesuaikan tata letak melalui `LayoutBuilder`.
2. **Validation Layer (`PengajuanValidator` di `lib/validators/pengajuan_validator.dart`)**
   - Memeriksa keabsahan 6 kolom input wajib (nama, NIM 12 digit, email, judul buku, kode katalog, durasi 1–14 hari) dan batas ukuran lampiran foto maksimal `5.0 MB` sebelum dikirim ke service.
3. **State Management (`_HalamanUtamaPerpustakaanState` di `lib/main.dart`)**
   - Mengelola state pilihan filter, item terpilih, indikator loading, dan simulasi error koneksi, lalu memanggil `setState()` setelah operasi service selesai.
4. **Service / Single Source of Truth (`PerpustakaanIntegrasiService` di `lib/services/perpustakaan_integrasi_service.dart`)**
   - Menjadi satu-satunya sumber data pengajuan di memori aplikasi, memeriksa validitas sesi pengguna (`HTTP 401` jika nonaktif), dan memvalidasi skema HTTPS endpoint.
5. **Domain Model (`PengajuanBuku` & `enum StatusPengajuan` di `lib/models/pengajuan_buku_model.dart`)**
   - Menyediakan struktur kontrak data tunggal dengan `id` unik (`PMJ-2026-xxx`) dan method `copyWith()` agar perubahan data konsisten di seluruh halaman.

## 3. Keputusan Teknis Utama

### Keputusan 1: Penyeragaman Kontrak Data Tunggal (`PengajuanBuku` dan `enum StatusPengajuan`)
- **Kebutuhan:** Halaman daftar, filter status, panel detail, dan form pengajuan harus menampilkan serta memperbarui status peminjaman secara konsisten.
- **Keputusan:** Membuat satu kelas model `PengajuanBuku` dengan kunci `id` unik, method `copyWith()`, dan `enum StatusPengajuan` pada `lib/models/pengajuan_buku_model.dart`.
- **Alasan:** Mencegah perbedaan penulisan teks status atau tipe field antarhalaman yang sering memicu bug sinkronisasi saat fitur digabungkan.
- **Konsekuensi:** Setiap perubahan struktur atribut pengajuan cukup dilakukan di satu berkas model dan langsung terdeteksi oleh compiler Dart di seluruh halaman.

### Keputusan 2: Penggunaan `LayoutBuilder` Berbasis Lebar Ruang (`720 px`)
- **Kebutuhan:** Aplikasi harus nyaman digunakan baik pada layar ponsel sempit (`400 px`) maupun layar tablet/desktop (`900 px`) tanpa `RenderFlex overflowed`.
- **Keputusan:** Menggunakan `LayoutBuilder` dengan titik henti `constraints.maxWidth >= 720` untuk memisahkan tata letak 1 kolom (dengan `ModalBottomSheet` untuk detail) dan 2 kolom daftar-detail berdampingan.
- **Alasan:** `LayoutBuilder` membaca ruang lebar aktual yang tersedia bagi widget induk secara akurat dibandingkan bergantung pada jenis perangkat atau orientasi layar.
- **Konsekuensi:** Kode tampilan memerlukan dua cabang tata letak (`!layarLebar` dan `layarLebar`), namun menjamin nol overflow pada pengujian ukuran `400 px` maupun `900 px`.