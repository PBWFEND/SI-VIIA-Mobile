# UAS 16 — Project Akhir Individu (Glazent.pro)

| | |
|:--|:--|
| **Nama** | Fajar |
| **NIM** | 230660221093 |
| **Kelas** | SI-VIIA |
| **Domain** | Usaha mikro jasa — Glazent.pro (glass cleaning & nanocoating) |
| **test case & bug report** | Melakukan Test pada beberapa fitur |

---

## Identitas

- **Nama aplikasi:** Glazent.pro
- **Deskripsi singkat:** Aplikasi Flutter untuk membantu pemantauan dan pengelolaan pesanan layanan glass cleaning & nanocoating. Aplikasi menampilkan daftar pesanan terintegrasi, menerima pengajuan layanan baru dengan validasi, serta mencatat bukti pekerjaan (foto sebelum/sesudah) sampai status selesai.
- **Versi:** `1.0.0+1` (candidate/final release: `1.0.0-rc.1`)
- **Tanggal finalisasi:** 2026-12-07
- **Mata kuliah:** Pemrograman Aplikasi Bergerak (PAB)

## Struktur pengumpulan

```text
UAS-16/
├── README.md
├── final-app/              # source project Flutter (tanpa build/.dart_tool)
├── laporan-project.md
└── bukti-pengujian/
    ├── flutter-analyze.txt
    ├── flutter-test.txt
    └── flutter-build-web.txt
```

## Prasyarat

- Flutter SDK 3.47.5 (stable) / Dart 3.13.4 (atau kompatibel `sdk: ^3.13.4`)
- Chrome (untuk target web) atau Windows desktop / emulator Android
- Koneksi internet (untuk memuat data dari API simulasi jsonplaceholder)

Cek environment:

```bash
flutter --version
flutter doctor
flutter devices
```

## Cara Menjalankan

Dari folder `final-app/`:

```bash
cd final-app
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Alternatif target:

```bash
flutter run -d windows
flutter run -d <id_perangkat_android>
```

Build:

```bash
flutter build web
flutter build apk --release
```

## Fitur Utama

1. **Daftar pesanan terintegrasi** — mengambil data pelanggan, pesanan, dan progres dari 3 endpoint API simulasi secara paralel (`Future.wait`), lalu menggabungkannya menjadi satu daftar.
2. **Ringkasan & filter status** — menampilkan jumlah pesanan dan filter status (Semua/Menunggu/Dijadwalkan/Selesai) dengan model status yang sama.
3. **Form pengajuan tervalidasi** — validasi input (nama, email, layanan, tanggal, catatan), sanitasi, simulasi pengiriman HTTPS, pesan error aman; hasil pengajuan masuk ke daftar.
4. **Bukti pekerjaan foto** — pilih foto sebelum/sesudah dari kamera/galeri, validasi foto, penanganan pembatalan/izin ditolak/error.
5. **Tandai selesai** — tombol aktif hanya jika kedua foto ada; status pesanan diperbarui di daftar.
6. **Keadaan UI** — loading, sukses, kosong, error (dengan coba lagi), dan filter kosong.

## Hasil Verifikasi

| Pemeriksaan | Hasil |
|:------------|:------|
| `flutter analyze` | No issues found |
| `flutter test` | 45 tests passed |
| `flutter build web` | Berhasil (`build\web`) |
| Uji Android emulator/device | Belum dilakukan (tidak ada device Android terdeteksi) |

Bukti log: folder `bukti-pengujian/`.

## Batasan

- API menggunakan jsonplaceholder (simulasi), bukan backend produksi Glazent.pro.
- Pengajuan baru dan perubahan status selesai disimpan di state memori sesi (tidak persisten).
- Foto bukti pekerjaan disimpan di memori, belum diunggah ke server.
- Tidak ada autentikasi/token nyata.
- Pengujian Android emulator/perangkat fisik belum dilakukan pada sesi verifikasi; bukti utama adalah test otomatis, analyze, dan build web.

## Deklarasi Penggunaan AI

Pengembangan dan dokumentasi project ini dibantu oleh AI coding assistant untuk merapikan implementasi, pengujian, dan penulisan dokumen. Seluruh hasil akhir ditinjau terhadap kode aktual, dijalankan verifikasi (`flutter analyze`, `flutter test`, `flutter build web`), dan batasan dicatat secara jujur.
