# Dokumentasi Penggunaan SiRuang Kampus

## 1. Ringkasan Aplikasi

| Bagian | Isi |
|---|---|
| Nama aplikasi | SiRuang Kampus |
| Masalah yang diselesaikan | Membantu proses pengelolaan data peminjaman ruang kelas dalam bentuk aplikasi Flutter. |
| Pengguna utama | Mahasiswa dan petugas kampus sebagai sasaran pengguna sistem. |
| Fungsi utama | Pengelolaan data peminjaman lokal, validasi formulir, integrasi REST API demonstrasi, navigasi, dan pemilihan dokumen. |
| Versi yang didokumentasikan | 1.0.0+1 |

SiRuang Kampus merupakan aplikasi Sistem Informasi Peminjaman Ruang Kelas yang dikembangkan dalam mata kuliah Pemrograman Aplikasi Bergerak. Aplikasi ini menyediakan menu Peminjaman untuk mengelola data peminjaman serta menu Data API untuk menampilkan data dari layanan JSONPlaceholder.

## 2. Prasyarat

| Kebutuhan | Versi atau Ketentuan | Cara Memeriksa |
|---|---|---|
| Sistem operasi pengembangan | Windows 10/11 | Periksa melalui pengaturan sistem Windows. |
| Flutter SDK | 3.47.4 | Jalankan `flutter --version`. |
| Dart SDK | 3.13.3 | Jalankan `dart --version`. |
| Android SDK | Terpasang pada komputer pengembangan | Jalankan `flutter doctor`. |
| Google Chrome | 159.0.8154.113 pada pengujian tanggal 24 Desember 2026 | Jalankan `flutter devices` atau periksa versi Chrome. |
| Emulator atau perangkat | Tidak wajib untuk pengujian web; perangkat Android diperlukan untuk pengujian Android | Jalankan `flutter devices`. |
| Git | Diperlukan untuk mengambil repository | Jalankan `git --version`. |
| Akses API | Koneksi internet diperlukan untuk mengakses JSONPlaceholder | Buka `https://jsonplaceholder.typicode.com`. |
| Akun uji | Tidak memerlukan akun atau login | Aplikasi tidak memiliki fitur autentikasi. |

Package utama yang digunakan:

- `http: ^1.6.0`
- `file_picker: ^13.4.1`
- `cupertino_icons: ^1.0.8`

## 3. Cara Menjalankan

### A. Repository dan ketersediaan source code

Repository pengumpulan kelas:

`https://github.com/230660221010/SI-VIIA-Mobile.git`

Branch pengumpulan:

`230660221010`

Pada saat dokumentasi ini dibuat, repository pengumpulan berisi folder tugas dan berkas penyerahan. Source project Flutter lengkap masih berada di komputer pengembang pada lokasi:

`D:\Praktikum-Flutter\pab_p1_230660221010`

Oleh karena itu, proses clone repository pengumpulan saja belum cukup untuk menjalankan aplikasi. Source project lengkap beserta `pubspec.yaml` perlu tersedia terlebih dahulu pada lingkungan yang akan digunakan.

Contoh perintah mengambil repository:

```powershell
git clone https://github.com/230660221010/SI-VIIA-Mobile.git
cd SI-VIIA-Mobile
git checkout 230660221010
```

**Catatan:** Perintah di atas merupakan cara mengambil repository, bukan bukti bahwa aplikasi sudah dapat dijalankan hanya dari hasil clone tersebut.

### B. Menjalankan project yang tersedia

Pada komputer pengembang, project utama berada di:

`D:\Praktikum-Flutter\pab_p1_230660221010`

Jalankan perintah dari folder project tersebut:

