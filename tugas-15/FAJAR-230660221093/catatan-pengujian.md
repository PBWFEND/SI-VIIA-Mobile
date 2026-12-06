# Catatan Pengujian

## 1. Informasi Pengujian

| Bagian | Isi |
|:-------|:----|
| Nama aplikasi | Glazent.pro |
| Versi atau commit yang diuji | Workspace lokal 2026-12-07 (versi app `1.0.0+1`, RC `1.0.0-rc.1`) |
| Tanggal pengujian | 2026-12-07 |
| Target pengujian | Flutter test (otomatis), analisis statis, build web (Chrome target). Tidak ada emulator Android/perangkat Android fisik. |
| Versi Flutter dan Dart | Flutter 3.47.5 (stable) • Dart 3.13.4 • DevTools 2.60.0 |

## 2. Test Case

| ID | Kebutuhan atau fitur | Prasyarat dan data uji | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status |
|:---|:--------------------|:----------------------|:-----------------|:---------------------|:-------------|:------:|
| TC-01 | F-02 Daftar pesanan terintegrasi (loading & sukses) | Data tiruan 20 pesanan (`halaman_integrasi_test.dart`) | Jalankan test widget: pump halaman dengan future tertunda lalu selesaikan. | Loading tampil saat menunggu; setelah data ada tampil "20 data", ringkasan 8 Menunggu/7 Dijadwalkan/5 Selesai, dan 20 kartu. | Sesuai harapan; test lulus. | Lulus |
| TC-02 | Kondisi kosong daftar | Sumber data mengembalikan list kosong | Jalankan test widget kondisi kosong. | Tampil "Belum ada pesanan" dan tombol "Muat Ulang"; bukan tampilan error. | Sesuai harapan; test lulus. | Lulus |
| TC-03 | Kondisi error + coba lagi | Panggilan pertama melempar `ApiException`, kedua berhasil | Jalankan test widget error lalu tekan "Coba Lagi". | Pesan error tampil, tombol Coba Lagi muncul, setelah ditekan loading lalu data berhasil dimuat. | Sesuai harapan; test lulus. | Lulus |
| TC-04 | F-05 Akses bukti pekerjaan dari kartu pesanan | Satu pesanan dijadwalkan pada data tiruan | Tekan kartu pesanan pada daftar. | Halaman "Bukti Pekerjaan" terbuka dengan slot "Foto Sebelum Pengerjaan", "Foto Sesudah Pengerjaan", tombol "Tandai Selesai". | Sesuai harapan; test lulus. | Lulus |
| TC-05 | F-01/Validasi form pengajuan (kondisi gagal) | Form kosong | Buka `HalamanValidasiPesanan`, scroll ke tombol "Kirim Pengajuan", tekan tombol tanpa isi field. | Pesan validasi tampil untuk nama, email, tanggal, dan catatan/alamat; data tidak dikirim. | Sesuai harapan; pesan validasi tampil (test lulus). | Lulus |
| TC-06 | F-05/F-06 Bukti foto lengkap lalu tandai selesai | `FotoService` tiruan mengembalikan foto valid | Pilih foto sebelum dan sesudah, lalu tekan "Tandai Selesai". | Tombol aktif setelah dua foto ada; snackbar selesai tampil; status "Pekerjaan Selesai"; slot terkunci. | Sesuai harapan; test lulus. | Lulus |
| TC-07 | Kondisi gagal fitur foto (pembatalan/izin ditolak/format salah) | `FotoService` tiruan: null/exception/pesan validasi | Jalankan test pembatalan, izin ditolak, dan validasi gagal. | Pembatalan menampilkan info (bukan error); izin ditolak/validasi gagal menampilkan pesan dan tombol Coba Lagi. | Sesuai harapan; test lulus. | Lulus |
| TC-08 | Integrasi status kembali ke daftar | Alur daftar -> detail -> tandai selesai | Jalankan skenario integrasi dan cek callback/state (berdasarkan kode + test terkait). | Status pesanan pada daftar diperbarui menjadi Selesai setelah aksi selesai. | Didukung oleh implementasi `_tandaiPesananSelesai` dan test integrasi/bukti pekerjaan; belum ada satu test end-to-end GUI baru khusus filter+form+selesai dalam satu run. | Lulus (parsial) |
| TC-09 | Filter status daftar | Daftar berisi beberapa status | Pilih chip filter status lalu kembali ke Semua. | Daftar hanya menampilkan status terpilih; filter kosong menampilkan pesan dan tombol "Tampilkan Semua". | Diverifikasi lewat code review/static analysis; belum dijalankan sebagai test widget otomatis baru. | Belum diuji otomatis |
| TC-10 | Build web candidate release | Flutter SDK terpasang | Jalankan `flutter build web`. | Build selesai tanpa error. | `√ Built build\web` (241.1s). | Lulus |
| TC-11 | Uji pada emulator/perangkat Android | Emulator Android/device + Android SDK siap | Jalankan `flutter run -d <android>` dan/atau `flutter build apk --release`. | Aplikasi terpasang dan alur utama dapat diuji. | Tidak dijalankan: `flutter devices` hanya menampilkan Windows/Chrome/Edge. | Belum diuji |

## 3. Bukti Pengujian

| ID test case | Nama berkas bukti | Informasi yang dibuktikan |
|:-------------|:------------------|:--------------------------|
| TC-01 s.d. TC-08 | `bukti-pengujian/flutter-test.txt` | Hasil `flutter test` (45 test lulus). |
| Semua | `bukti-pengujian/flutter-analyze.txt` | Hasil `flutter analyze` (no issues). |
| TC-10 | `bukti-pengujian/flutter-build-web.txt` | Hasil `flutter build web` berhasil. |

Simpan bukti di folder `bukti-pengujian/`. Bukti berupa log teks; tidak ada token/kata sandi/data pribadi.

## 4. Pemeriksaan Project

| Perintah atau pemeriksaan | Hasil aktual | Catatan |
|:--------------------------|:-------------|:--------|
| `flutter pub get` | Berhasil | Dependencies resolved. |
| `flutter analyze` | No issues found | Lihat `flutter-analyze.txt`. |
| `flutter test` (jika test tersedia) | 45 tests passed | Lihat `flutter-test.txt`. |
| Menjalankan alur utama | Build web berhasil; alur utama didukung test widget | Tidak ada uji manual GUI Android; web build sukses. |

## 5. Batasan Pengujian

- Tidak ada emulator/perangkat Android yang terdeteksi pada sesi ini, sehingga pengujian Android (run/build APK terpasang) belum dilakukan.
- Tidak ada pengujian manual GUI end-to-end pada browser yang direkam sebagai screenshot; bukti utama adalah test otomatis dan build web.
- API yang dipakai adalah API simulasi jsonplaceholder; perilaku backend produksi belum diuji.
- Kamera/galeri nyata pada perangkat fisik belum diuji; pengujian foto menggunakan `FotoService` tiruan.
- Data pengajuan/status baru hanya di state memori sesi (belum persistensi).

## 6. Catatan

Jangan mengisi hasil sebelum pengujian dijalankan. Jika test case belum dilakukan, tandai sebagai **belum diuji** dan masukkan ke daftar tindak lanjut.
