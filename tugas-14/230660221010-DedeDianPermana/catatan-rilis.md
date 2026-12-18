# Catatan Rilis SiRuang Kampus

- **Nama:** Dede Dian Permana
- **NIM:** 230660221010
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak
- **Tugas:** 14 — Integrasi Project dan Candidate Release

## 1. Informasi Rilis

| Keterangan | Informasi |
|---|---|
| Nama aplikasi | SiRuang Kampus |
| Versi aplikasi | 1.0.0 |
| Version Code | 1 |
| Jenis rilis | Candidate Release |
| Tanggal build | 18 Desember 2026 |
| Platform target | Web dan Android |
| Perangkat pengujian Android | Realme 5 Pro (RMX1971) |
| Sistem operasi Android | Android 11 (API 30) |
| Arsitektur perangkat | ARM64 |
| Flutter SDK | 3.47.4 Stable |
| Dart SDK | 3.13.3 |

## 2. Fitur yang Termasuk dalam Rilis

Fitur-fitur yang telah diintegrasikan ke dalam aplikasi SiRuang Kampus adalah:

1. Navigasi utama menggunakan NavigationBar dengan menu Peminjaman dan Data API.
2. Pengelolaan peminjaman ruang melalui fitur tambah, tampil, edit, dan hapus (CRUD).
3. Validasi input nama ruangan, kategori, tanggal, waktu, dan tujuan peminjaman.
4. Pemilihan lampiran PDF, DOC, dan DOCX dengan batas ukuran maksimal 5 MB.
5. Pengambilan dan penggabungan data pengguna serta pengajuan melalui REST API JSONPlaceholder.
6. Tampilan loading, empty state, dan error state pada halaman Data API.
7. Fitur Refresh untuk memuat ulang data API.
8. Identitas aplikasi Android menggunakan nama SiRuang Kampus.

## 3. Perbaikan yang Dilakukan

| No. | Perbaikan | Hasil |
|---|---|---|
| 1 | Integrasi halaman CRUD dengan halaman utama | Menu Peminjaman dapat diakses dalam satu aplikasi. |
| 2 | Integrasi File Picker ke form peminjaman | Nama dan ukuran lampiran dapat ditampilkan dan dipertahankan saat edit. |
| 3 | Penambahan izin INTERNET pada AndroidManifest.xml | Data API berhasil dimuat pada perangkat Android. |
| 4 | Perubahan label aplikasi Android | Nama aplikasi menjadi SiRuang Kampus. |
| 5 | Penyesuaian konfigurasi Kotlin incremental pada Gradle | Build APK release berhasil dilakukan. |

## 4. Hasil Build

| Keterangan | Hasil |
|---|---|
| Perintah build | `flutter build apk --release` |
| Status | Berhasil |
| Format file | APK |
| Nama file | `app-release.apk` |
| Ukuran file | 50.742.289 byte (sekitar 48,4 MiB) |
| Versi aplikasi | 1.0.0 |
| Lokasi hasil | `build/app/outputs/flutter-apk/app-release.apk` |

Build APK berhasil diselesaikan pada 18 Desember 2026. File APK kemudian berhasil dipasang pada perangkat Realme 5 Pro.

## 5. Hasil Pengujian

Berikut merupakan hasil pengujian yang telah dilakukan selama proses integrasi dan persiapan rilis.

| No. | Pengujian | Hasil |
|---|---|---|
| 1 | `flutter analyze` | No issues found! |
| 2 | `flutter test` | 20 test passed |
| 3 | Navigasi Peminjaman dan Data API | Berhasil |
| 4 | Menampilkan daftar peminjaman | Berhasil |
| 5 | Tambah peminjaman | Berhasil |
| 6 | Validasi input | Berhasil |
| 7 | Pemilihan lampiran | Berhasil |
| 8 | Edit peminjaman | Berhasil |
| 9 | Mempertahankan lampiran saat edit | Berhasil |
| 10 | Hapus peminjaman | Berhasil |
| 11 | Menampilkan data API | Berhasil |
| 12 | Refresh data API | Berhasil |
| 13 | Pengujian responsivitas 400 px | Sudah diuji |
| 14 | Pengujian responsivitas 900 px | Sudah diuji |
| 15 | Build APK release | Berhasil |
| 16 | Instalasi APK pada Realme 5 Pro | Berhasil |
| 17 | Pengujian aplikasi pada Android 11 | Berhasil |

