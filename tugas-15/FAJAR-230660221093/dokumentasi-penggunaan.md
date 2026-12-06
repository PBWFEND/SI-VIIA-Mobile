# Dokumentasi Penggunaan

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | Glazent.pro |
| Masalah yang diselesaikan | Pelanggan dan teknisi perlu memantau pesanan layanan glass cleaning/nanocoating, membuat pengajuan layanan baru, serta menyertakan bukti pekerjaan sebelum/selesai. |
| Pengguna utama | Pelanggan (melihat status/membuat pengajuan) dan teknisi/internal (melampirkan bukti foto, menandai selesai) — pada prototype ini masih dalam satu aplikasi. |
| Fungsi utama | Melihat daftar pesanan terintegrasi, memfilter status, membuat pengajuan baru dengan validasi, melihat detail/bukti pekerjaan, mengunggah foto sebelum & sesudah, menandai pekerjaan selesai. |
| Versi yang didokumentasikan | `1.0.0+1` (candidate release `1.0.0-rc.1`) |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| Flutter SDK | Flutter 3.47.5 stable (Dart 3.13.4) atau kompatibel dengan `sdk: ^3.13.4` | `flutter --version` |
| Dart | 3.13.4 (bundled dengan Flutter) | `dart --version` |
| Android SDK | Diperlukan hanya untuk build/run Android | `flutter doctor` |
| Emulator atau perangkat | Chrome/Edge/Windows desktop tersedia; emulator Android opsional | `flutter devices` |
| Akses API | Internet untuk endpoint simulasi `https://jsonplaceholder.typicode.com` | Buka URL di browser |
| Akun uji | Tidak ada (API simulasi publik, tanpa login) | - |

## 3. Cara Menjalankan

Perintah dijalankan dari root project (`pab_p1_230660221093`).

```bash
cd <folder-repository>/pab_p1_230660221093
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk menjalankan di Windows desktop (jika toolchain tersedia):

```bash
flutter run -d windows
```

Untuk Android (jika emulator/device tersedia):

```bash
flutter devices
flutter run -d <id_perangkat>
```

Untuk membuat build:

```bash
flutter build web
flutter build apk --release   # butuh Android SDK + device/emulator untuk verifikasi pasang
```

Catatan hasil (sesi verifikasi 2026-12-07):
- `flutter pub get`: berhasil (dependencies resolved).
- `flutter analyze`: No issues found.
- `flutter test`: 45 tests passed.
- `flutter build web`: berhasil (`√ Built build\web`).
- `flutter run`/`flutter build apk`: tidak dijalankan ke emulator Android karena tidak ada device Android terdeteksi.

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|:------|:------|:-----------|
| Akun uji | Tidak diperlukan | Aplikasi tidak memiliki login. |
| Kredensial uji | Tidak ada / jangan gunakan kredensial asli | Tidak ada token/password di source code. |
| Data awal | Otomatis dimuat dari API simulasi | Daftar pesanan diambil dari jsonplaceholder (`/users`, `/posts`, `/todos`). Data pengajuan baru hanya tersimpan di state sesi. |

Jangan menulis token, kata sandi asli, atau data pribadi.

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang terlihat | Tangkapan layar |
|:--------|:---------|:--------------------|:----------------|
| 1 | Buka aplikasi (`flutter run -d chrome`). | Loading muncul, lalu daftar pesanan, ringkasan status, dan filter tampil. | (belum dilampirkan screenshot GUI; bukti test: `bukti-pengujian/flutter-test.txt`) |
| 2 | Tekan filter status (mis. Selesai/Semua). | Daftar menyesuaikan status yang dipilih; jika kosong tampil pesan filter kosong. | (lihat kode `lib/main.dart` / verifikasi manual saat run) |
| 3 | Tekan FAB "Buat Pengajuan" atau ikon perisai, isi form valid, tekan "Kirim Pengajuan". | Jika field tidak valid muncul pesan error per field. Jika valid muncul snackbar sukses dan pengajuan baru tampil di daftar (status Menunggu). | (bukti validasi: test `tugas13_validasi_dan_form_test.dart`) |
| 4 | Ketuk salah satu kartu pesanan. | Halaman "Bukti Pekerjaan" terbuka dengan slot foto sebelum/sesudah dan tombol "Tandai Selesai" nonaktif. | (bukti: test `halaman_bukti_pekerjaan_test.dart`) |
| 5 | Pilih foto sebelum dan sesudah (kamera/galeri), lalu tekan "Tandai Selesai". | Tombol selesai aktif setelah dua foto ada; status berubah menjadi selesai dan slot terkunci. Saat kembali, status di daftar ikut diperbarui. | (bukti: test `halaman_bukti_pekerjaan_test.dart`, `halaman_integrasi_test.dart`) |

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai contoh | Keterangan |
|:------------|:-------|:-------------|:-----------|
| Alamat API simulasi | `lib/services/integrasi_service.dart` | `https://jsonplaceholder.typicode.com` | API publik untuk demo integrasi data. |
| Endpoint pengajuan (simulasi) | `lib/halaman-validasi-pesanan.dart` | `https://api.glazent.pro/pengajuan` | Konstanta contoh HTTPS; tidak ada request nyata ke server produksi. |
| Permission kamera/galeri | `pubspec.yaml` (`image_picker`) + konfigurasi platform | - | Diminta saat fitur foto digunakan (Android/iOS). Di web tergantung browser. |
| Data uji | `lib/main.dart` (pemetaan contoh) | - | Nama/kota/layanan contoh dipetakan untuk tampilan domain Glazent.pro. |

