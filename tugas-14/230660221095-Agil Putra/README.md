# Tugas 14 — Integrasi Project dan Candidate Release (RuangKita)

| | |
|:--|:--|
| **Nama** | Agil Putra |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita (Peminjaman Ruang/Laboratorium Kampus) |
| **Versi** | 1.0.0-rc.1 |

## 1. Deskripsi
Tugas ini mengintegrasikan alur peminjaman ruangan pada aplikasi RuangKita: daftar peminjaman dari REST API, form pengajuan yang tervalidasi, pengiriman data melalui POST, penanganan error koneksi, dan tata letak responsif menggunakan `LayoutBuilder` (2 kolom pada lebar ≥720px dan 1 kolom pada layar sempit).

## 2. Daftar File
- `ringkasan-integrasi.md` — alur terintegrasi, model, status, batasan.
- `checklist-uiux.md` — perbandingan UI/UX sebelum dan sesudah.
- `catatan-rilis.md` — catatan candidate release.
- `skenario-uji-penerima.md` — langkah uji penerima.
- `refleksi.md` — refleksi tiga kalimat.
- `jawaban-quiz.md` — jawaban kuis Pertemuan 14.
- `screenshot-daftar.png`, `screenshot-form.png`, `screenshot-sukses.png`, `screenshot-responsif.png` — bukti aplikasi berjalan.
- `bukti-build/screenshot-apk.png` — bukti build APK release.

## 3. Cara Menjalankan
1. `flutter pub get`
2. `flutter analyze`
3. `flutter run -d chrome`
4. Build APK: `flutter build apk --release`

## 4. Refleksi (3 Kalimat)
Bagian tersulit adalah menyatukan model data peminjaman dan status agar konsisten antara halaman daftar dan form pengajuan. Penyempurnaan UI/UX yang paling terasa adalah penggunaan `LayoutBuilder`, yang membuat tampilan menyesuaikan lebar jendela tanpa error overflow. Hal yang masih perlu diperbaiki adalah penggantian API simulasi JSONPlaceholder dengan backend RuangKita nyata serta penambahan persistensi data.

## 5. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka kode, dokumentasi, dan skenario pengujian; pengujian, build APK, dan verifikasi kode dilakukan oleh penulis.