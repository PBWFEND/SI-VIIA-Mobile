# Tugas 13 — Test Case dan Bug Fixes SI RAKUS

## 1. Ringkasan Project

SI RAKUS (Sistem Rak Kampus) adalah project latihan Flutter yang memiliki modul katalog buku simulasi, integrasi data pengguna dan aktivitas simulasi, serta pencarian buku melalui pemindai barcode. Tugas 13 melanjutkan project Tugas 9–12 dengan pengujian unit/widget, pengujian service, dokumentasi bug, dan test regresi.

**Batasan:** API katalog dan API integrasi merupakan layanan simulasi pembelajaran, bukan Libsys atau katalog resmi perpustakaan. Cache hasil POST hanya bertahan selama sesi aplikasi berjalan dan bukan penyimpanan permanen di server.

## 2. Struktur Berkas

```text
Tugas-13-SI-RAKUS/
├── lib/
│   ├── main.dart
│   ├── halaman-api.dart
│   ├── service-api.dart
│   ├── halaman_integrasi.dart
│   ├── models/
│   ├── pages/
│   ├── services/
│   └── validators/
├── test/
│   ├── validasi_buku_test.dart
│   ├── widget_test.dart
│   └── data_buku_service_test.dart
├── test-case.md
├── bug-report.md
├── README.md
├── refleksi.md
└── pubspec.yaml
```

## 3. Dependency

- `http`: komunikasi REST API.
- `mobile_scanner`: pemindaian barcode/QR.
- `flutter_test`: unit test dan widget test.
- `flutter_lints`: analisis gaya dan kualitas kode.

Nama package project: `pab_p1_230660221026`.

## 4. Perbaikan Bug

**BUG-01:** Data buku hasil POST tidak ditemukan setelah katalog dibuka ulang melalui alur scan barcode. Perbaikan menyimpan response POST pada cache in-memory di `BukuApiService`, menggabungkannya dengan hasil GET berdasarkan ID server, dan mempertahankan field `kodeBarcode`.

**BUG-02:** Widget test bawaan menggunakan nama root widget `MyApp`, padahal aplikasi memakai `SiRakusApp`. Import dan pemanggilan widget test sudah disesuaikan.

Detail reproduksi, actual result, penyebab, dan perbaikan ada pada `bug-report.md`.

## 5. Cara Menjalankan

Jalankan dari folder utama project (folder yang berisi `pubspec.yaml`):

```bash
flutter pub get
flutter test
flutter analyze
flutter run -d chrome
```

Jangan menjalankan perintah dari dalam folder `lib/` atau `test/`.

## 6. Hasil Verifikasi Aktual

Hasil berikut diperoleh dari pengujian lokal mahasiswa setelah source Tugas 13 digabungkan:

| Pemeriksaan | Hasil aktual | Catatan |
|:--|:--|:--|
| `flutter pub get` | Berhasil | Seluruh dependency ter-resolve |
| `flutter test` | **19 test lulus** | Output terminal: `+19: All tests passed!` |
| `flutter analyze` | Tidak ada error; 2 pesan `info` | Pesan terkait nama file `halaman-api.dart` dan `service-api.dart` yang belum menggunakan `lower_case_with_underscores` |
| `flutter run -d chrome` dan uji regresi manual | Berhasil menurut konfirmasi mahasiswa | Modul beranda, katalog, POST, pencarian barcode, scan, integrasi, validasi input, dan kondisi gagal diperiksa; hasil dinyatakan sesuai |

Dua pesan `info` dari analyzer adalah saran gaya penamaan file, bukan error kompilasi. Nama file dipertahankan agar import yang sudah ada tidak berubah dalam pengerjaan ini.

## 7. Cakupan Test Otomatis

`flutter test` menjalankan tiga berkas pengujian:

- `validasi_buku_test.dart`: validasi teks wajib, batas panjang teks, tahun terbit, stok, dan barcode.
- `widget_test.dart`: memastikan beranda menampilkan tiga modul SI RAKUS.
- `data_buku_service_test.dart`: parsing model, payload POST, status stok, cache hasil POST, dan pencegahan duplikasi ID.

Total hasil aktual: **19 test lulus**.

## 8. Cakupan Pengujian Manual dan Regresi

Setelah pembaruan `BukuApiService`, mahasiswa mengonfirmasi bahwa pengujian manual/regresi berikut selesai dan hasilnya sesuai:

- beranda menampilkan modul Tugas 9, 10, dan 11;
- katalog berhasil dimuat;
- data buku dapat dikirim melalui POST;
- pencarian berdasarkan barcode menemukan buku yang sesuai;
- pemindai dapat membaca barcode/QR dan meneruskan kode ke katalog;
- modul integrasi Tugas 10 menampilkan data;
- pencarian kode yang tidak tersedia menampilkan kondisi tidak ditemukan;
- validasi menolak input yang tidak sesuai;
- penanganan permission kamera ditolak tetap memberikan pesan yang sesuai.

Rincian expected result dan actual result ditulis pada `test-case.md`. Pengujian kamera/permission dilakukan manual pada target yang mendukung kamera; unit/widget test tidak mengakses kamera sungguhan.

## 9. Batasan dan Risiko yang Masih Ada

- Endpoint eksternal memerlukan koneksi internet untuk GET/POST.
- Test service menggunakan `MockClient`, sehingga tidak mengirim data ke API publik.
- Cache hasil POST bersifat in-memory dan hilang ketika aplikasi/browser dimulai ulang.
- API simulasi bukan backend produksi; penyimpanan permanen dan validasi sisi server bukan bagian dari project ini.
- Widget test beranda tidak menggantikan pengujian kamera pada browser/perangkat.
- Dua pesan `info` penamaan file dari analyzer masih ada; tidak ada error pada output analyzer yang dilaporkan.

## 10. Deklarasi Penggunaan AI

Deklarasi penggunaan AI: ChatGPT digunakan sebagai alat bantu menyusun test case, dokumentasi bug, dan rancangan test regresi. Penulis memeriksa source, menjalankan 19 test otomatis, menjalankan analyzer, serta melakukan pengujian manual pada project lokal. Hasil yang dicatat pada dokumen ini mengikuti output terminal dan konfirmasi pengujian aktual.
