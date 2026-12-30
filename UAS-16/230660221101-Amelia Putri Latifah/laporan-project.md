### 2. `UAS-16/laporan-project.md`

```markdown
# Laporan Project Akhir: PresenGo — Aplikasi Pengelolaan Pengajuan, Jadwal, dan Bukti Kehadiran Kegiatan Organisasi

## 1. Judul
**PresenGo: Aplikasi Pengelolaan Pengajuan, Status Kegiatan, dan Bukti Kehadiran Organisasi Berbasis Flutter**

## 2. Pendahuluan
Project ini ditujukan bagi anggota dan pengurus organisasi yang membutuhkan pencatatan pengajuan kegiatan, pemantauan status persetujuan dan kehadiran, serta pengelolaan bukti kehadiran yang terintegrasi. Aplikasi membantu pengguna melihat daftar pengajuan dan ringkasan status, menyaring data, menandai kehadiran, mengelola lampiran bukti foto, membuka detail berdasarkan `id`, mengubah status, serta mengajukan kegiatan baru dengan validasi input dan tata letak responsif.

## 3. Metodologi
### 3.1 Kebutuhan
Kebutuhan utama project disusun berdasarkan rangkaian pengembangan dan evaluasi dari pertemuan sebelumnya:
- **F-01 (Tinggi):** Menampilkan daftar pengajuan kegiatan, ringkasan jumlah status, dan filter status (`Semua`, `Menunggu`, `Disetujui`, `Ditolak`).
- **F-02 (Tinggi):** Membuka detail pengajuan berdasarkan `id`, mengubah status pengajuan (`Menunggu`, `Disetujui`, `Ditolak`), menandai kehadiran (`Segera` / `Selesai`), serta menghapus/memuat ulang data dengan sinkronisasi daftar.
- **F-03 (Tinggi):** Menambah pengajuan baru dan mengelola bukti kehadiran (`Kamera` dan `Galeri / File`) dengan validasi input, penanganan pembatalan/error yang aman, pengelolaan sesi, dan pencegahan pengiriman ganda.
- **F-04 (Sedang):** Menyajikan tata letak responsif melalui `LayoutBuilder` (`>= 720 px`), pemisahan keadaan antarmuka (`memuat`, `berhasil`, `kosong`, `gagal`), serta target sentuh minimal 48 dp tanpa overflow pada area yang diuji.
- **F-05 (Sedang):** Menyediakan petunjuk menjalankan, pemetaan kebutuhan, hasil pengujian berbasis bukti, serta pencatatan batasan yang jujur.

### 3.2 Rancangan dan Keputusan Teknis
- Untuk memenuhi **F-01** dan **F-02**, saya memilih menyatukan model data (`PengajuanPresensi`, `StatusPengajuan`, `StatusKehadiran`, `KeadaanData`, `LampiranBukti`) dan satu sumber data (`PresenGoRepository`) karena mencegah inkonsistensi atribut serta menjaga daftar, panel detail, dan halaman detail tetap sinkron saat status atau kehadiran berubah. Konsekuensinya, perubahan model perlu dijaga konsistensinya di seluruh widget terkait, dan data saat ini disimpan dalam memori lokal.
- Untuk memenuhi **F-03** dan **F-04**, saya memilih menerapkan validasi input (`ValidasiPresensi`), manajemen sesi (`PenyimpananTokenAman`), `LayoutBuilder`, dan pengguliran (`SingleChildScrollView`) serta pembatasan teks (`Flexible` / `ellipsis`) karena memberikan umpan balik yang jelas, mencegah pengiriman ganda, dan mengatasi overflow saat pengujian layar `800 x 600`. Konsekuensinya, pengujian pada emulator/perangkat Android belum dijalankan karena Android SDK dan emulator belum terpasang pada mesin pengujian.

### 3.3 Implementasi
- **Model (`final-app/lib/models/pengajuan_presensi.dart`):** Mendefinisikan `PengajuanPresensi` (dengan `salinDengan`), `StatusPengajuan`, `StatusKehadiran`, `KeadaanData`, dan `LampiranBukti`.
- **Repository, Sesi & Validasi (`final-app/lib/services/presengo_repository.dart`):** Menyediakan operasi muat, tambah, ubah status, toggle kehadiran, simpan bukti kehadiran, hapus item, sesi (`mulaiSesi`, `akhiriSesi`, `punyaSesiAktif`), serta validasi teks, email, tanggal, lampiran, dan pesan error aman.
- **Antarmuka (`final-app/lib/main.dart`):** Mengintegrasikan `HalamanIntegrasiPresenGo`, `HalamanBuktiKehadiran`, `HalamanDetailPengajuan`, dan `HalamanFormPengajuan` dengan data awal atas nama `Amelia Putri Latifah` (`230660221101@student.unsap.ac.id`).
- **Widget Test (`final-app/test/widget_test.dart`):** Menguji tampilan halaman utama dan item awal, pembukaan form serta validasi saat input kosong setelah scroll ke tombol simpan, dan perubahan status kehadiran langsung dari daftar.

## 4. Hasil
### Pemetaan Kebutuhan ke Implementasi
| ID Kebutuhan | Kebutuhan | Fitur atau Halaman | Status | Bukti |
| :--- | :--- | :--- | :--- | :--- |
| F-01 | Menampilkan daftar pengajuan, ringkasan status, dan filter | `HalamanIntegrasiPresenGo` (`_bangunDaftar`, `_bangunIsiKeadaan`) | Selesai | `TC-01`, `bukti-pengujian/ringkasan-verifikasi.txt` |
| F-02 | Detail berdasarkan `id`, ubah status, kehadiran, dan hapus/muat ulang | `HalamanIntegrasiPresenGo`, `HalamanDetailPengajuan`, `PresenGoRepository` | Selesai | `TC-03`, `bukti-pengujian/ringkasan-verifikasi.txt` |
| F-03 | Form pengajuan dengan validasi, sesi, anti-duplikasi & bukti kehadiran | `HalamanFormPengajuan`, `HalamanBuktiKehadiran`, `ValidasiPresensi` | Sebagian | `TC-02`; alur pemakaian kamera/galeri nyata belum diuji otomatis pada perangkat fisik |
| F-04 | Tata letak responsif (`LayoutBuilder`), keadaan UI, dan target sentuh >= 48 dp | `LayoutBuilder` & `KeadaanData` di `lib/main.dart` | Selesai | `TC-01`–`TC-03` lulus tanpa overflow; build web berhasil |
| F-05 | Dokumentasi README, laporan project, dan bukti pengujian | `README.md`, `laporan-project.md`, `bukti-pengujian/` | Selesai | Kelengkapan berkas pada folder `UAS-16/` |

### Implementasi Fitur
Aplikasi **PresenGo** menggabungkan alur daftar jadwal/pengajuan, filter status, penandaan kehadiran (`Segera` / `Selesai`), halaman pengelolaan bukti kehadiran (`Kamera` dan `Galeri / File`), panel/halaman detail, serta form pengajuan dengan validasi dan tombol aksi berukuran minimal 48 dp. Tata letak menyesuaikan lebar layar (`>= 720 px` untuk dua kolom) dan menggunakan area scroll pada panel detail dan form agar tidak terjadi overflow pada ukuran pengujian `800 x 600`.

### Hasil Pengujian
| ID Test | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
| :--- | :--- | :--- | :--- | :--- | :--- |
| TC-01 | Merender `AplikasiPresenGo` dan memeriksa judul, daftar, item awal, dan tombol `Ajukan` | Judul `PresenGo`, `Daftar Pengajuan Kegiatan`, `Rapat BPH Mingguan`, dan `Ajukan` tampil tanpa overflow | Tampil sesuai harapan tanpa overflow; lulus pada `flutter test` | Lulus | `bukti-pengujian/ringkasan-verifikasi.txt` |
| TC-02 | Membuka form pengajuan, menggulir ke `Simpan Pengajuan`, lalu menekan saat judul kosong | Halaman `Form Pengajuan Kegiatan` terbuka dan muncul pesan `Judul kegiatan wajib diisi.` | Terbuka, tombol terscroll ke area layar, dan pesan `Judul kegiatan wajib diisi.` tampil; lulus pada `flutter test` | Lulus | `bukti-pengujian/ringkasan-verifikasi.txt` |
| TC-03 | Menekan tombol kehadiran pada `Rapat BPH Mingguan` dari daftar | Label kehadiran berubah dari `Segera • PG-101` menjadi `Selesai • PG-101` | Berubah menjadi `Selesai • PG-101`; lulus pada `flutter test` (`+3: All tests passed!`) | Lulus | `bukti-pengujian/ringkasan-verifikasi.txt` |
| TC-04 | Menjalankan aplikasi pada emulator/perangkat Android dan build APK release | Aplikasi berjalan dan menghasilkan APK release pada target Android | Belum dijalankan karena Android SDK dan emulator belum tersedia pada mesin uji | Belum diuji | `bukti-pengujian/ringkasan-verifikasi.txt` |

## 5. Pembahasan
Pada `TC-01`, `TC-02`, dan `TC-03`, hasil aktual sesuai dengan harapan (`00:04 +3: All tests passed!`) setelah overflow horizontal pada `_infoKecil`, overflow vertikal pada panel detail kanan (`SingleChildScrollView`), dan pengguliran tombol `Simpan Pengajuan` pada layar test `800 x 600` diperbaiki. Pada `flutter analyze`, tidak ada error maupun warning pada kode aplikasi maupun test, hanya menyisakan catatan *info* depresiasi bawaan SDK yang tidak menghalangi kompilasi maupun pengujian.

Pada `TC-04` (pengujian emulator/perangkat Android dan build APK release), pengujian belum dilakukan karena Android SDK dan emulator AVD belum terpasang pada lingkungan pengujian (`flutter doctor` dan `flutter emulators`). Tindak lanjutnya adalah mencatat batasan ini secara terbuka dan menyiapkan lingkungan Android serta integrasi backend persisten pada pengembangan lanjutan.

## 6. Kesimpulan
- **Ketercapaian CPMK-5:** Solusi mobile **PresenGo** telah difinalisasi dan dikumpulkan pada folder `UAS-16/` dengan fitur terintegrasi, kode terstruktur, widget test yang lulus (`+3: All tests passed!`), dokumentasi `README.md`, laporan akhir, serta catatan dan bukti pengujian.
- **Batasan:** Pengujian pada emulator/perangkat Android dan build APK release belum dijalankan karena Android SDK dan emulator belum tersedia pada mesin pengujian, serta penyimpanan data masih menggunakan memori lokal tanpa backend REST API persisten.
- **Refleksi dan kontribusi individu:** Kontribusi saya mencakup penggabungan fitur dan model bersama, penerapan validasi input, pengelolaan bukti kehadiran, penyesuaian tata letak responsif dan scroll untuk mencegah overflow, pembaruan data awal, perbaikan `test/widget_test.dart`, serta penyusunan dokumentasi dan bukti pada `UAS-16/`. Dari hasil pengujian, saya mengetahui bahwa pengujian widget pada ukuran viewport terbatas membantu menemukan overflow dan posisi tombol di luar layar lebih awal. Pengembangan berikutnya yang perlu diprioritaskan adalah menyiapkan Android SDK/emulator untuk verifikasi perangkat Android dan menghubungkan repository ke layanan backend persisten karena kedua aspek tersebut belum diuji pada rilis ini.