Pengujian otomatis menghasilkan 20 test yang berhasil dijalankan tanpa kegagalan.

Pengujian perangkat Android dilakukan menggunakan Realme 5 Pro (RMX1971) dengan sistem operasi Android 11 karena emulator Android tidak tersedia pada komputer pengembangan.

## 6. Metode Menjalankan Aplikasi

### A. Menjalankan Aplikasi pada Web

Perintah berikut dijalankan dari direktori proyek Flutter utama:

```powershell
flutter pub get
flutter run -d chrome
```

### B. Pemeriksaan Kode

Untuk memeriksa kemungkinan kesalahan pada kode Flutter:

```powershell
flutter analyze
```

Hasil pemeriksaan terakhir:

```text
No issues found!
```

### C. Menjalankan Pengujian Otomatis

Untuk menjalankan seluruh pengujian otomatis:

```powershell
flutter test
```

Hasil pengujian terakhir:

```text
00:13 +20: All tests passed!
```

### D. Membuat APK Release

Untuk membuat file APK versi release:

```powershell
flutter build apk --release
```

File APK tersimpan pada lokasi:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### E. Memasang APK pada Perangkat Android

Untuk memasang APK melalui perangkat yang terhubung menggunakan USB Debugging:

```powershell
flutter install -d 2be848ed
```

Perintah tersebut digunakan ketika Realme 5 Pro terdeteksi oleh Flutter.

## 7. Keterbatasan Rilis

Meskipun fitur utama telah berhasil diintegrasikan dan diuji, aplikasi masih memiliki beberapa keterbatasan:

1. Data CRUD peminjaman masih disimpan dalam memori aplikasi sehingga belum bertahan secara permanen setelah aplikasi ditutup atau dijalankan ulang.
2. File Picker menampilkan dan menyimpan informasi nama serta ukuran dokumen, tetapi isi dokumen belum disimpan secara permanen atau diunggah ke server.
3. JSONPlaceholder hanya digunakan sebagai API demonstrasi dan belum merupakan backend peminjaman kampus yang sebenarnya.
4. Aplikasi belum memiliki autentikasi pengguna dan pembagian hak akses antara mahasiswa dan petugas.
5. Pengujian Android dilakukan pada satu perangkat fisik, yaitu Realme 5 Pro dengan Android 11. Kompatibilitas pada perangkat dan versi Android lainnya belum diuji.
6. Bukti tangkapan layar pengujian akan dilengkapi pada folder `bukti-build`.

## 8. Kesimpulan Rilis

SiRuang Kampus versi 1.0.0 berhasil diintegrasikan dan dibangun menjadi APK release. Pemeriksaan kode menggunakan Flutter Analyze menunjukkan tidak ada masalah analisis, sedangkan seluruh 20 pengujian otomatis berhasil dijalankan.

Aplikasi juga berhasil dipasang serta diuji pada perangkat Realme 5 Pro. Fitur utama peminjaman, validasi input, pemilihan lampiran, dan integrasi API telah berjalan dalam pengujian.

Dengan hasil tersebut, aplikasi SiRuang Kampus telah memenuhi tahap integrasi dan persiapan kandidat rilis Tugas 14. Pengembangan berikutnya masih diperlukan, terutama pada penyimpanan permanen, backend aplikasi, penyimpanan dokumen, serta autentikasi pengguna.
