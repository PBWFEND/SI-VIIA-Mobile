# Laporan Project Akhir — RuangKita

| | |
|:--|:--|
| **Nama** | Agil Putra |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Versi** | 1.0.0 |

## 1. Judul
**RuangKita: Aplikasi Pengajuan Peminjaman Ruang dan Laboratorium Kampus**

## 2. Pendahuluan
Aplikasi ini ditujukan bagi mahasiswa yang perlu meminjam ruang kelas atau laboratorium kampus tetapi terhambat prosedur manual di loket. RuangKita membantu pengguna melihat daftar peminjaman, mengajukan peminjaman baru melalui formulir tervalidasi, dan memantau status pengajuan melalui antarmuka mobile yang responsif.

## 3. Metodologi

### 3.1 Kebutuhan
Kebutuhan diturunkan dari analisis masalah dan persona pada Tugas 1 serta dokumen kebutuhan Tugas 4. Kebutuhan utama:
- Menampilkan daftar peminjaman (Must)
- Mengajukan peminjaman baru (Must)
- Validasi isian formulir (Must)
- Penanganan gangguan koneksi (Should)
- Tata letak responsif (Could)

### 3.2 Rancangan dan Keputusan Teknis
- **Kebutuhan:** Data peminjaman perlu terbaca oleh lebih dari satu pengguna.  
  **Keputusan:** Menggunakan REST API (`GET`/`POST`) melalui paket `http`.  
  **Alasan:** Data lokal perangkat tidak dapat diakses pengguna lain.  
  **Konsekuensi:** Aplikasi memerlukan jaringan dan harus menangani kondisi memuat maupun gagal.

- **Kebutuhan:** Isian yang tidak sah tidak boleh dikirim ke server.  
  **Keputusan:** Menggunakan `Form`, `GlobalKey<FormState>`, dan validator pada setiap `TextFormField`.  
  **Alasan:** Pengguna memperoleh umpan balik langsung sebelum data dikirim.  
  **Konsekuensi:** Aturan validasi klien perlu selaras dengan pemeriksaan server.

- **Kebutuhan:** Kenyamanan tampilan pada layar sempit dan lebar.  
  **Keputusan:** Menggunakan `LayoutBuilder` dengan ambang 720 piksel.  
  **Alasan:** Tata letak ditentukan berdasarkan ruang tersedia, bukan jenis perangkat.  
  **Konsekuensi:** Perlu pengujian pada beberapa ukuran jendela.

### 3.3 Implementasi
Komponen utama:
- `lib/services/peminjaman_service.dart` — layanan `PeminjamanService` untuk `GET /posts` dan `POST /posts` dengan timeout dan penanganan error.
- `lib/models/peminjaman.dart` — model `Peminjaman` dan `StatusPeminjaman`.
- `lib/halaman-utama.dart` — halaman Integrated berisi daftar peminjaman, form pengajuan, validasi, dan layout responsif.
- `lib/main.dart` — mengarah ke `HalamanUtama`.
- Berkas fitur lama (`crud-lokal.dart`, `halaman-fitur.dart`, `halaman-validasi.dart`, `form-interaksi.dart`, dll.) tersedia di `lib/` namun belum dipanggil oleh `main.dart` final.

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID | Kebutuhan | Fitur/Halaman | Status | Bukti |
|:--|:--|:--|:--|:--|
| F-01 | Melihat daftar peminjaman | Halaman utama (`ListView.builder`) | Selesai | `tc01-daftar.png` |
| F-02 | Mengajukan peminjaman baru | Form "Tambah Peminjaman" | Selesai | `tc02-validasi.png`, `tc03-sukses.png` |
| F-03 | Validasi isian | `TextFormField` validator | Selesai | `tc02-validasi.png` |
| F-04 | Penanganan error koneksi | Pesan error + "Coba Lagi" | Selesai | `tc05-error.png` |
| F-05 | Tata letak responsif | `LayoutBuilder` | Selesai | `tc04-responsif.png` |
| F-06 | CRUD lokal (Tugas 7) | `crud-lokal.dart` | Belum diaktifkan di `main.dart` | — |
| F-07 | Lampiran foto (Tugas 11) | `halaman-fitur.dart` | Belum diaktifkan di `main.dart` | — |
| F-08 | Validasi HP & durasi (Tugas 12) | `halaman-validasi.dart` | Belum diaktifkan di `main.dart` | — |

