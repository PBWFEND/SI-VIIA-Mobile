# Tindak Lanjut

Daftar ini disusun berdasarkan hasil pengujian Tugas 15 dan pemeriksaan kode project.

| No. | Temuan dan bukti | Prioritas | Tindakan perbaikan | Status |
|:---:|:-----------------|:---------|:------------------|:------:|
| 1 | Belum ada pengujian pada emulator/perangkat Android; `flutter devices` hanya menampilkan Windows/Chrome/Edge. Bukti: `catatan-pengujian.md` (TC-11). | Tinggi | Siapkan Android SDK/emulator, jalankan `flutter run -d <android>` dan `flutter build apk --release`, lalu uji alur utama (daftar, form, bukti foto, tandai selesai). | Belum |
| 2 | Belum ada tangkapan layar GUI alur utama pada dokumen; bukti saat ini berupa log test/analyze/build. Bukti: `bukti-pengujian/`. | Sedang | Ambil screenshot alur utama (daftar, filter, form valid/invalid, bukti pekerjaan, selesai) pada Chrome/emulator dan simpan di `bukti-pengujian/`. | Belum |
| 3 | Pengajuan baru dan status selesai hanya tersimpan di state memori (hilang saat restart). Bukti: implementasi `lib/main.dart`. | Sedang | Jika dibutuhkan persistensi, simpan ke penyimpanan lokal atau backend; untuk scope saat ini catat sebagai batasan demo. | Belum |
| 4 | Filter status daftar belum memiliki test widget otomatis khusus. Bukti: TC-09. | Sedang | Tambah widget test untuk filter Semua/Menunggu/Dijadwalkan/Selesai dan kondisi filter kosong. | Belum |
| 5 | Form pengajuan belum mengirim ke backend nyata (hanya simulasi HTTPS + delay). Bukti: `lib/halaman-validasi-pesanan.dart`. | Rendah (sesuai scope tugas) | Integrasikan dengan API nyata saat backend tersedia; tetap pertahankan validasi client dan penanganan error. | Belum |
| 6 | Foto bukti pekerjaan belum diunggah ke server, hanya di memori sesi. Bukti: `lib/halaman-bukti-pekerjaan.dart`. | Rendah (sesuai scope tugas) | Tambah service upload dengan validasi ukuran/format dan penanganan error saat backend tersedia. | Belum |

## Prioritas sebelum UAS

- **Wajib dicek:** item 1 (uji Android) dan item 2 (bukti screenshot) karena memengaruhi kelengkapan bukti penilaian.
- **Perbaikan nilai tambah:** item 4 (test filter).
- **Batasan yang tetap dicatat:** item 3, 5, 6 jika belum masuk scope backend/persistensi.