```powershell
cd D:\Praktikum-Flutter\pab_p1_230660221010
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

### C. Hasil pemeriksaan pada 24 Desember 2026

| Perintah | Hasil Aktual |
|---|---|
| `flutter pub get` | Berhasil dengan pesan `Got dependencies!`. Terdapat informasi 18 package memiliki versi lebih baru yang tidak sesuai batasan dependensi saat ini. |
| `flutter analyze` | Berhasil dengan pesan `No issues found!`. |
| `flutter test` | Berhasil. Sebanyak 20 test lulus dengan pesan `All tests passed!`. |
| `flutter run -d chrome` | Aplikasi berhasil ditampilkan di Google Chrome. |

Build APK release pernah berhasil dibuat dan diuji pada tahap Tugas 14. Pengujian Android tersebut merupakan hasil tahap sebelumnya, bukan pengujian ulang pada rangkaian Tugas 15.

Untuk menjalankan pada perangkat Android yang terdeteksi, gunakan:

```powershell
flutter devices
flutter run -d <id_perangkat>
```

Untuk membuat APK release:

```powershell
flutter build apk --release
```

Perintah Android dan build di atas merupakan petunjuk penggunaan dan belum dijalankan ulang pada rangkaian pengujian Tugas 15.

## 4. Akun dan Data Uji

| Jenis | Nilai | Keterangan |
|---|---|---|
| Akun uji | Tidak diperlukan | Aplikasi belum memiliki autentikasi pengguna. |
| Kredensial uji | Tidak ada | Tidak menggunakan username atau password. |
| Data peminjaman | Dimasukkan melalui formulir aplikasi | Digunakan untuk menguji proses penambahan data. |
| Data validasi | Nama ruangan kurang dari 2 karakter dan tujuan kurang dari 5 karakter | Digunakan untuk menguji pesan validasi. |
| Data API | Data dari JSONPlaceholder | Diambil melalui endpoint `/users` dan `/posts`. |
| Dokumen uji | Dokumen yang tersedia pada perangkat pengujian | Dipilih melalui File Picker untuk menampilkan nama dan ukuran file. |

Data CRUD dikelola secara lokal di dalam memori aplikasi. Data tersebut belum disimpan ke database permanen.

## 5. Alur Penggunaan

| Langkah | Tindakan | Hasil yang Terlihat | Tangkapan Layar |
|---|---|---|---|
| 1 | Buka aplikasi SiRuang Kampus dan pilih menu Peminjaman. | Halaman daftar peminjaman ditampilkan. | `01-halaman-peminjaman.png` |
| 2 | Tekan tombol tambah untuk membuka formulir. | Formulir peminjaman ditampilkan. | `02-form-peminjaman.png` |
| 3 | Masukkan data yang tidak memenuhi ketentuan validasi, kemudian tekan Simpan. | Pesan validasi ditampilkan pada formulir. | `03-validasi-input.png` |
| 4 | Masukkan data yang memenuhi validasi dan tekan Simpan. | Data peminjaman berhasil muncul pada daftar. | `04-data-peminjaman.png` |
| 5 | Pilih menu Data API dan tunggu data selesai dimuat. | Daftar data dari REST API ditampilkan. | `05-integrasi-api.png` |
| 6 | Tekan ikon lampiran dan pilih dokumen dari perangkat. | Nama dan ukuran dokumen yang dipilih ditampilkan. | `06-file-picker.png` |

Seluruh tangkapan layar disimpan dalam folder `bukti-pengujian/`.

## 6. Konfigurasi

| Konfigurasi | Lokasi | Nilai | Keterangan |
|---|---|---|---|
| Alamat API utama | `lib/services/integrasi_service.dart` | `https://jsonplaceholder.typicode.com` | Digunakan untuk mengambil data `/users` dan `/posts`. |
| Endpoint API lain | `lib/service_api.dart` | `https://jsonplaceholder.typicode.com/posts` | Digunakan pada layanan API lainnya. |
| Timeout permintaan | File layanan API | 15 detik | Membatasi waktu tunggu permintaan HTTP. |
| Permission internet Android | `android/app/src/main/AndroidManifest.xml` | `android.permission.INTERNET` | Memungkinkan aplikasi Android mengakses internet. |
| Package HTTP | `pubspec.yaml` | `http: ^1.6.0` | Digunakan untuk komunikasi REST API. |
| Package File Picker | `pubspec.yaml` | `file_picker: ^13.4.1` | Digunakan untuk memilih dokumen. |
| Variabel rahasia | Tidak tersedia | Tidak ada token atau API key khusus | JSONPlaceholder dapat digunakan tanpa kredensial. |

Tidak ada token, password, atau API key rahasia yang perlu dimasukkan ke dalam dokumentasi ini.

## 7. Batasan

