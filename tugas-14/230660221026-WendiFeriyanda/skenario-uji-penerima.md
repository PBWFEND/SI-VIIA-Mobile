# Skenario Uji Penerima SI RAKUS — Tugas 14

## 1. Informasi pengujian

- **Aplikasi:** SI RAKUS (Sistem Rak Kampus)
- **Platform pengujian fungsional:** HP Android fisik
- **Versi yang dibangun:** APK Debug dan APK Release
- **Kode uji barcode:** `DEMO-RAKUS-BOOK-001`
- **API katalog:** `https://api.restful-api.dev/objects` (simulasi)
- **API integrasi:** JSONPlaceholder (simulasi)

## 2. Skenario dan hasil pengujian

| ID | Skenario | Langkah ringkas | Hasil yang diharapkan | Hasil/status |
|---|---|---|---|---|
| UJ-01 | Membuka aplikasi | Jalankan SI RAKUS pada HP | Beranda tampil tanpa crash | Berhasil menurut konfirmasi pengujian pengguna |
| UJ-02 | Navigasi ke katalog | Tekan Buka Katalog | Halaman REST API tampil | Berhasil; tampilan tersedia pada bukti screenshot |
| UJ-03 | Mengambil katalog (GET) | Buka atau refresh katalog | Data latihan dari API tampil | Berhasil menurut hasil pengujian dan bukti tampilan katalog |
| UJ-04 | Mengirim buku (POST) | Isi formulir buku latihan lalu kirim | API menerima data dan respons ditampilkan | Fitur diuji; simpan screenshot respons POST bila dosen meminta bukti khusus |
| UJ-05 | Pencarian katalog | Cari berdasarkan judul, penulis, atau kode barcode | Daftar tersaring menurut kata kunci | Pengujian fitur dilaporkan berhasil; screenshot pencarian spesifik tidak terpisah dalam paket |
| UJ-06 | Membuka integrasi data | Tekan Buka Integrasi | Halaman data pengguna dan aktivitas tampil | Berhasil; screenshot menunjukkan 100 aktivitas simulasi tergabung |
| UJ-07 | Relasi data integrasi | Periksa nama pengguna dan post | Post terhubung ke pengguna melalui `userId` | Sesuai implementasi dan tampilan integrasi |
| UJ-08 | Membuka pemindai | Buka Pindai Barcode dan izinkan kamera | Halaman pemindai/kamera tampil | Berhasil pada HP fisik |
| UJ-09 | Memindai kode | Arahkan kamera ke QR/barcode berisi `DEMO-RAKUS-BOOK-001` | Kode terbaca dan ditampilkan | Berhasil; screenshot tanda centang dan kode tersedia |
| UJ-10 | Menggunakan hasil scan | Tekan Gunakan untuk Pencarian | Katalog dibuka dengan kode sebagai kata kunci awal | Alur scan ke pencarian dilaporkan berhasil |
| UJ-11 | Responsif beranda | Periksa lebar sekitar 400 px dan 900 px | Satu kolom pada layar sempit dan dua kolom pada layar lebar | Berhasil berdasarkan konfirmasi pengguna dan screenshot yang dibagikan |
| UJ-12 | Responsif katalog | Periksa halaman katalog pada layar sempit dan lebar | Kartu menyesuaikan lebar/kolom | Pengguna mengonfirmasi sudah diperiksa; angka viewport katalog tidak dicatat terpisah |
| UJ-13 | Analisis kode | Jalankan `flutter analyze` | Tidak ada error analisis | Tidak ada error; tersisa dua info lint penamaan file |
| UJ-14 | Unit/widget test | Jalankan `flutter test` | Seluruh tes lulus | 19 tes lulus |
| UJ-15 | Build Debug | Jalankan `flutter build apk --debug` | APK Debug terbentuk | Berhasil |
| UJ-16 | Build Release | Jalankan `flutter build apk --release` | APK Release terbentuk | Berhasil; ukuran yang ditampilkan 64,3 MB |
| UJ-17 | Instal APK Release | Pasang APK Release pada HP | Instalasi selesai | Berhasil menurut konfirmasi pengguna |
| UJ-18 | Pengujian pada HP fisik | Jalankan aplikasi dan periksa modul utama | Aplikasi dapat dibuka dan fitur utama berjalan | Pengujian aplikasi pada HP dilaporkan berhasil oleh pengguna |

## 3. Bukti visual

Folder `bukti-build/screenshot-hp/` berisi:

1. Pratinjau halaman pemindai barcode.
2. Halaman integrasi JSONPlaceholder dengan 100 aktivitas simulasi.
3. Halaman katalog REST API.
4. Formulir pengiriman buku melalui POST.
5. Tampilan katalog ketika belum ada data.
6. Beranda berisi tiga modul.
7. Beranda SI RAKUS.
8. Tampilan installer/keamanan HP yang menunjukkan aplikasi versi 1.0.0 (bukan sertifikasi keamanan).
9. Hasil pemindaian barcode yang menunjukkan kode `DEMO-RAKUS-BOOK-001` berhasil dibaca.

## 4. Catatan perangkat pengujian

Emulator Android sempat berhasil terhubung, tetapi performanya sangat lambat dan layanan sistem Android tidak stabil pada laptop dengan RAM sekitar 3,8 GB. Pengujian fungsional akhir dilakukan pada HP Android fisik. Karena itu, laporan ini tidak menyatakan bahwa seluruh skenario akhir dijalankan pada emulator.

## 5. Kesimpulan

Berdasarkan hasil build, bukti visual, dan konfirmasi pengujian pengguna, SI RAKUS berhasil dibangun menjadi APK Debug dan APK Release. APK Release berhasil dipasang pada HP Android. Pengujian fitur utama pada HP fisik dilaporkan berhasil, termasuk integrasi data simulasi dan pemindaian kode `DEMO-RAKUS-BOOK-001`. Data katalog dan integrasi tetap merupakan data simulasi, bukan data transaksi Libsys.
