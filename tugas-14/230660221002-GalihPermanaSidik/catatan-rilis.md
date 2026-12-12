# Catatan Rilis

| Bagian | Isi |
|:-------|:----|
| Versi | `1.0.0-rc.1` (di `pubspec.yaml`: `1.0.0-rc.1+1`) |
| Tanggal build | 7 Desember 2026 |
| Target | Web (Chrome) dan Android |
| Fitur utama | Daftar laporan dari REST API dengan filter status. Form buat laporan dengan validasi, tanggal, email opsional, dan foto kamera atau galeri. Detail laporan dan ubah status simulasi petugas. Satu model dan satu sumber data untuk semua halaman |
| Perbaikan pada versi ini | Daftar, form, dan detail tersambung dalam satu alur. Status berubah serentak di semua layar. Tata letak responsif (dua kolom mulai 720 px). Tombol kirim nonaktif saat mengirim agar tidak terkirim dua kali. Status memakai ikon dan teks. Regresi email dari Tugas 13 tetap dijaga tes. Bug ditemukan saat uji manual: tombol "Buat Laporan" tidak membuka form karena tipe route (`Object?`) tidak cocok dengan `pushNamed<Laporan>`. Diperbaiki dengan `MaterialPageRoute<Laporan>` |
| Batasan pengujian | Sumber data adalah JSONPlaceholder yang tidak menyimpan data: laporan baru dan status hilang saat aplikasi ditutup. Kamera dan izin nyata hanya diuji pada perangkat yang saya punya, bukan semua perangkat. Pembaca layar belum diuji. Belum ada login. Tes otomatis memakai sumber data palsu, bukan jaringan asli. Build memakai Flutter channel **beta**, belum dicoba pada channel stable. Kondisi memuat dan daftar kosong dibuktikan lewat tes, tidak difoto |
| Cara menjalankan | `flutter pub get`, lalu `flutter run -d chrome`. Untuk Android: `flutter run -d <id-perangkat>`. APK rilis: `flutter build apk --release` (hasil di `build\app\outputs\flutter-apk\app-release.apk`). Izin `INTERNET` harus ada di `android/app/src/main/AndroidManifest.xml` |
| Versi Flutter dan Dart | Flutter 3.48.0-0.5.pre (channel beta, revisi c9306d5b2e), Dart 3.14.0 |

## Hasil pemeriksaan

| Pemeriksaan | Hasil |
|:------------|:------|
| `flutter analyze` | No issues found! |
| `flutter test` | 77 tes lulus pada saat dijalankan (sebelum tes aksesibilitas ditambahkan) |
| `flutter build web --release` | Berhasil (`build\web`) |
| `flutter build apk --release` | Berhasil, `app-release.apk` 49,5 MB. Percobaan pertama gagal karena Gradle tidak bisa menulis berkas di folder `build\` (`compile-file-map.properties` tidak ditemukan dan cache inkremental Kotlin gagal ditutup). Flutter mengulang otomatis dan percobaan kedua berhasil. Dugaan saya jalur proyek di `Downloads` terlalu panjang, tetapi penyebab pastinya belum saya pastikan |
| `flutter test test/aksesibilitas_test.dart` | 3 tes lulus (daftar, detail, form): `androidTapTargetGuideline` (48 dp), `labeledTapTargetGuideline`, dan `textContrastGuideline` |
| APK dijalankan di emulator Android | Daftar laporan tampil dari API pada emulator Pixel 6 (API 33), `bukti-build/emulator-apk.png` |

## Tidak termasuk di rc.1

Login dan peran petugas yang sebenarnya, penyimpanan permanen, unggah foto ke server, notifikasi.
