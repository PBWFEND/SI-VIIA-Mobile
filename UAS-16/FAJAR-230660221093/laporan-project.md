# Laporan Project

| | |
|:--|:--|
| **Nama** | Fajar |
| **NIM** | 230660221093 |
| **Kelas** | SI-VIIA |
| **Domain** | Usaha mikro jasa — Glazent.pro (glass cleaning & nanocoating) |
| **test case & bug report** | Melakukan Test pada beberapa fitur |

---

## 1. Judul

**Glazent.pro: Aplikasi Pemantauan Pesanan dan Bukti Pekerjaan Layanan Glass Cleaning & Nanocoating**

## 2. Pendahuluan

Project ini ditujukan bagi pelanggan dan teknisi layanan Glazent.pro yang membutuhkan cara sederhana untuk memantau pesanan layanan glass cleaning/nanocoating. Masalah yang diangkat adalah pencatatan dan pemantauan pesanan yang masih mudah tercecer: pelanggan sulit melihat status pesanan, teknisi perlu melampirkan bukti pekerjaan, dan admin/teknisi perlu menandai pekerjaan selesai dengan dasar bukti yang jelas.

Aplikasi ini membantu pengguna melihat daftar pesanan beserta statusnya, membuat pengajuan layanan baru dengan input yang tervalidasi, melampirkan foto sebelum/sesudah pekerjaan, dan menandai pekerjaan selesai. Project ini merupakan project individu mata kuliah PAB yang dikembangkan bertahap dari Tugas 1 sampai Tugas 16.

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan utama dirumuskan berdasarkan domain Glazent.pro (jasa glass cleaning & nanocoating) dan tugas pertemuan sebelumnya.

| ID | Kebutuhan | Prioritas | Sumber |
|:---|:----------|:---------:|:-------|
| F-01 | Pengguna dapat mengajukan pemesanan/pengajuan layanan | Must | Tugas 4/5/12/14 (alur form pengajuan) |
| F-02 | Pengguna dapat melihat daftar dan status pesanan terkini | Must | Tugas 4/5/10/14 (daftar pesanan) |
| F-05 | Teknisi dapat mengunggah foto kondisi kaca sebelum dan sesudah pengerjaan | Must | Tugas 11 (fitur perangkat) |
| F-06 | Teknisi dapat menandai pekerjaan selesai setelah kedua foto ada | Must | Tugas 11 (aturan bisnis) |
| N-01 | Input form divalidasi dan penanganan data sensitif mengikuti prinsip keamanan praktis | Must | Tugas 12 |
| N-02 | Alur utama dapat diuji dan memiliki bukti pengujian | Must | Tugas 13/15/16 |
| N-03 | Tampilan responsif dan memiliki keadaan loading/kosong/error | Should | Tugas 10/14 |

### 3.2 Rancangan dan Keputusan Teknis

**Keputusan 1 — Service terpisah untuk integrasi API.** Untuk memenuhi kebutuhan F-02 dan integrasi data, saya memilih `IntegrasiService` yang memanggil 3 endpoint (`/users`, `/posts`, `/todos`) secara paralel dengan `Future.wait` karena sumber data saling independen dan UI tidak perlu menangani detail HTTP/JSON. Konsekuensinya, aplikasi bergantung pada jaringan/API simulasi; kegagalan ditangani dengan `ApiException` dan tampilan error + tombol coba lagi.

**Keputusan 2 — Satu model dan satu enum status.** Untuk memenuhi konsistensi status antarhalaman, saya memilih model `PesananRingkas` dan enum `StatusPesanan` (`menunggu`, `dijadwalkan`, `selesai`) sebagai sumber tunggal karena filter, kartu daftar, dan halaman bukti pekerjaan perlu makna status yang sama. Konsekuensinya, perubahan status cukup dilakukan melalui `setState` berdasarkan `id` pesanan.

**Keputusan 3 — Validasi client dengan fungsi murni.** Untuk memenuhi N-01, saya memilih kelas `ValidasiInput` (fungsi murni: nama, email, tanggal, catatan, sanitasi) karena mudah dipakai di `TextFormField.validator` dan mudah diuji unit. Konsekuensinya, validasi client tetap harus dilengkapi validasi server pada backend nyata; saat ini backend pengajuan masih simulasi.