### Implementasi Fitur
- **Daftar peminjaman** — membaca `GET /posts`, lalu menampilkan kartu nama ruang, keterangan, dan status.
- **Form pengajuan** — input *Nama Ruang / Laboratorium* dan *Nama Peminjam* dengan validator; tombol **Kirim Peminjaman** memanggil `POST /posts`.
- **Penanganan gangguan** — pesan kesalahan dari `ClientException`/timeout tampil beserta tombol **Coba Lagi**.
- **Tata letak adaptif** — dua kolom saat lebar ≥720px, satu kolom saat lebih sempit.

### Hasil Pengujian

| Kode | Skenario | Harapan | Hasil nyata | Status | Bukti |
|:--|:--|:--|:--|:--|:--|
| TC-01 | Buka aplikasi dengan jaringan aktif | Daftar peminjaman tampil | Daftar tampil, status "Menunggu" | Lulus | `tc01-daftar.png` |
| TC-02 | Form kosong lalu kirim | Pesan validasi muncul, data tidak terkirim | Pesan tampil, data tertahan | Lulus | `tc02-validasi.png` |
| TC-03 | Isi form benar lalu kirim | Notifikasi sukses dan daftar bertambah | Notifikasi tampil, daftar diperbarui | Lulus | `tc03-sukses.png` |
| TC-04 | Kecilkan jendela <720px | Tampilan berubah satu kolom | Satu kolom, tanpa luapan | Lulus | `tc04-responsif.png` |
| TC-05 | Ubah `_baseUrl` menjadi salah | Pesan error dan tombol "Coba Lagi" muncul | Keduanya tampil | Lulus | `tc05-error.png` |

Pemeriksaan teknis:
- `flutter pub get` → berhasil (`Got dependencies!`)
- `flutter analyze` → 0 error, 10 catatan informatif (gaya penamaan berkas dan API lama)
- `flutter test` → belum tersedia uji otomatis
- `flutter build apk --release` → berhasil dibuat pada lingkungan Android SDK (`app-release.apk`, ±45,6 MB)
- Menjalankan alur utama → berjalan di Chrome

## 5. Pembahasan
Pada TC-01 sampai TC-05, hasil nyata sesuai dengan harapan: daftar tampil, validasi menahan pengiriman tidak sah, pengiriman berhasil, tata letak menyesuaikan ukuran jendela, dan gangguan koneksi ditangani dengan pesan serta tombol pemulihan. `flutter analyze` tidak menemukan error; catatan yang tersisa hanya soal nama berkas bergaya kebab-case dan API yang sudah ditandai usang.

Kendala selama pengembangan:
- Instalasi Android SDK/NDK di Windows sempat gagal karena argumen `ndk;28.2.13676358` terpecah tanpa tanda kutip; diatasi dengan `android.exe sdk install ndk/28.2.13676358`.
- Perubahan model `Peminjaman` antar tugas membuat berkas Tugas 10 error; diatasi dengan menghapus berkas lama yang tidak terpakai.

Rencana perbaikan lanjutan:
- Mengganti API simulasi dengan backend RuangKita nyata.
- Menyatukan fitur CRUD lokal, lampiran foto, validasi HP/durasi, dan pencegah pengiriman ganda ke satu alur `main.dart`.
- Menambahkan penyimpanan permanen dan uji otomatis.
- Menguji alur utama pada emulator/perangkat Android.

## 6. Kesimpulan

**Ketercapaian CPMK-5.** RuangKita telah menghasilkan aplikasi mobile dengan alur utama: menampilkan daftar peminjaman, mengisi form tervalidasi, mengirim pengajuan ke REST API, menangani gangguan koneksi, dan menyesuaikan tata letak. Bukti pengujian `tc01`–`tc05`, hasil `flutter analyze`, serta build APK yang berhasil menunjukkan solusi dapat dijalankan dan dipertanggungjawabkan melalui berkas yang dikumpulkan.

**Keterbatasan.** Data masih berasal dari layanan tiruan, penyimpanan belum permanen, sejumlah fitur lama belum aktif di `main.dart` final, dan pengujian Android belum menyeluruh.

**Refleksi dan kontribusi individu.** Kontribusi saya mencakup perancangan alur, implementasi form dan validasi, integrasi REST API, perbaikan bug pengiriman ganda, penataan tata letak responsif, hingga penyusunan dokumentasi dan bukti pengujian. Dari hasil pengujian, integrasi data dan penanganan error terbukti paling menentukan mutu aplikasi. Prioritas pengembangan berikutnya adalah menyatukan semua fitur ke satu alur dan mengganti layanan simulasi dengan backend nyata.

## Pernyataan Penggunaan AI
ChatGPT dipakai sebagai alat bantu menyusun kerangka laporan dan dokumentasi. Pengujian, tangkapan layar, serta pemeriksaan kode dilakukan sendiri oleh penulis.