## 7. Batasan

| Batasan | Penjelasan | Target yang sudah diuji | Target yang belum diuji |
|:--------|:-----------|:------------------------|:------------------------|
| API simulasi | Data berasal dari jsonplaceholder, bukan backend Glazent.pro nyata. | Web build, analyze, test otomatis. | Integrasi dengan backend produksi. |
| Persistensi lokal | Pengajuan baru/status selesai hanya di state memori sesi. | Alur state lewat test widget. | Persistensi setelah restart app. |
| Foto bukti | Foto disimpan di memori, tidak diunggah ke server. | Test widget dengan `FotoService` tiruan. | Kamera/galeri nyata di perangkat Android/iOS. |
| Device Android | Tidak ada emulator/device Android pada sesi verifikasi. | Chrome/web, Windows toolchain terdeteksi. | Emulator Android, build APK terpasang di Android. |
| Autentikasi | Tidak ada login/token nyata. | Validasi form & prinsip keamanan didokumentasikan. | Login, refresh token, secure storage nyata. |

## 8. Pemecahan Masalah

| Gejala | Kemungkinan penyebab | Tindakan |
|:-------|:---------------------|:---------|
| Daftar pesanan gagal dimuat | Tidak ada internet / API simulasi tidak dapat diakses | Periksa koneksi, lalu tekan "Coba Lagi". |
| `flutter pub get` gagal | Versi Flutter/Dart tidak sesuai | Jalankan `flutter --version`, pastikan Dart SDK ^3.13.4. |
| Kamera/galeri tidak terbuka | Izin ditolak atau fitur tidak didukung target | Aktifkan izin di pengaturan perangkat; coba target Android/iOS; di web gunakan browser yang mendukung. |
| Form tidak bisa dikirim | Ada field tidak valid | Periksa pesan error di bawah field (nama/email/layanan/tanggal/catatan). |
| `flutter build apk` gagal | Android SDK/toolchain belum lengkap | Jalankan `flutter doctor -v` dan lengkapi Android toolchain. |

## 9. Versi

| Komponen | Versi |
|:---------|:------|
| Aplikasi | 1.0.0+1 (RC 1.0.0-rc.1) |
| Flutter | 3.47.5 (stable) |
| Dart | 3.13.4 |
| Tanggal dokumentasi | 2026-12-07 |

## 10. Daftar Periksa Dokumentasi

- [x] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder sesuai repository.
- [x] Data atau akun uji dijelaskan tanpa mengungkap kredensial asli.
- [ ] Tangkapan layar GUI sesuai versi aplikasi yang diuji (belum dilampirkan; bukti pengujian berupa log test/analyze/build).
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi asli, atau data pribadi.
- [ ] Satu orang selain penulis pernah mencoba mengikuti dokumentasi ini (belum dilakukan pada sesi ini).