**Keputusan 4 — Fitur foto melalui service/device wrapper.** Untuk memenuhi F-05, saya memilih `FotoService`/`ValidasiFoto` yang dipanggil dari `HalamanBuktiPekerjaan` karena akses kamera/galeri perlu penanganan pembatalan, izin ditolak, dan validasi file. Konsekuensinya, pengujian otomatis memakai service tiruan, sedangkan uji perangkat nyata masih perlu dilakukan terpisah.

### 3.3 Implementasi

| Komponen | Kebutuhan | Keterangan implementasi |
|:---------|:----------|:------------------------|
| `lib/main.dart` | F-02, N-03 | Halaman daftar, ringkasan status, filter, loading/kosong/error, navigasi ke form/bukti pekerjaan. |
| `lib/services/integrasi_service.dart` | F-02 | Fetch 3 endpoint, parsing JSON, gabung data, penentuan status. |
| `lib/models/*` | F-02 | Model `DataPelanggan`, `DataPesanan`, `DataProgres`, `PesananRingkas`. |
| `lib/halaman-validasi-pesanan.dart` | F-01, N-01 | Form pengajuan, validator, sanitasi, simulasi HTTPS, pengembalian `HasilPengajuan`. |
| `lib/services/validasi_input.dart` | N-01 | Fungsi validasi/sanitasi input. |
| `lib/halaman-bukti-pekerjaan.dart` | F-05, F-06 | Slot foto sebelum/sesudah, tombol Tandai Selesai, callback status. |
| `lib/services/foto_service.dart`, `validasi_foto.dart` | F-05 | Akses kamera/galeri, validasi, error/izin/pembatalan. |
| `test/*` | N-02 | 45 test otomatis (service, widget, validasi, integrasi halaman). |

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID kebutuhan | Kebutuhan | Fitur atau halaman | Status | Bukti |
|:-------------|:----------|:------------------|:-------|:------|
| F-01 | Pengguna dapat mengajukan pengajuan layanan | Form Pengajuan Aman (`HalamanValidasiPesanan`) | Sebagian (simulasi) | TC-05, `tugas13_validasi_dan_form_test.dart` |
| F-02 | Pengguna dapat melihat daftar/status pesanan | Daftar Pesanan Terintegrasi (`HalamanDaftarPesanan`) | Selesai (prototype) | TC-01, TC-02, TC-03 |
| F-05 | Teknisi dapat unggah foto sebelum/sesudah | Bukti Pekerjaan (`HalamanBuktiPekerjaan`) | Selesai (prototype) | TC-04, TC-06, TC-07 |
| F-06 | Tandai selesai hanya setelah dua foto ada | Tombol "Tandai Selesai" + callback `onSelesai` | Selesai | TC-06, TC-08 |
| N-01 | Validasi input & keamanan praktis | `ValidasiInput`, sanitasi, HTTPS konstanta, error aman | Selesai (scope tugas) | TC-05, `flutter-analyze.txt` |
| N-02 | Pengujian dan bukti | Test otomatis + log build/analyze | Selesai (otomatis) | `flutter-test.txt`, `flutter-analyze.txt` |
| N-03 | UI responsif & kondisi loading/kosong/error | LayoutBuilder, TampilanLoading/Kosong/Error, filter kosong | Selesai | TC-01 s.d. TC-03, TC-09 |

### Implementasi Fitur

Fitur utama yang selesai adalah alur end-to-end: daftar pesanan dimuat dari service integrasi, pengguna dapat membuat pengajuan baru lewat form tervalidasi, pengajuan baru muncul di daftar, pengguna dapat membuka detail pesanan untuk melampirkan bukti foto, lalu menandai pekerjaan selesai sehingga status pada daftar diperbarui. Kondisi loading, kosong, error, pembatalan foto, izin ditolak, dan input tidak valid ditangani dengan pesan yang sesuai.

### Hasil Pengujian

