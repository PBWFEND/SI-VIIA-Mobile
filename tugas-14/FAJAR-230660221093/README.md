# Tugas 14 — Integrasi Project dan Candidate Release

| | |
|:--|:--|
| **Nama** | Fajar |
| **NIM** | 230660221093 |
| **Kelas** | SI-VIIA |
| **Domain** | Usaha mikro jasa — Glazent.pro (glass cleaning & nanocoating) |
| **test case & bug report** | Melakukan Test pada beberapa fitur |

---

Folder ini berisi artefak Tugas 14 (Pertemuan 14) untuk project **Glazent.pro** (Flutter) pada mata kuliah PAB. Tugas ini melanjutkan Tugas 12 (validasi & keamanan) dan Tugas 13 (testing & bug fixing).

## Isi folder

- `ringkasan-integrasi.md` — alur utama, model/status bersama, dan diagram integrasi.
- `checklist-uiux.md` — checklist UI/UX (tema, hierarki, responsif, keadaan UI, aksesibilitas).
- `catatan-rilis.md` — versi, target, batasan, dan hasil verifikasi.
- `skenario-uji-penerima.md` — 7 langkah uji penerima.
- `bukti-build/build-web-log.txt` — ringkasan hasil build web/analyze/test.
- `refleksi.md` — refleksi dan deklarasi penggunaan AI.

## Perubahan kode utama (project)

- `lib/main.dart` — integrasi alur daftar: FAB "Buat Pengajuan", filter status (`StatusPesanan`), pengembalian hasil form ke daftar, state kosong filter, aksi buat pengajuan pada empty state.
- `lib/halaman-validasi-pesanan.dart` — form terintegrasi mengembalikan `HasilPengajuan`, tambah field jenis layanan, layout responsif 2 kolom (layar lebar), tombol submit tinggi 48px.
- `lib/models/pesanan_ringkas.dart` — tetap menjadi model bersama (`PesananRingkas`, `StatusPesanan`).
- `lib/services/integrasi_service.dart` — tetap menjadi sumber pengambilan/penggabungan data (tanpa perubahan kontrak).

## Fitur yang terintegrasi

1. **Integrasi data** (Tugas 10): daftar pesanan gabungan dari endpoint pelanggan/pesanan/progres.
2. **Validasi & keamanan form** (Tugas 12): validasi client, sanitasi, simulasi HTTPS, pesan error aman.
3. **Bukti pekerjaan perangkat** (Tugas 11): foto sebelum/sesudah, validasi, penandaan selesai.
4. **Pembaruan status end-to-end** (Tugas 14): submit pengajuan menambah item ke daftar; tandai selesai memperbarui status item yang sama.

## Cara menjalankan

Dari root project (`pab_p1_230660221093`):

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Build web (sudah dicoba):

```bash
flutter build web
```

## Verifikasi yang dijalankan

- `flutter pub get` — berhasil.
- `flutter analyze` — no issues found.
- `flutter test` — 45 tests passed.
- `flutter build web` — berhasil (`build\web`).

Android APK/emulator: tidak dijalankan pada sesi ini karena tidak ada device Android terdeteksi (`flutter devices` hanya Windows/Chrome/Edge).

## Batasan

- Backend/API adalah simulasi (`jsonplaceholder.typicode.com`); tidak ada data produksi.
- Pengajuan baru dan perubahan status selesai disimpan di state aplikasi (belum persist/server).
- Foto bukti pekerjaan disimpan di memori sesi.
- Tidak ada autentikasi/token nyata, tidak ada upload server.

## Deklarasi penggunaan AI

Pengerjaan integrasi kode dan penyusunan dokumen Tugas 14 dibantu oleh AI coding assistant. Perubahan kode ditinjau dengan `flutter analyze` dan `flutter test`; batasan pengujian dicatat apa adanya.
