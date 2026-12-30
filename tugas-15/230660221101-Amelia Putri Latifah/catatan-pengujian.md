### 4. `catatan-pengujian.md`

```markdown
# Catatan Pengujian — PresenGo

## 1. Informasi Pengujian
| Bagian | Isi |
| :--- | :--- |
| Nama aplikasi | PresenGo |
| Versi atau commit yang diuji | `1.0.0-rc.1` (proyek `tugas14_app`, branch `230660221101`) |
| Tanggal pengujian | `2026-12-05` |
| Target pengujian | Dart test runner / Flutter test (`flutter test`) dan build web (`flutter build web --release`) |
| Versi Flutter dan Dart | Flutter 3.50.1 (channel `stable`) |

## 2. Test Case
| ID | Kebutuhan atau Fitur | Prasyarat dan Data Uji | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status | Bukti |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| TC-01 | Menampilkan halaman utama dan data awal | Aplikasi diinisialisasi dengan data awal di `PresenGoRepository` | Render `AplikasiPresenGo` pada widget test lalu periksa judul dan item awal | Judul `PresenGo`, `Daftar Pengajuan Kegiatan`, item awal, dan tombol `Ajukan` tampil | Judul, daftar, item awal, dan tombol `Ajukan` tampil sesuai ekspektasi pada `flutter test` | Lulus | `bukti-pengujian/ringkasan-verifikasi.txt` |
| TC-02 | Membuka halaman form dari tombol `Ajukan` | Halaman utama tampil | Tekan tombol `Ajukan` lalu tunggu pembaruan frame | Halaman `Form Pengajuan Kegiatan` dan tombol `Simpan Pengajuan` tampil | `Form Pengajuan Kegiatan` dan `Simpan Pengajuan` tampil setelah tap `Ajukan` | Lulus | `bukti-pengujian/ringkasan-verifikasi.txt` |
| TC-03 | Validasi form input kosong | Form pengajuan terbuka | Tekan `Simpan Pengajuan` saat field wajib kosong | Pesan validasi muncul dan data tidak tersimpan | Belum dijalankan sebagai skenario test terpisah | Belum diuji | - |
| TC-04 | Pembaruan status dan sinkronisasi daftar | Item tersedia di daftar | Buka detail item, ubah status, lalu kembali ke daftar | Status pada daftar ikut berubah sesuai status terbaru | Belum dijalankan sebagai skenario test terpisah | Belum diuji | - |
| TC-05 | Keadaan gagal dan tombol coba lagi | Simulasi kegagalan pemuatan data aktif | Muat data hingga terjadi kondisi gagal lalu tekan `Coba Lagi` | Pesan gagal aman dan tombol `Coba Lagi` tampil lalu memuat ulang | Belum dijalankan sebagai skenario test terpisah | Belum diuji | - |

## 3. Bukti Pengujian
| ID Test Case | Nama Berkas Bukti | Informasi yang Dibuktikan |
| :--- | :--- | :--- |
| TC-01, TC-02, Pemeriksaan Proyek | `bukti-pengujian/ringkasan-verifikasi.txt` | Hasil `flutter pub get`, `flutter analyze`, `flutter test` (`All tests passed!`), `flutter build web --release`, serta status `flutter doctor` dan `flutter emulators` |

## 4. Pemeriksaan Project
| Perintah atau Pemeriksaan | Hasil Aktual | Catatan |
| :--- | :--- | :--- |
| `flutter pub get` | Berhasil (`Got dependencies!`) | `image_picker` terpasang di `pubspec.yaml` |
| `flutter analyze` | Berjalan tanpa error kompilasi setelah perbaikan test | Masih ada beberapa catatan *info* pada kode/test |
| `flutter test` | Lulus (`All tests passed!`) | Menguji tampilan utama dan navigasi ke form pada `test/widget_test.dart` |
| Menjalankan alur utama | Build web (`flutter build web --release`) berhasil | Pengujian interaktif lanjutan pada browser/emulator belum dicatat per skenario |

## 5. Batasan Pengujian
- Pengujian pada emulator Android dan perangkat fisik belum dilakukan karena Android SDK dan emulator AVD belum tersedia pada mesin saat pengujian.
- Skenario validasi gagal (`TC-03`), perubahan status (`TC-04`), dan kondisi gagal (`TC-05`) belum dijalankan dalam pengujian otomatis/tercatat saat ini sehingga ditandai `Belum diuji`.

## 6. Catatan
Seluruh status pada tabel test case dicatat berdasarkan hasil yang benar-benar telah dijalankan; skenario yang belum diuji dimasukkan ke `tindak-lanjut.md`.