# Dokumentasi Penggunaan — Aplikasi Pengelolaan Surat Masuk UKM

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|---|---|
| Nama aplikasi | Aplikasi Pengelolaan Surat Masuk UKM |
| Masalah yang diselesaikan | Pencatatan surat masuk yang tersebar di WhatsApp membuat surat sulit dikelola dan dicari kembali. |
| Pengguna utama | Pengurus dan Sekretaris UKM |
| Fungsi utama | Mengelola surat masuk, mengubah status pemeriksaan, menghapus surat, mengambil dan mengirim data melalui API, serta menampilkan data terintegrasi. |
| Versi yang didokumentasikan | 1.0.0-rc.1 |

## 2. Prasyarat

| Kebutuhan | Versi atau ketentuan | Cara memeriksa |
|---|---|---|
| Flutter SDK | 3.47.4 | `flutter --version` |
| Dart | 3.13.3 | `dart --version` |
| Android SDK | Platform Android 36 | `flutter doctor` |
| Emulator atau perangkat | Chrome atau perangkat Android | `flutter devices` |
| Akses API | Koneksi internet untuk mengakses JSONPlaceholder | Membuka halaman API atau menjalankan aplikasi |
| Akun uji | Tidak diperlukan | Aplikasi tidak menggunakan fitur login |

## 3. Cara Menjalankan

### A. Mengambil project dari repository

Jalankan perintah berikut:

```powershell
git clone https://github.com/lalajalaliah/SI-VIIA-Mobile.git
cd SI-VIIA-Mobile
git checkout 230660221019
cd aplikasi_surat_ukm
```

### B. Menyiapkan project

Jalankan perintah berikut dari folder aplikasi:

```powershell
flutter pub get
flutter analyze
flutter test ..\tugas-13\test
```

Keterangan hasil pengujian sebelumnya:
- `flutter pub get`: berhasil mengambil dependensi.
- `flutter analyze`: tidak ditemukan masalah pada kode.
- Pengujian widget: berhasil, seluruh test yang dijalankan lulus.

### C. Menjalankan aplikasi

Untuk menjalankan melalui Chrome:

```powershell
flutter run -d chrome
```

Untuk menjalankan pada perangkat Android:

```powershell
flutter devices
flutter run -d <id_perangkat>
```

Ganti `<id_perangkat>` dengan ID perangkat yang muncul dari perintah `flutter devices`.

### D. Membuat APK Android

Untuk membuat APK versi release:

```powershell
flutter build apk --release
```

Hasil build berada di:

`build\app\outputs\flutter-apk\app-release.apk`

Ukuran APK release yang dihasilkan pada pengujian sebelumnya adalah sekitar 49,3 MB.

### E. Menginstal APK

Untuk menginstal APK release pada perangkat yang terhubung:

```powershell
flutter install -d <id_perangkat> --release
```

Catatan: hasil perintah pada komputer atau perangkat lain dapat berbeda bergantung pada konfigurasi dan versi SDK.

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|---|---|---|
| Akun uji | Tidak diperlukan | Aplikasi tidak menggunakan autentikasi pengguna. |
| Kredensial uji | Tidak ada | Tidak menggunakan token atau kata sandi. |
| Data awal | Data contoh aplikasi dan data dari API | Data surat yang dikelola melalui repository disimpan sementara di memori aplikasi. |

Data yang ditambahkan ke repository lokal akan kembali ke kondisi awal ketika aplikasi dimulai ulang karena belum menggunakan database permanen.

