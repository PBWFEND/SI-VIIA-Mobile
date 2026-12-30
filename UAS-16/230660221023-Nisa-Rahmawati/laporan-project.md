# Laporan Project Akhir — UAS (Tugas 16)

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA
- **Versi Final:** `1.0.0-rc.1`

## 1. Judul

**Sistem Informasi Perpustakaan Kampus: Aplikasi Pemantauan Peminjaman Buku dan Pengajuan Berkas Administrasi Mahasiswa**

## 2. Pendahuluan

Project ini ditujukan bagi **mahasiswa dan pengelola perpustakaan kampus** yang mengalami **kesulitan memantau status peminjaman buku, memeriksa detail transaksi, serta melengkapi berkas administrasi bebas pustaka secara terpusat**. Aplikasi membantu pengguna untuk **melihat daftar transaksi peminjaman secara cepat, menyaring berdasarkan status, meninjau detail transaksi, dan mengajukan berkas administrasi dengan validasi input** melalui fitur **Daftar Peminjaman Responsif, Filter Status (`ChoiceChip`), Detail Transaksi, dan Formulir Pengajuan Berkas**.

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan utama ditentukan berdasarkan pengembangan berkelanjutan dari Tugas 1–15 serta dokumen `tugas-15/230660221023-Nisa-Rahmawati/pemetaan-kebutuhan.md`.

| ID | Kebutuhan Utama | Prioritas | Sumber |
|:---|:----------------|:----------|:-------|
| `F-01` | Menampilkan daftar transaksi peminjaman buku mahasiswa dari REST API | Tinggi | Kebutuhan utama Tugas 1–15 |
| `F-02` | Memfilter transaksi berdasarkan status (`dipinjam`, `menungguVerifikasiBerkas`, `bebasPustakaTerverifikasi`) | Tinggi | Pemetaan kebutuhan Tugas 15 |
| `F-03` | Menampilkan detail transaksi peminjaman berdasarkan ID yang dipilih | Tinggi | Pemetaan kebutuhan Tugas 15 |
| `F-04` | Menyediakan formulir dan unggah berkas administrasi dengan validasi input | Sedang | Pemetaan kebutuhan Tugas 15 |
| `F-05` | Menyesuaikan tata letak layar sempit (1 kolom) dan layar lebar (grid 2 kolom) | Sedang | Pengujian responsif Chrome |

### 3.2 Rancangan dan Keputusan Teknis

1. Untuk memenuhi **kebutuhan menampilkan informasi peminjam (nama, NIM, email) bersamaan dengan data transaksi peminjaman**, saya memilih **penggabungan REST API secara paralel menggunakan `Future.wait` pada `PerpustakaanIntegrasiService`** (`/users` dan `/todos?_limit=12`) karena mempercepat waktu muat dibandingkan pemanggilan berurutan dan memudahkan pemetaan `userId` ke `AnggotaModel`. Konsekuensinya, aplikasi bergantung pada ketersediaan jaringan; jika salah satu request gagal atau timeout, tampilan beralih ke pesan error dengan tombol **Coba Lagi**.
2. Untuk memenuhi **kebutuhan agar perubahan status transaksi dan lampiran berkas dari halaman pengajuan langsung tercermin di halaman detail dan daftar**, saya memilih **satu model data bersama (`DetailPeminjamanModel`) yang diteruskan melalui `Navigator.push` dan dikembalikan melalui `Navigator.pop`** karena menghindari duplikasi model dan mencegah ketidakkonsistenan data antarhalaman. Konsekuensinya, perubahan masih bersifat *in-memory* dan kembali ke data awal API saat aplikasi dimuat ulang.
3. Untuk memenuhi **kebutuhan mencegah data tidak valid (NIM bukan 12 digit, email salah, durasi di luar 1–14 hari, atau berkas > 5 MB) masuk ke state transaksi**, saya memilih **memisahkan seluruh aturan validasi ke kelas khusus `PerpustakaanValidator`** karena aturan mudah dibaca, konsisten, dan dapat dipakai ulang baik di `Form` maupun di `BerkasPerangkatService`. Konsekuensinya, penambahan jenis dokumen atau aturan baru perlu diperbarui pada satu file validator tersebut.

### 3.3 Implementasi

