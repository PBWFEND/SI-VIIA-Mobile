# Ringkasan Hasil Terminal SI RAKUS

File ini adalah ringkasan tertulis dari hasil terminal yang dilaporkan selama pengerjaan, bukan screenshot terminal mentah. Simpan screenshot/output terbaru dari komputer sebelum pengumpulan akhir apabila dosen membutuhkan bukti visual yang dapat diverifikasi langsung.

## 1. Dependency

Perintah:

```cmd
flutter pub get
```

Hasil yang tercatat:

```text
Got dependencies!
9 packages have newer versions incompatible with dependency constraints.
```

Makna: dependency berhasil dipulihkan; pemberitahuan versi lebih baru bukan kegagalan.

## 2. Analisis statis dan test

- `flutter analyze`: pemeriksaan sebelumnya tidak menghasilkan error; tersisa 2 info terkait penamaan file.
- `flutter test`: 19 test lulus pada pemeriksaan sebelumnya.

Jalankan ulang kedua perintah pada folder source yang akan dikumpulkan untuk memperoleh output paling baru.

## 3. APK Debug

Perintah:

```cmd
flutter build apk --debug
```

Hasil yang tercatat:

```text
√ Built build\app\outputs\flutter-apk\app-debug.apk
```

Pemeriksaan file:

```text
app-debug.apk — 169.632.422 bytes
```

## 4. APK Release

Perintah:

```cmd
flutter build apk --release
```

Hasil yang tercatat:

```text
√ Built build\app\outputs\flutter-apk\app-release.apk (64.3MB)
```

Lokasi file:

```text
build\app\outputs\flutter-apk\app-release.apk
```

## 5. Instalasi

Pengguna mengonfirmasi APK Release berhasil dipasang pada HP Android fisik.

## 6. API dan pemindaian

- Pemeriksaan API JSONPlaceholder mencatat GET `/posts/1` menghasilkan `HTTP/1.1 200 OK`.
- Halaman integrasi menampilkan 100 aktivitas simulasi yang berhasil digabungkan.
- Screenshot barcode menunjukkan `DEMO-RAKUS-BOOK-001` berhasil dipindai.