API JSONPlaceholder digunakan sebagai layanan simulasi. Data yang dikirim melalui POST merupakan simulasi dan tidak disimpan secara permanen oleh server.

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang terlihat | Tangkapan layar |
|---|---|---|---|
| 1 | Jalankan aplikasi. | Halaman utama aplikasi tampil. | Akan dilengkapi |
| 2 | Buka halaman surat masuk dan lihat daftar surat. | Daftar surat masuk ditampilkan. | Akan dilengkapi |
| 3 | Tambahkan surat dengan mengisi judul dan pengirim. | Surat baru muncul pada daftar. | Akan dilengkapi |
| 4 | Ubah status surat menjadi sudah diperiksa. | Status surat dan ringkasan jumlah surat diperbarui. | Akan dilengkapi |
| 5 | Buka halaman API untuk mengambil atau mengirim data surat. | Data API ditampilkan dan data yang dikirim dapat muncul pada aplikasi. | Akan dilengkapi |
| 6 | Buka halaman integrasi. | Data pengguna dan data surat ditampilkan dalam satu hasil integrasi. | Akan dilengkapi |

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai contoh | Keterangan |
|---|---|---|---|
| Alamat API | `lib/services/integrasi_service.dart` | `https://jsonplaceholder.typicode.com` | Digunakan untuk mengambil data pengguna dan surat. |
| Alamat API | `lib/services/surat_api_service.dart` | `https://jsonplaceholder.typicode.com` | Digunakan untuk GET dan POST data surat. |
| Endpoint pengguna | Integrasi API | `/users` | Mengambil data pengguna. |
| Endpoint surat | Integrasi API dan layanan surat | `/posts` | Mengambil dan mengirim data simulasi. |
| Permission kamera | Fitur pengambilan foto | Menggunakan `image_picker` | Foto diambil melalui kamera perangkat. |
| Variabel lain | `pubspec.yaml` | `http: ^1.6.0`, `image_picker: ^1.2.4` | Dependensi untuk API dan pengambilan foto. |

Aplikasi tidak memerlukan pengisian token atau kredensial API.

## 7. Batasan

| Batasan | Penjelasan | Target yang sudah diuji | Target yang belum diuji |
|---|---|---|---|
| Penyimpanan data | Data repository masih disimpan sementara di memori dan tidak bertahan setelah aplikasi dimulai ulang. | Chrome dan Samsung Galaxy A03s | Database permanen belum diterapkan. |
| API | JSONPlaceholder merupakan API simulasi, bukan penyimpanan surat permanen. | Chrome dan Samsung Galaxy A03s | API produksi belum diuji. |
| Tampilan | Pengujian responsivitas dilakukan pada lebar 400 px dan 900 px. | Chrome | Ukuran perangkat lain belum diuji secara khusus. |
| Aksesibilitas | Pengujian khusus ukuran target sentuh dan rasio kontras belum dilakukan. | Belum diuji secara khusus | Pengujian aksesibilitas khusus. |
| Perangkat | Pengujian Android dilakukan pada perangkat fisik Samsung Galaxy A03s. | Samsung Galaxy A03s Android 13 | Perangkat Android lainnya dan emulator belum diuji secara khusus. |

## 8. Pemecahan Masalah

| Gejala | Kemungkinan penyebab | Tindakan |
|---|---|---|
| Dependensi gagal diunduh | Koneksi internet bermasalah | Periksa koneksi internet, kemudian jalankan `flutter pub get` kembali. |
| Data API tidak muncul | Koneksi internet atau server API bermasalah | Periksa koneksi internet dan coba muat ulang halaman. |
| Aplikasi tidak dapat dijalankan di Chrome | Chrome tidak terdeteksi oleh Flutter | Pastikan Chrome terpasang dan periksa dengan `flutter devices`. |
| Perangkat Android tidak terdeteksi | USB debugging belum aktif atau perangkat belum diizinkan | Periksa kabel USB, aktifkan USB debugging, dan izinkan koneksi komputer. |
| Build Android gagal | Konfigurasi atau komponen Android SDK belum lengkap | Periksa hasil `flutter doctor` dan pesan kesalahan build. |

## 9. Versi

| Komponen | Versi |
|---|---|
| Versi kandidat rilis yang didokumentasikan | 1.0.0-rc.1 |
| Versi pada `pubspec.yaml` | 1.0.0+1 |
| Flutter | 3.47.4 |
| Dart | 3.13.3 |
| Tanggal dokumentasi | 25 Desember 2026 |

## 10. Daftar Periksa Dokumentasi

- [ ] Perintah dapat dijalankan dari awal tanpa langkah tersembunyi.
- [x] Nama berkas dan folder sesuai repository.
- [x] Data atau akun uji dijelaskan tanpa mengungkap kredensial asli.
- [ ] Tangkapan layar sesuai versi aplikasi yang diuji.
- [x] Batasan pengujian ditulis apa adanya.
- [x] Tidak ada token, kata sandi asli, atau data pribadi.
- [ ] Satu orang selain penulis pernah mencoba mengikuti dokumentasi ini.
