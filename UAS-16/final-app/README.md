# UAS-16: Project Akhir Individu

## Identitas Mahasiswa

- **Nama:** Ade Yusup Maulana
- **NIM:** 230660221009
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## Identitas Project

- **Nama Aplikasi:** Integrasi Data Pengajuan
- **Nama Package:** `pab_p1_230660221009`
- **Versi:** `1.0.0+1`
- **Framework:** Flutter
- **Bahasa Pemrograman:** Dart

## Deskripsi Project

Project ini merupakan aplikasi Flutter dengan judul tampilan Integrasi Data Pengajuan. Aplikasi dikembangkan sebagai project individu mata kuliah Pemrograman Aplikasi Bergerak dengan menerapkan integrasi REST API dan pengelolaan data.

Project UAS-16 merupakan tahap finalisasi dari pengembangan sebelumnya, yang mencakup pemeriksaan kode, pengujian otomatis, dokumentasi, dan penyusunan laporan akhir.

## Teknologi dan Dependensi

- Flutter
- Dart SDK `^3.13.3`
- `http`
- `shared_preferences`
- `cupertino_icons`

## Struktur Folder

```text
UAS-16/
├── README.md
├── final-app/
├── laporan-project.md
└── bukti-pengujian/
```

## Persyaratan

- Flutter SDK
- Dart SDK
- Visual Studio Code
- Google Chrome untuk menjalankan aplikasi web
- Koneksi internet untuk kebutuhan integrasi API

## Cara Menjalankan Project

Masuk ke folder `final-app`, kemudian jalankan:

```bash
flutter pub get
flutter run -d chrome
```

## Cara Melakukan Pemeriksaan

Pemeriksaan kode:

```bash
flutter analyze
```

Pengujian otomatis:

```bash
flutter test
```

## Hasil Pemeriksaan

| Pemeriksaan | Hasil |
|---|---|
| `flutter pub get` | Berhasil |
| `flutter analyze` | No issues found |
| `flutter test` | 4 pengujian berhasil |

## Dokumentasi

- `laporan-project.md`: laporan akhir project.
- `bukti-pengujian/`: screenshot dan dokumentasi hasil pengujian.

## Catatan

Project menggunakan versi dependensi yang tercantum pada konfigurasi `pubspec.yaml` dan `pubspec.lock`. Pengembangan serta pengujian lanjutan dilakukan berdasarkan implementasi aktual aplikasi.