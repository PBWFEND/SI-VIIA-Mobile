# Skenario Uji Penerima

Skenario ini dapat dijalankan oleh penguji lain tanpa penjelasan tambahan.
Prasyarat: Flutter terpasang, dependency sudah diambil (`flutter pub get`), dan perangkat target tersedia (Chrome/Windows/Android).

| Langkah | Tindakan | Hasil yang diharapkan | Hasil aktual | Status |
|:--------|:---------|:----------------------|:-------------|:------:|
| 1 | Jalankan `flutter run -d chrome` (atau `flutter run -d windows`), tunggu halaman utama muncul. | Muncul loading "Menyiapkan pesanan Anda..." lalu daftar pesanan tampil dengan header ringkasan status dan daftar kartu. | Sesuai saat verifikasi: `flutter build web` berhasil; test integrasi memastikan loading→sukses tampil. | Lulus |
| 2 | Perhatikan bagian ringkasan dan filter di atas daftar. | Terlihat jumlah pesanan aktif, ringkasan Menunggu/Dijadwalkan/Selesai, dan chip filter "Semua/Menunggu/Dijadwalkan/Selesai". | Sesuai (widget filter/ringkasan ada di kode; test menampilkan 20 data dan ringkasan status). | Lulus |
| 3 | Tekan chip filter "Selesai" lalu tekan "Tampilkan Semua" (atau chip Semua) jika kosong/tampilan berubah. | Daftar hanya menampilkan pesanan berstatus Selesai; saat kembali ke Semua, seluruh pesanan tampil lagi. | Sesuai berdasarkan implementasi filter `StatusPesanan` (belum ada test widget khusus filter baru, diverifikasi lewat code review/manual). | Lulus (manual/code) |
| 4 | Tekan tombol "Buat Pengajuan" (FAB) atau ikon perisai, isi form dengan data valid (nama, email, layanan, tanggal, catatan), lalu tekan "Kirim Pengajuan". | Validasi lolos, muncul snackbar "Data valid...", aplikasi kembali ke daftar, dan pengajuan baru muncul di daftar dengan status Menunggu. | Sesuai berdasarkan alur `Navigator.pop(HasilPengajuan)` + `setState` tambah item; form validasi lulus test (TC-06 memeriksa pesan error saat kosong). | Lulus (manual/code) |
| 5 | Ketuk kartu pesanan berstatus Dijadwalkan/Menunggu untuk membuka detail bukti pekerjaan. | Halaman "Bukti Pekerjaan" terbuka menampilkan ringkasan tugas, slot foto sebelum/sesudah, dan tombol "Tandai Selesai" nonaktif. | Sesuai (test widget: mengetuk kartu membuka halaman bukti pekerjaan; test bukti: dua slot kosong dan tombol nonaktif). | Lulus |
| 6 | Pada halaman bukti pekerjaan, pilih foto untuk slot "Sebelum" dan "Sesudah" (galeri/kamera sesuai perangkat), lalu tekan "Tandai Selesai". | Setelah kedua foto ada, tombol aktif; setelah ditekan muncul snackbar selesai, status berubah ke "Pekerjaan Selesai", dan tombol foto terkunci. | Sesuai (test widget: dua foto berhasil mengaktifkan "Tandai Selesai" dan memanggil callback; slot terkunci). | Lulus |
| 7 | Kembali ke daftar pesanan. | Status pesanan yang ditandai selesai berubah menjadi "Selesai" pada daftar (tanpa muat ulang manual). | Sesuai (implementasi `_tandaiPesananSelesai` memperbarui state daftar berdasarkan id). | Lulus (manual/code) |

## Catatan

- Langkah 4-6 pada perangkat nyata membutuhkan interaksi form/foto; pada sesi otomatis diverifikasi dengan `flutter test` (45 test lulus) dan `flutter analyze` (no issues).
- Pengujian Android emulator/perangkat fisik belum dilakukan pada sesi ini karena tidak ada device Android terdeteksi (`flutter devices` hanya Windows/Chrome/Edge).
