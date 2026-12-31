# Dokumentasi Penggunaan — KampusFood

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | KampusFood |
| Masalah yang diselesaikan | Mahasiswa/dosen kesulitan memesan makanan dari banyak pedagang kantin kampus tanpa antre dan tanpa tahu status pesanan. |
| Pengguna utama | Mahasiswa dan dosen |
| Fungsi utama | Menampilkan daftar pesanan/mitra, mengirim pesanan baru (POST API), memantau status, dan tata letak responsif untuk web/HP. |
| Versi yang didokumentasikan | 1.0.0-rc.1 |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|:----------|:---------------------|:---------------|
| Flutter SDK | 3.47.9 stable | `flutter --version` |
| Dart | 3.13.7 | `dart --version` |
| Android SDK | API 37, build-tools 36.0.0, NDK 28.2.13676358 | `flutter doctor -v` |
| Emulator/perangkat | Chrome atau Emulator Medium_Phone_API_37.0 | `flutter devices` |
| Akses API | Internet menuju `https://jsonplaceholder.typicode.com` | Buka endpoint di browser |
| Akun uji | Tidak diperlukan (API simulasi publik) | — |

## 3. Cara Menjalankan

```bash
cd "C:\Users\USER\Documents\pab_p1_230660221015"
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Membuat build release:

```bash
flutter build apk --release
```

Hasil aktual:
- `flutter pub get` → `Got dependencies!`
- `flutter analyze` → 0 error, 16 info (gaya penulisan/API deprecated)
- `flutter test` → `All tests passed!` (4 test)
- `flutter build apk --release` → berhasil, APK `build/app/outputs/flutter-apk/app-release.apk` (47,7 MB)

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|:------|:------|:-----------|
| Akun uji | Tidak ada | API simulasi tidak butuh login |
| Kredensial uji | Tidak ada | Jangan mencantumkan token/password asli |
| Data awal | Data dari `GET https://jsonplaceholder.typicode.com/posts` | Dapat di-reset dengan memuat ulang aplikasi |

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang terlihat | Tangkapan layar |
|:--------|:---------|:--------------------|:----------------|
| 1 | Buka aplikasi | Daftar pesanan tampil dari API | `bukti-pengujian/tc01-daftar.png` |
| 2 | Kosongkan form lalu klik Kirim Pesanan | Pesan "Mitra wajib diisi" & "Item wajib diisi" muncul | `bukti-pengujian/tc02-validasi.png` |
| 3 | Isi Nama Mitra & Item Pesanan, klik Kirim Pesanan | SnackBar "Pesanan berhasil ditambahkan!" muncul | `bukti-pengujian/tc03-sukses.png` |
| 4 | Perkecil jendela Chrome (lebar < 720px) | Layout berubah menjadi 1 kolom | `bukti-pengujian/tc04-responsif.png` |
| 5 | Simulasi URL salah lalu jalankan ulang | Pesan error + tombol "Coba Lagi" tampil | `bukti-pengujian/tc05-error.png` |

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai | Keterangan |
|:------------|:-------|:------|:-----------|
| Alamat API | `service-api.dart` (`KampusFoodService._baseUrl`) | `https://jsonplaceholder.typicode.com` | Endpoint simulasi |
| Permission | `image_picker` (Tugas 11) | Kamera/Galeri saat tombol ditekan | Tidak diminta di awal aplikasi |

## 7. Batasan

| Batasan | Penjelasan | Target yang sudah diuji | Target belum diuji |
|:--------|:-----------|:------------------------|:-------------------|
| API simulasi | Data dummy JSONPlaceholder | Chrome (Web) | Backend nyata KampusFood |
| Persistensi | Data lokal bersifat in-memory | Chrome | Penyimpanan permanen |
| Autentikasi/token | Belum diimplementasikan | — | Belum |

## 8. Pemecahan Masalah

| Gejala | Kemungkinan penyebab | Tindakan |
|:-------|:---------------------|:---------|
| Data tidak tampil | Koneksi internet bermasalah | Periksa jaringan lalu tekan tombol "Coba Lagi" |
| `RenderFlex overflowed` | Layout sempit | Pastikan `Expanded`/`LayoutBuilder` dipakai |
| `No pubspec.yaml` | Menjalankan `flutter run` di folder yang salah | `cd` ke folder project yang berisi `pubspec.yaml` |

## 9. Versi

| Komponen | Versi |
|:---------|:------|
| Aplikasi | 1.0.0-rc.1 |
| Flutter | 3.47.9 stable |
| Dart | 3.13.7 |
| Tanggal dokumentasi | 16 Desember 2026 |

## 10. Daftar Periksa Dokumentasi

- [x] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder sesuai repository.
- [x] Data atau akun uji dijelaskan tanpa mengungkap kredensial asli.
- [x] Tangkapan layar sesuai versi aplikasi yang diuji.
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi asli, atau data pribadi.