Project dibangun menggunakan **Flutter `3.47.5`** dan **Dart `>=3.0.0 <4.0.0`**. Komponen utama yang diimplementasikan pada `final-app/`:
- **`HalamanDaftarPeminjaman` (`lib/pages/halaman_daftar_peminjaman.dart`):** memenuhi `F-01`, `F-02`, dan `F-05` dengan memuat data paralel API, menampilkan `ChoiceChip` filter status, dan menerapkan `LayoutBuilder`.
- **`HalamanDetailPeminjaman` (`lib/pages/halaman_detail_peminjaman.dart`):** memenuhi `F-03` dengan menampilkan informasi transaksi lengkap berdasarkan ID serta tombol navigasi ke pengajuan berkas.
- **`HalamanPengajuanBerkas` (`lib/pages/halaman_pengajuan_berkas.dart`):** memenuhi `F-04` dengan formulir pengajuan, validasi `PerpustakaanValidator`, dan unggah berkas via `file_picker` (`BerkasPerangkatService`).
- **`test/integrasi_release_test.dart`:** pengujian otomatis alur navigasi daftar ke detail transaksi `#101`.

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID kebutuhan | Kebutuhan | Fitur atau halaman | Status | Bukti |
|:-------------|:----------|:------------------|:-------|:------|
| `F-01` | Daftar peminjaman buku mahasiswa dari REST API | `HalamanDaftarPeminjaman` (`lib/pages/halaman_daftar_peminjaman.dart`) | Selesai | `TC-05`, `bukti-pengujian/01-daftar-lembar.png` |
| `F-02` | Filter transaksi berdasarkan status | `ChoiceChip` filter status pada `HalamanDaftarPeminjaman` | Selesai | `TC-05`, `bukti-pengujian/01-daftar-lembar.png` |
| `F-03` | Detail transaksi berdasarkan ID | `HalamanDetailPeminjaman` (`lib/pages/halaman_detail_peminjaman.dart`) | Selesai | `TC-01`, `bukti-pengujian/hasil-pengujian-otomatis.md` |
| `F-04` | Formulir & unggah berkas administrasi | `HalamanPengajuanBerkas` (`lib/pages/halaman_pengajuan_berkas.dart`) | Selesai (state lokal) | `TC-04` (belum diuji otomatis) |
| `F-05` | Tata letak responsif layar sempit & lebar | `LayoutBuilder` & `ConstrainedBox` | Selesai | `TC-05`, `bukti-pengujian/01-daftar-lembar.png` |

### Implementasi Fitur

Seluruh fitur utama (`F-01` hingga `F-05`) telah terhubung dalam satu alur navigasi yang utuh. Saat aplikasi dibuka, data transaksi langsung dimuat dari REST API JSONPlaceholder dan disusun dalam tampilan responsif (1 kolom pada lebar `< 700 px`, grid 2 kolom pada lebar `>= 700 px`). Pengguna dapat menyaring transaksi dengan `ChoiceChip`, mengetuk salah satu kartu untuk membuka halaman detail transaksi berdasarkan ID, lalu melanjutkan ke formulir pengajuan berkas administrasi yang dilindungi oleh aturan validasi terpusat pada `PerpustakaanValidator`.

### Hasil Pengujian

| ID test | Skenario | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|:--------|:---------|:---------------------|:-------------|:------:|:------|
| `TC-01` | Alur terintegrasi daftar ke detail transaksi `#101` (`flutter test`) | Transaksi `#101` tampil dan setelah diketuk membuka `Detail Transaksi #101` beserta tombol `Lengkapi / Unggah Berkas Administrasi` | Seluruh assertion lulus setelah penyesuaian `findsWidgets` pada pencarian nama `Nisa Rahmawati` | Lulus | `bukti-pengujian/hasil-pengujian-otomatis.md` |
| `TC-02` | Validasi dependency & analisis statis (`flutter pub get` & `flutter analyze`) | Seluruh dependency terunduh dan `flutter analyze` menghasilkan `No issues found!` | 37 dependency terunduh; `No issues found! (ran in 8.5s)` | Lulus | `bukti-pengujian/hasil-pengujian-otomatis.md` |
| `TC-03` | Perbaikan parameter `minimumSize` pada widget `SizedBox` | Tidak ada error kompilasi `undefined_named_parameter` | 6 error `minimumSize` diperbaiki menjadi `height: 48` / `width: 160, height: 48` dan lulus | Lulus | `bukti-pengujian/hasil-pengujian-otomatis.md` |
| `TC-04` | Validasi input tidak valid (NIM < 12 digit / file > 5 MB) | Pesan validasi merah muncul dan mencegah penyimpanan | Belum dibuatkan automated test terpisah | Belum diuji | - |
| `TC-05` | Menjalankan aplikasi & grid 2 kolom di Google Chrome (`flutter run -d chrome`) | Banner identitas `v1.0.0-rc.1`, chip filter status, dan daftar kartu peminjaman tampil rapi dalam 2 kolom | Aplikasi berhasil berjalan pada `localhost:61035` dan menampilkan data JSONPlaceholder dengan rapi tanpa error | Lulus | `bukti-pengujian/01-daftar-lembar.png` |
| `TC-06` | Build Android APK (`flutter build apk --release`) | Berkas `app-release.apk` terbangun tanpa error | Gagal dengan pesan `[!] No Android SDK found. Try setting the ANDROID_HOME environment variable.` | Belum diuji | - |

