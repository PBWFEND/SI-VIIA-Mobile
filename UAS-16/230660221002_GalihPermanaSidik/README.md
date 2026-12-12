# SiLapor Kampus: Aplikasi Pelaporan Kerusakan Fasilitas Kampus

| Bagian | Isi |
|:-------|:----|
| Nama | Galih Permana Sidik |
| NIM | 230660221002 |
| Kelas | SI-VIIA |
| Mata kuliah | Pemrograman Aplikasi Bergerak |
| Tugas | 16, Project Akhir Individu (UAS) |
| Versi | 1.0.0 (`pubspec.yaml`: `1.0.0+1`) |

## Ringkasan

SiLapor Kampus membantu mahasiswa melaporkan kerusakan fasilitas kampus (proyektor, AC, keran, kursi) dan memantau statusnya, serta membantu petugas sarana dan prasarana melihat laporan masuk dan mengubah statusnya. Persona yang dipakai: Dina (mahasiswa pelapor) dan Pak Asep (petugas).


## Isi folder

```text
UAS-16/
├── README.md
├── laporan-project.md
├── final-app/            kode sumber Flutter (lib/, test/, pubspec.yaml)
└── bukti-pengujian/      catatan test case, tangkapan layar, dan keluaran terminal
```

## Fitur utama

| Fitur | Keterangan | Kebutuhan |
|:------|:-----------|:----------|
| Daftar laporan | Dimuat dari REST API (JSONPlaceholder), tampil dengan status berikon, satu kolom di layar sempit dan dua kolom mulai 720 px | F-05 |
| Filter status | Semua, Menunggu, Diproses, Selesai, dengan jumlah pada tiap chip | F-03 |
| Buat laporan | Form dengan validasi lokasi, kategori, tanggal, deskripsi, dan email opsional | F-01 |
| Lampiran foto | Satu foto dari kamera atau galeri, dengan pratinjau, hapus, dan tampil di detail | F-02 |
| Detail dan ubah status | Status diubah pada detail (simulasi petugas) dan langsung terlihat di daftar | F-03, F-06 |
| Kondisi gagal dan kosong | Pesan berbahasa Indonesia, tombol Coba Lagi, isian form tidak hilang saat kirim gagal | NF |

## Prasyarat

| Kebutuhan | Ketentuan |
|:----------|:----------|
| Flutter | 3.48.0-0.5.pre (channel beta), Dart 3.14.0. Hanya diuji pada versi ini |
| Android | Android SDK dan emulator (diuji: Pixel 6, API 33). Untuk web: Chrome |
| Jaringan | Internet ke `jsonplaceholder.typicode.com` lewat HTTPS. Tanpa akun atau kunci API |

## Cara menjalankan

Folder `final-app/` berisi kode sumber (`lib/`, `test/`, `pubspec.yaml`). Folder platform (`android/`, `web/`) dibuat Flutter, jadi buat dulu bila belum ada.

```powershell
git clone https://github.com/PBWFEND/SI-VIIA-Mobile.git
cd SI-VIIA-Mobile
git checkout 230660221002
cd UAS-16\final-app

flutter create . --platforms web,android
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Catatan setelah `flutter create`:

1. Hapus `test/widget_test.dart` bila terbentuk. Berkas itu menguji `MyApp` yang tidak ada dan membuat `flutter test` gagal.
2. Tambahkan izin internet pada `android/app/src/main/AndroidManifest.xml`, di atas tag `<application`:
   ```xml
   <uses-permission android:name="android.permission.INTERNET"/>
   ```
   Tanpa izin ini, APK rilis selalu menampilkan "Tidak dapat terhubung ke server".

Menjalankan di emulator dan membuat APK:

```powershell
flutter devices
flutter run -d <id-emulator>
flutter build apk --release
flutter install -d <id-emulator>
```

Menyeret APK ke jendela emulator pernah gagal ("Failed to start adb"), jadi saya memakai `flutter install`. Bila `flutter build apk` gagal pada percobaan pertama dengan galat jalur berkas di folder `build`, Flutter biasanya mengulang sendiri. Bila berulang, pindahkan project ke jalur pendek seperti `C:\dev\silapor`.

## Hasil pemeriksaan

Semua pemeriksaan dijalankan pada versi 1.0.0-rc.1. Versi 1.0.0 memiliki kode yang sama, sehingga hasilnya berlaku, tetapi saya belum mencatat ulang keluaran terminal untuk nomor versi 1.0.0.

| Pemeriksaan | Hasil | Bukti |
|:------------|:------|:------|
| `flutter analyze` | No issues found! | `bukti-pengujian/analyze.txt` |
| `flutter test` | 77 tes lulus. Ditambah 3 tes aksesibilitas yang lulus | `test.txt`, `aksesibilitas.txt` |
| `flutter build web --release` | Berhasil | `build-web.txt` |
| `flutter build apk --release` | Berhasil, 49,5 MB (percobaan pertama gagal, ulang otomatis berhasil) | `build-apk.txt` |
| Test case manual dan otomatis | 16 lulus, 0 gagal. TC-10, TC-14, TC-15, TC-16 berdasar laporan saya tanpa angka dan tangkapan layar | `bukti-pengujian/catatan-pengujian.md` |

## Target yang diuji

Chrome (localhost) dan emulator Android Pixel 6 (API 33), pada Flutter channel beta. Belum diuji pada iOS, desktop, dan Flutter channel stable. Uji ponsel fisik tidak dicatat dengan jelas.

## Batasan yang diketahui

1. Data tidak permanen. JSONPlaceholder tidak menyimpan data, dan project belum memakai penyimpanan lokal, jadi laporan baru dan perubahan status hilang saat aplikasi ditutup.
2. Belum ada login dan peran. Siapa pun dapat mengubah status, dan daftar menampilkan semua laporan.
3. Belum ada: F-04 laporan serupa (Must), F-07 pencarian, F-08 batal laporan, F-09 filter kategori, F-10 notifikasi, status Ditolak, dan catatan penanganan.
4. Status pada data dari API disimulasikan dari id laporan, bukan data asli.
5. Foto tidak dikirim ke server. `FotoService` belum punya tes otomatis.
6. Batas 30 hari ke belakang memakai `Duration(days: 30)` dan email dengan karakter non-ASCII ditolak.

## Deklarasi penggunaan AI

Saya memakai Claude sebagai teman bekerja selama pengembangan project ini. Bantuannya mencakup usulan struktur kode, penulisan awal sebagian kode dan tes, serta kerangka dokumen seperti README dan laporan. Claude tidak dapat menjalankan Flutter, jadi seluruh pemeriksaan (`flutter analyze`, `flutter test`, build, dan uji manual) saya jalankan sendiri di komputer saya, dan hasil yang tertulis berasal dari keluaran terminal serta pengamatan saya. Status kebutuhan dan batasan saya periksa terhadap kode yang ada. Kesalahan yang ditemukan lewat pengujian, seperti tombol "Buat Laporan" yang tidak membuka form, saya telusuri dan perbaiki bersama alat ini.
