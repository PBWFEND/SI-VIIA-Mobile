# Tugas 14 — Integrasi Project dan Candidate Release

**Nama:** Ade Yusup Maulana  
**NIM:** 230660221009  
**Kelas:** SI-VIIA  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Project:** Aplikasi Flutter Penjualan Warung

## Tujuan
Mengintegrasikan minimal tiga fitur utama menjadi satu alur, menyamakan model data dan status, menyempurnakan UI/UX, menguji tata letak responsif, serta menyiapkan candidate release.

## Struktur Folder
```text
230660221009-Ade-Yusup-Maulana/
├── ringkasan-integrasi.md
├── checklist-uiux.md
├── catatan-rilis.md
├── skenario-uji-penerima.md
├── bukti-build/
├── README.md
└── refleksi.md
```

## Dokumen
- `ringkasan-integrasi.md`: alur, model data, service, state, dan hasil integrasi.
- `checklist-uiux.md`: kondisi sebelum/sesudah dan bukti perbaikan UI/UX.
- `catatan-rilis.md`: versi candidate release dan hasil build.
- `skenario-uji-penerima.md`: langkah pengujian yang dapat diulang orang lain.
- `refleksi.md`: refleksi dan deklarasi penggunaan AI jika digunakan.
- `bukti-build/`: screenshot atau catatan hasil pemeriksaan.

## Pemeriksaan
Jalankan dari folder project Flutter utama:
```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Jika Android SDK dan emulator siap:
```powershell
flutter build apk --release
flutter devices
flutter install -d <id_perangkat>
```

Catat hasil aktual. Jangan mengklaim pengujian yang belum dijalankan.
