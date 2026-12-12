# Tugas 15: Dokumentasi dan Pengujian Project

| Bagian | Isi |
|:-------|:----|
| Nama | Galih Permana Sidik |
| NIM | 230660221002 |
| Kelas | SI-VIIA |
| Mata kuliah | Pemrograman Aplikasi Bergerak |
| Project | SiLapor Kampus |
| Versi yang diperiksa | 1.0.0-rc.1 (kode di `tugas-14/230660221002-galih-permana-sidik/`) |
| Cakupan | Dokumentasi dan pengujian. Tidak ada fitur baru pada pertemuan ini |

## Isi folder

| Berkas | Fungsi |
|:-------|:-------|
| `dokumentasi-penggunaan.md` | Prasyarat, cara menjalankan, alur penggunaan, konfigurasi, batasan, dan pemecahan masalah |
| `pemetaan-kebutuhan.md` | Pemetaan F-01 sampai F-10 dan NF-01 sampai NF-03 ke kode, diagram arsitektur, empat keputusan teknis |
| `catatan-pengujian.md` | 16 test case (16 lulus), pemeriksaan project, dan batasan |
| `bukti-pengujian/` | Tangkapan layar dan keluaran terminal yang mendukung catatan |
| `tindak-lanjut.md` | 14 temuan dengan prioritas dan rencana sebelum UAS |
| `refleksi.md` | Refleksi tiga kalimat |

## Ringkasan hasil

| Pemeriksaan | Hasil |
|:------------|:------|
| `flutter analyze` | No issues found! |
| `flutter test` | 77 tes lulus. Ditambah 3 tes aksesibilitas yang lulus |
| Build web dan APK | Berhasil (APK 49,5 MB) |
| Pemetaan kebutuhan fungsional | 1 selesai, 4 sebagian, 5 belum |
| Test case | 16 lulus, 0 gagal, 0 belum diuji (empat terakhir berdasar laporan penulis tanpa tangkapan layar) |

Bukti pengujian pada folder ini berasal dari pengujian 7 sampai 8 Desember 2026 pada Chrome dan emulator Pixel 6 (API 33), dan dipakai ulang karena Tugas 15 tidak mengubah kode.

## Deklarasi penggunaan AI

Saya memakai Claude untuk membantu menyusun kerangka dokumen Tugas 15 dan merapikan tabel pemetaan kebutuhan, catatan pengujian, dan tindak lanjut dari berkas hasil Tugas 14. Penilaian status tiap kebutuhan serta isi hasil aktual saya periksa terhadap kode, hasil terminal, dan tangkapan layar yang berasal dari aplikasi yang saya jalankan sendiri.
