# Sistem Informasi Perpustakaan Kampus — Project Akhir (UAS / Tugas 16)

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA
- **Versi Final:** `1.0.0-rc.1`
- **Branch Pengumpulan:** `230660221023`

## Deskripsi Project

**Sistem Informasi Perpustakaan Kampus** adalah aplikasi berbasis Flutter (target Web/Chrome) untuk membantu mahasiswa dan pengelola perpustakaan memantau daftar transaksi peminjaman buku, memfilter transaksi berdasarkan status, memeriksa detail transaksi, serta melengkapi pengajuan berkas administrasi bebas pustaka secara terpusat.

## Prasyarat

- **Flutter SDK:** `3.47.5` (atau kompatibel)
- **Dart SDK:** `>=3.0.0 <4.0.0`
- **Target yang didukung:** Google Chrome (`flutter run -d chrome`)
- **Koneksi internet:** Diperlukan untuk memuat data paralel dari REST API JSONPlaceholder (`/users` dan `/todos?_limit=12`)
- **Catatan Android SDK:** Android SDK belum terpasang di perangkat lokal (`ANDROID_HOME` belum dikonfigurasi), sehingga target build APK belum dapat dijalankan secara lokal.

## Dependency Utama

Dikelola pada `final-app/pubspec.yaml` (37 dependency terunduh melalui `flutter pub get`), di antaranya:
- `http` / layanan REST API untuk mengambil data dari JSONPlaceholder
- `file_picker` untuk memilih berkas administrasi dari perangkat
- `flutter_test` untuk automated widget test

## Cara Menjalankan Project

1. Masuk ke folder aplikasi final:
   ```bash
   cd UAS-16/final-app
   ```
2. Unduh seluruh dependency:
   ```bash
   flutter pub get
   ```
3. Jalankan pemeriksaan statis kode:
   ```bash
   flutter analyze
   ```
4. Jalankan pengujian otomatis (widget test):
   ```bash
   flutter test
   ```
5. Jalankan aplikasi di Google Chrome:
   ```bash
   flutter run -d chrome
   ```

## Fitur Utama

1. **Daftar Peminjaman Buku Mahasiswa (`HalamanDaftarPeminjaman`)**
   - Menggabungkan data paralel dari `/users` dan `/todos?_limit=12` menggunakan `Future.wait`.
   - Menampilkan banner identitas versi (`v1.0.0-rc.1`) dan daftar kartu transaksi.
   - Mendukung tata letak responsif: 1 kolom pada layar sempit (`< 700 px`) dan grid 2 kolom pada layar lebar (`>= 700 px`).
2. **Filter Status Transaksi (`ChoiceChip`)**
   - Menyaring daftar transaksi berdasarkan `StatusTransaksiPustaka`: `Semua`, `Sedang Dipinjam` (`dipinjam`), `Menunggu Verifikasi` (`menungguVerifikasiBerkas`), dan `Bebas Pustaka` (`bebasPustakaTerverifikasi`).
3. **Detail Transaksi (`HalamanDetailPeminjaman`)**
   - Menampilkan detail lengkap transaksi berdasarkan ID yang dipilih dari daftar.
   - Menyediakan navigasi menuju halaman pengajuan/unggah berkas administrasi.
4. **Formulir & Unggah Berkas Administrasi (`HalamanPengajuanBerkas`)**
   - Validasi input terpusat menggunakan `PerpustakaanValidator` (NIM 12 digit, format email, durasi 1–14 hari, dan ukuran berkas maksimal 5 MB).
   - Pemilihan berkas menggunakan `file_picker` melalui `BerkasPerangkatService`.

## Versi dan Status Pengujian

- **Versi:** `1.0.0-rc.1`
- **`flutter pub get`:** Berhasil (`Changed 37 dependencies!`)
- **`flutter analyze`:** Lulus (`No issues found! (ran in 8.5s)`)
- **`flutter test`:** Lulus (`test/integrasi_release_test.dart`)
- **`flutter run -d chrome`:** Berhasil berjalan di `localhost:61035`

## Batasan Project

- Perubahan status transaksi dan lampiran berkas masih bersifat *in-memory* (akan kembali ke data awal API saat aplikasi dimuat ulang karena belum terhubung ke database backend permanen).
- Pengujian otomatis saat ini baru mencakup alur integrasi daftar ke detail transaksi `#101` (validasi input negatif belum dibuatkan automated test terpisah).
- Build Android APK (`flutter build apk --release`) belum dapat dilakukan di perangkat lokal karena Android SDK (`ANDROID_HOME`) belum terpasang.