| ID test | Skenario | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|:--------|:---------|:---------------------|:-------------|:------:|:------|
| TC-01 | Muat daftar pesanan (loading lalu sukses) | Loading tampil lalu 20 pesanan + ringkasan status tampil | Sesuai (test widget lulus) | Lulus | `bukti-pengujian/flutter-test.txt` |
| TC-02 | Data kosong | Tampilan kosong + tombol Muat Ulang | Sesuai | Lulus | `bukti-pengujian/flutter-test.txt` |
| TC-03 | Error lalu coba lagi | Pesan error, tombol Coba Lagi, muat ulang berhasil | Sesuai | Lulus | `bukti-pengujian/flutter-test.txt` |
| TC-04 | Buka detail bukti pekerjaan | Halaman bukti pekerjaan terbuka | Sesuai | Lulus | `bukti-pengujian/flutter-test.txt` |
| TC-05 | Submit form kosong (input tidak valid) | Pesan validasi nama/email/tanggal/catatan tampil | Sesuai | Lulus | `bukti-pengujian/flutter-test.txt` |
| TC-06 | Lampirkan 2 foto lalu tandai selesai | Tombol aktif setelah 2 foto; status selesai; slot terkunci | Sesuai | Lulus | `bukti-pengujian/flutter-test.txt` |
| TC-07 | Pembatalan/izin ditolak/validasi foto gagal | Pesan sesuai kondisi; ada Coba Lagi untuk error | Sesuai | Lulus | `bukti-pengujian/flutter-test.txt` |
| TC-08 | Status selesai kembali ke daftar | Status item diperbarui berdasarkan id | Sesuai (kode + test terkait) | Lulus (parsial) | `bukti-pengujian/flutter-test.txt` |
| TC-09 | Filter status daftar | Daftar terfilter dan filter kosong tertangani | Belum ada test widget khusus; dicek lewat code review | Belum diuji otomatis | - |
| TC-10 | Build web | Build berhasil | `√ Built build\web` | Lulus | `bukti-pengujian/flutter-build-web.txt` |
| TC-11 | Uji Android emulator/device | Aplikasi berjalan di Android | Tidak dijalankan (device tidak tersedia) | Belum diuji | - |

## 5. Pembahasan

Hasil pengujian otomatis menunjukkan alur utama yang dicakup test berjalan sesuai harapan (45 test lulus, analyze bersih). Pada TC-05, hasil aktual sesuai harapan karena validator form mencegah submit saat field wajib kosong. Pada TC-06 dan TC-07, fitur foto menangani kondisi berhasil, pembatalan, izin ditolak, dan validasi gagal sesuai rancangan service tiruan.

Perbedaan/kelemahan utama ada pada cakupan pengujian perangkat nyata. TC-11 belum diuji karena tidak ada emulator/perangkat Android terdeteksi pada sesi verifikasi. TC-09 juga belum memiliki test widget otomatis khusus setelah penambahan filter status pada Tugas 14. Tindak lanjutnya adalah menambah test filter dan menjalankan uji manual pada emulator Android.

Kendala lain adalah backend masih simulasi (jsonplaceholder) sehingga pengajuan baru tidak persisten dan foto tidak diunggah ke server. Ini merupakan batasan scope project, bukan kesalahan implementasi fitur yang diklaim.

## 6. Kesimpulan

- **Ketercapaian CPMK:** Project menunjukkan kemampuan menghasilkan solusi mobile Flutter untuk kebutuhan Sistem Informasi Glazent.pro. Fitur utama (daftar terintegrasi, form tervalidasi, bukti foto, tandai selesai) diimplementasikan, diuji dengan 45 test otomatis, dan didokumentasikan dengan laporan/bukti pengujian.
- **Batasan:** Belum ada backend produksi/autentikasi nyata; data pengajuan/status baru hanya di state memori; foto belum diunggah; belum diuji pada Android emulator/perangkat fisik.
- **Refleksi dan kontribusi individu:** Kontribusi saya mencakup implementasi fitur Flutter (integrasi service, form validasi, bukti foto, perbaikan UI/UX), perbaikan bug/struktur kode, pengujian otomatis, dan penyusunan dokumen Tugas 12–16. Dari hasil pengujian, saya mengetahui bahwa alur utama sudah stabil di level test widget/unit, tetapi bukti perangkat nyata dan screenshot manual masih perlu dilengkapi. Pengembangan berikutnya yang perlu diprioritaskan adalah uji Android + bukti screenshot karena keduanya memperkuat pertanggungjawaban hasil project.

## Deklarasi Penggunaan AI

Saya menggunakan AI coding assistant untuk membantu implementasi kode, perbaikan bug, dan penyusunan dokumen/laporan project. Saya meninjau hasilnya terhadap kebutuhan project, menjalankan `flutter analyze`, `flutter test`, dan `flutter build web`, serta mencantumkan hasil/batasan pengujian secara apa adanya.
