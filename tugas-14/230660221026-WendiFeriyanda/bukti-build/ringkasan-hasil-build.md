# Ringkasan Hasil Build dan Pemeriksaan

Dokumen ini merangkum keluaran terminal dan konfirmasi pengguna yang dibagikan selama pengerjaan. Dokumen ini bukan salinan log terminal lengkap.

## 1. Pemeriksaan kode

- `flutter analyze`: tidak ditemukan error; dua info lint berkaitan dengan nama file `halaman-api.dart` dan `service-api.dart` yang belum menggunakan format `snake_case`.
- `flutter test`: 19 tes lulus.

## 2. Build Debug

Perintah:

```cmd
flutter build apk --debug
```

Hasil yang dilaporkan:

```text
√ Built build\app\outputs\flutter-apk\app-debug.apk
```

Pemeriksaan file dengan perintah `dir` menunjukkan ukuran 169.632.422 byte.

## 3. Build Release

Perintah:

```cmd
flutter build apk --release
```

Hasil yang dilaporkan:

```text
Running Gradle task 'assembleRelease'...
√ Built build\app\outputs\flutter-apk\app-release.apk (64.3MB)
```

Waktu yang ditampilkan terminal adalah 2.695 detik.

## 4. Instalasi APK Release

Pengguna mengonfirmasi bahwa APK Release berhasil dipasang pada HP Android. File APK berada di komputer pada:

```text
build\app\outputs\flutter-apk\app-release.apk
```

Output terminal lengkap instalasi Release tidak disertakan pada paket dokumentasi. Apabila dosen meminta bukti terminal, tambahkan screenshot hasil instalasi atau screenshot aplikasi Release yang berjalan.

## 5. Bukti pemindaian barcode

File `screenshot-hp/09-barcode-berhasil-dipindai.jpg` memperlihatkan tanda centang hijau, tulisan **Barcode berhasil dipindai**, dan kode `DEMO-RAKUS-BOOK-001`.

## 6. Catatan troubleshooting lingkungan

- ADB berhasil diperbarui ke versi 37.0.3.
- WHPX terdeteksi dan dapat digunakan oleh Android Emulator.
- Build Gradle sebelumnya pernah crash karena memori tidak cukup. Crash log mencatat heap maksimum 8 GB, sedangkan RAM fisik laptop sekitar 3,8 GB.
- Konfigurasi Gradle kemudian diturunkan menjadi `-Xmx1024m`, `MaxMetaspaceSize=384m`, `org.gradle.parallel=false`, dan `org.gradle.workers.max=1`.
- Emulator API 37 Google Play tidak stabil pada laptop dengan RAM sekitar 3,8 GB, sehingga pengujian akhir dilakukan pada HP Android fisik.
