# Tugas 15 — Dokumentasi dan Pengujian Project RuangKita

| | |
|:--|:--|
| **Nama** | Agil Putra Perdiana |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita — Peminjaman Ruang dan Laboratorium Kampus |
| **Versi** | 1.0.0-rc.1 |

## Isi Folder
- `dokumentasi-penggunaan.md` — langkah instalasi, cara menjalankan, alur penggunaan, batasan, dan penanganan masalah.
- `pemetaan-kebutuhan.md` — hubungan kebutuhan dengan halaman/fitur serta keputusan teknis utama.
- `catatan-pengujian.md` — daftar skenario uji, hasil harapan, hasil nyata, status, dan bukti.
- `bukti-pengujian/` — tangkapan layar lima skenario uji.
- `tindak-lanjut.md` — daftar temuan beserta prioritas perbaikannya.
- `refleksi.md` — ringkasan pembelajaran selama pengujian.

## Ringkasan Pemeriksaan
- `flutter pub get` — selesai tanpa kendala.
- `flutter analyze` — nihil error; tersisa 10 catatan informatif soal penamaan berkas dan API lama.
- `flutter run -d chrome` — halaman RuangKita tampil, seluruh skenario utama terekam pada folder bukti.
- `flutter build apk --release` — sukses pada tahap Tugas 14 dan menghasilkan `app-release.apk` sekitar 45,6 MB.

## Catatan Penggunaan AI
ChatGPT dimanfaatkan untuk membantu merangkai urutan dokumentasi dan contoh skenario pengujian. Pelaksanaan pengujian, pengambilan tangkapan layar, serta pemeriksaan kode dilakukan sendiri oleh penulis.