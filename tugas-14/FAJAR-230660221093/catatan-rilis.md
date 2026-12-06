# Catatan Rilis

| Bagian | Isi |
|:-------|:----|
| Versi | `1.0.0-rc.1+1` (sesuai `pubspec.yaml`: `version: 1.0.0+1`, ditandai sebagai candidate release) |
| Tanggal build | 2026-12-07 |
| Target | Web (Chrome) — build berhasil. Windows desktop tersedia. Android emulator/device tidak terdeteksi pada sesi ini. |
| Fitur utama | (1) Daftar pesanan terintegrasi dari 3 endpoint (pelanggan/pesanan/progres) dengan status gabungan; (2) Form pengajuan dengan validasi + sanitasi + simulasi HTTPS; (3) Bukti pekerjaan foto sebelum/sesudah + tandai selesai; (4) Filter status dan pembaruan state daftar secara langsung. |
| Perbaikan pada versi ini | Integrasi form pengajuan ke daftar (hasil submit langsung tampil); FAB aksi utama "Buat Pengajuan"; filter status berbasis enum yang sama; state kosong filter; form responsif 2 kolom di layar lebar; target sentuh tombol submit 48px. |
| Batasan pengujian | API simulasi jsonplaceholder (data bukan data produksi Glazent.pro). Pengajuan baru & status selesai hanya tersimpan di state sesi. Foto hanya di memori, tidak diunggah. Tidak ada login/token nyata. Tidak diuji pada emulator Android/perangkat fisik Android pada sesi ini (tidak ada device Android terdeteksi). |
| Cara menjalankan | `flutter pub get` lalu `flutter run -d chrome` (web) atau `flutter run -d windows` (desktop). Untuk Android: jalankan emulator lalu `flutter run -d <device-id>`. |
| Versi Flutter dan Dart | Flutter 3.47.5 (stable, rev 6a19cca564) • Dart 3.13.4 • DevTools 2.60.0 |

## Hasil perintah verifikasi

| Perintah | Hasil |
|:---------|:------|
| `flutter pub get` | Berhasil (dependencies resolved) |
| `flutter analyze` | No issues found |
| `flutter test` | 45 tests passed (semua test yang ada) |
| `flutter build web` | Berhasil (`√ Built build\web`) |
| `flutter build apk --release` | Tidak dijalankan pada sesi ini (tidak ada Android device/emulator terdeteksi; `flutter devices` hanya menampilkan Windows/Chrome/Edge) |

## Bukti

- Log ringkas build web: `bukti-build/build-web-log.txt`
- Output `flutter devices`: tercatat di atas (Windows/Chrome/Edge saja).