## 5. Pembahasan

- Pada `TC-01`, hasil aktual **sesuai** dengan harapan karena setelah assertion pencarian teks `Nisa Rahmawati` diubah menjadi `findsWidgets` (teks tersebut muncul baik di banner maupun kartu transaksi), seluruh pengujian widget lulus. Tindak lanjutnya adalah menjaga keunikan finder pada pengujian otomatis berikutnya.
- Pada `TC-02` dan `TC-03`, hasil aktual **sesuai** dengan harapan karena 6 error `minimumSize` pada `SizedBox` telah diperbaiki sehingga `flutter analyze` menampilkan `No issues found!`. Tindak lanjutnya adalah rutin menjalankan `flutter analyze` setiap kali melakukan perubahan kode.
- Pada `TC-05`, hasil aktual **sesuai** dengan harapan karena tampilan responsif grid 2 kolom, banner versi, chip filter, dan data API tampil dengan baik di Google Chrome (`localhost:61035`).
- Pada `TC-04`, hasil aktual **belum diuji** secara otomatis karena keterbatasan waktu pengujian unit/widget tambahan. Tindak lanjutnya adalah menambahkan widget test khusus untuk menguji skenario input tidak valid pada `HalamanPengajuanBerkas`.
- Pada `TC-06`, hasil aktual **tidak sesuai** dengan harapan karena Android SDK (`ANDROID_HOME`) belum terpasang pada perangkat lokal. Tindak lanjutnya adalah memasang Android Studio dan mengonfigurasi environment variable `ANDROID_HOME` agar build APK dapat dilakukan.

## 6. Kesimpulan

- **Ketercapaian CPMK-5:** Kemampuan menghasilkan, menguji, mendokumentasikan, dan mempertanggungjawabkan solusi aplikasi mobile telah dibuktikan melalui kode sumber lengkap pada `final-app/`, dokumentasi teknis di `README.md` dan `laporan-project.md`, serta hasil pemeriksaan aktual (`flutter analyze`, `flutter test`, dan tangkapan layar Chrome) pada folder `bukti-pengujian/`.
- **Batasan:** Penyimpanan data transaksi dan berkas masih bersifat *in-memory* (belum tersimpan permanen di backend), automated test untuk validasi input negatif (`TC-04`) belum dibuat, dan build Android APK (`TC-06`) belum dapat dijalankan karena Android SDK belum terpasang di perangkat lokal.
- **Refleksi dan kontribusi individu:** Kontribusi saya mencakup perancangan antarmuka responsif, integrasi REST API paralel dengan `Future.wait`, pemisahan validasi pada `PerpustakaanValidator`, perbaikan 6 error `SizedBox` dan assertion widget test, serta penyusunan dokumentasi dan bukti pengujian. Dari hasil pengujian, saya mengetahui bahwa kejelasan finder pada widget test dan kesiapan environment (Android SDK) sangat memengaruhi proses rilis aplikasi. Pengembangan berikutnya yang perlu diprioritaskan adalah integrasi penyimpanan backend permanen serta penambahan widget test untuk validasi form karena hal tersebut meningkatkan keandalan aplikasi secara menyeluruh.
- **Deklarasi Penggunaan AI:** Dalam penyusunan project dan dokumentasi ini, AI digunakan sebagai alat bantu untuk membantu debugging error kompilasi (`SizedBox`), merapikan struktur dokumentasi Markdown, dan menyusun draf laporan akhir berdasarkan data serta hasil pengujian aktual yang saya jalankan secara mandiri.