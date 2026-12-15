# Tugas 15 — Dokumentasi dan Pengujian Project SI RAKUS

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**CPMK:** CPMK-5  
**Nama:** Wendi Feriyanda  
**NPM:** 230660221026  
**Kelas:** SI-VIIA  
**Project:** SI RAKUS (Sistem Rak Kampus)  
**Versi aplikasi yang dicatat:** 1.0.0  
**Tanggal dokumentasi:** 14 Desember 2026

## Ringkasan project

SI RAKUS adalah aplikasi mobile berbasis Flutter yang menggabungkan tiga modul pembelajaran dari Tugas 9 sampai Tugas 11: katalog buku melalui REST API simulasi, integrasi data JSONPlaceholder, dan pemindaian barcode/QR. Modul REST API menggunakan `https://api.restful-api.dev/objects`; modul integrasi menggunakan endpoint JSONPlaceholder `/users` dan `/posts`; modul pemindaian menggunakan package `mobile_scanner`.

**Catatan ruang lingkup:** data API yang digunakan merupakan data simulasi untuk latihan. Aplikasi ini bukan pengganti Libsys dan data aktivitas pada modul integrasi bukan riwayat peminjaman perpustakaan yang sebenarnya.

## Daftar berkas

- `dokumentasi-penggunaan.md` — prasyarat, instalasi, konfigurasi, dan cara menjalankan aplikasi.
- `pemetaan-kebutuhan.md` — kebutuhan, fitur/halaman, arsitektur, dan keputusan teknis.
- `catatan-pengujian.md` — skenario, hasil yang diharapkan, hasil aktual, status, dan bukti.
- `bukti-pengujian/` — screenshot aplikasi pada HP fisik dan ringkasan hasil pemeriksaan terminal.
- `tindak-lanjut.md` — temuan, prioritas, dan rencana sebelum UAS.
- `refleksi.md` — refleksi tiga kalimat dan deklarasi penggunaan AI.

## Ringkasan pemeriksaan yang sudah tercatat

| Pemeriksaan | Hasil yang tercatat |
|---|---|
| `flutter pub get` | Berhasil mengambil dependency. Ada pemberitahuan bahwa beberapa versi paket yang lebih baru berada di luar batasan dependency saat ini. |
| `flutter analyze` | Tidak ada error; sebelumnya tercatat 2 info terkait penamaan file. Jalankan ulang sebelum finalisasi untuk memastikan kondisi branch terkini. |
| `flutter test` | 19 test lulus pada pemeriksaan sebelumnya. Jalankan ulang pada branch pengumpulan dan simpan output terbaru. |
| APK Debug | Berhasil dibuat; ukuran file yang tercatat 169.632.422 byte. |
| APK Release | Berhasil dibuat; ukuran yang dilaporkan Flutter 64,3 MB. |
| Instalasi APK Release | Pengguna mengonfirmasi APK Release berhasil dipasang pada HP fisik. |
| Barcode | Screenshot menunjukkan kode `DEMO-RAKUS-BOOK-001` berhasil dipindai. |
| Integrasi JSONPlaceholder | Screenshot menunjukkan 100 aktivitas simulasi berhasil digabungkan; log pemeriksaan juga mencatat GET `/posts/1` menghasilkan HTTP 200. |

Ringkasan di atas mengikuti hasil yang telah dilaporkan dan bukti yang tersedia dalam percakapan. Output terminal mentah terbaru untuk `flutter analyze` dan `flutter test` perlu disimpan kembali apabila dosen meminta bukti terminal terkini.

## Cara pengumpulan SI-VIIA

Tugas dikumpulkan pada repository kelas `PBWFEND/SI-VIIA-Mobile`, di branch dengan nama NIM `230660221026`, dalam folder `tugas-15/`. Setelah commit dan push, buat Pull Request ke `main`.

```bash
git clone https://github.com/PBWFEND/SI-VIIA-Mobile.git
cd SI-VIIA-Mobile
git checkout 230660221026
```

Salin seluruh isi folder paket ini ke folder `tugas-15/` pada repository tersebut, lalu jalankan:

```bash
git add tugas-15
git commit -m "tugas-15: dokumentasi dan pengujian - Wendi Feriyanda 230660221026"
git push origin 230660221026
```

Buat Pull Request:

```bash
gh pr create --base main --head 230660221026 --title "Tugas 15: Dokumentasi dan Pengujian - Wendi Feriyanda 230660221026" --body "Pengumpulan dokumentasi project, catatan pengujian, dan tindak lanjut."
```

Jika GitHub CLI tidak tersedia, gunakan menu **Compare & pull request** di GitHub dengan `base: main` dan `compare: 230660221026`.

## Deklarasi penggunaan AI

AI digunakan untuk membantu menyusun dan merapikan draf dokumentasi serta mengorganisasi skenario pengujian. Pemeriksaan aplikasi, pelaksanaan pengujian pada perangkat, dan konfirmasi hasil aktual dilakukan oleh penulis. Isi dokumen perlu diperiksa kembali oleh penulis sebelum dikumpulkan.
