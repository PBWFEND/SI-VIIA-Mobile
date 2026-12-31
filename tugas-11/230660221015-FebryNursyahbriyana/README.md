# Tugas 11: Integrasi Fitur Perangkat (KampusFood)

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA |
| **Project** | KampusFood (Multi-Vendor Food Ordering) |


## 1. Dependency
Package yang digunakan: `image_picker` (tercatat pada `pubspec.yaml`).

## 2. Target Platform & Permission
Target pengujian: Web (Chrome) dan Mobile (Android).
- **Web:** Browser akan meminta izin akses kamera/webcam secara otomatis.
- **Android:** Membutuhkan penambahan permission di `AndroidManifest.xml` untuk akses kamera (jika tidak menggunakan intent bawaan) dan storage (untuk galeri). Namun pada implementasi ini, `image_picker` menggunakan intent bawaan OS sehingga meminimalisir konfigurasi manual.

## 3. Cara Menjalankan
1. `flutter pub get`
2. `flutter run -d chrome`