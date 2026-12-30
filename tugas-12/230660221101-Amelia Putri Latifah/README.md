# Tugas 12 — Validasi dan Keamanan Praktis (PresenGo)

- **Nama:** Amelia Putri Latifah
- **NIM:** 230660221101
- **Kelas:** SI-VIIA

## Dependency
- `image_picker: ^1.1.2` pada `pubspec.yaml`
- Strategi penyimpanan token aman: menggunakan abstraksi `PenyimpananTokenAman` (`flutter_secure_storage` untuk penyimpanan aman platform pada implementasi penuh; tidak menggunakan `shared_preferences` untuk token rahasia).

## Cara Menjalankan & Target Pengujian
```powershell
flutter pub get
flutter analyze
flutter run -d chrome