| Batasan | Penjelasan | Target yang Sudah Diuji | Target yang Belum Diuji |
|---|---|---|---|
| Penyimpanan data | CRUD masih menggunakan data dalam memori, belum menggunakan database permanen. | Chrome pada Windows | Penyimpanan database permanen belum tersedia. |
| Integrasi backend | JSONPlaceholder merupakan API demonstrasi, bukan backend produksi SiRuang Kampus. | Chrome dengan koneksi internet | Backend khusus kampus belum tersedia. |
| Autentikasi | Belum tersedia login dan pengaturan hak akses mahasiswa maupun petugas. | Tidak ada pengujian autentikasi karena fitur belum tersedia. | Sistem autentikasi belum tersedia. |
| File Picker | File hanya dipilih dan informasinya ditampilkan, belum diunggah secara permanen ke server. | Chrome pada Windows | Pengunggahan file ke server belum tersedia. |
| Pemeriksaan jadwal | Pemeriksaan benturan jadwal dan ketersediaan ruang belum terintegrasi secara khusus. | Belum diuji sebagai fitur tersendiri. | Fitur pemeriksaan jadwal belum tersedia. |
| Platform | Pengujian penggunaan pada Tugas 15 dilakukan melalui Chrome. | Google Chrome 159.0.8154.113 pada Windows | Windows Desktop dan Edge belum diuji pada rangkaian ini. |
| Android | Perangkat Android tidak terdeteksi saat pemeriksaan Tugas 15. | Pernah diuji pada Realme 5 Pro pada tahap Tugas 14. | Pengujian ulang Android pada Tugas 15 belum dilakukan. |
| Source code repository | Source project lengkap masih berada di folder pengembangan lokal. | Project lokal berhasil diuji. | Clone repository pengumpulan belum dapat menjalankan aplikasi secara mandiri. |

## 8. Pemecahan Masalah

| Gejala | Kemungkinan Penyebab | Tindakan |
|---|---|---|
| Data API tidak dapat dimuat. | Koneksi internet tidak tersedia atau layanan API tidak dapat dijangkau. | Periksa koneksi internet, pastikan alamat API benar, kemudian tekan tombol Coba Lagi atau Refresh. |
| Dependensi gagal diselesaikan. | Koneksi internet bermasalah atau package tidak dapat diunduh. | Pastikan koneksi internet aktif, kemudian jalankan kembali `flutter pub get`. |
| Perangkat Android tidak terdeteksi. | USB Debugging belum aktif, kabel tidak mendukung transfer data, atau izin koneksi perangkat belum diberikan. | Periksa pengaturan perangkat, sambungkan kembali kabel, lalu jalankan `flutter devices` dan `flutter doctor`. |
| File tidak dapat dipilih. | Platform atau browser tidak memberikan akses ke pemilih file, atau file tidak tersedia. | Periksa dukungan platform, pilih file yang tersedia, dan coba kembali. |
| Aplikasi tidak dapat dijalankan setelah clone. | Source project lengkap atau `pubspec.yaml` belum tersedia di repository yang di-clone. | Pastikan source project Flutter lengkap telah disertakan sebelum menjalankan `flutter pub get`. |

## 9. Versi

| Komponen | Versi |
|---|---|
| Aplikasi SiRuang Kampus | 1.0.0+1 |
| Flutter SDK | 3.47.4 |
| Dart SDK | 3.13.3 |
| Google Chrome | 159.0.8154.113 |
| HTTP | ^1.6.0 |
| File Picker | ^13.4.1 |
| Tanggal dokumentasi | 24 Desember 2026 |

## 10. Daftar Periksa Dokumentasi

- [ ] Perintah dapat dijalankan dari awal pada lingkungan bersih tanpa langkah tersembunyi.
- [x] Nama berkas dan folder dokumentasi mengikuti struktur Tugas 15.
- [x] Data dan kebutuhan akun uji dijelaskan tanpa mencantumkan kredensial rahasia.
- [x] Tangkapan layar pengujian disiapkan sesuai fitur yang diuji.
- [x] Batasan pengujian dan platform yang belum diuji dicantumkan.
- [x] Tidak ada token, kata sandi asli, atau API key rahasia dalam dokumentasi.
- [ ] Satu orang selain penulis telah mencoba mengikuti dokumentasi ini.

Catatan: Dua butir yang belum dicentang masih memerlukan tindak lanjut. Repository perlu menyediakan source project Flutter lengkap agar dapat dijalankan dari hasil clone, dan dokumentasi perlu dicoba oleh orang lain selain penulis.
