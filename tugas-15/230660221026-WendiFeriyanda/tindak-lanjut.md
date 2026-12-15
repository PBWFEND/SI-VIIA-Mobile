# Tindak Lanjut SI RAKUS Sebelum UAS

Daftar ini merangkum hal yang belum selesai atau perlu bukti tambahan. Prioritas ditentukan berdasarkan dampaknya terhadap fungsi utama dan kejelasan hasil project.

| No. | Temuan | Bukti/kondisi saat ini | Prioritas | Rencana tindakan | Status |
|---|---|---|---|---|---|
| 1 | Hasil submit POST belum ditampilkan sebagai bukti pada paket Tugas 15 | Screenshot yang tersedia menunjukkan form POST terbuka, tetapi belum menunjukkan respons setelah tombol Kirim ditekan | Sedang | Uji satu data buku contoh; simpan screenshot hasil dan pastikan server ID/hasil respons terlihat. | Perlu dilakukan/dilengkapi |
| 2 | Validasi input kosong belum memiliki hasil uji tertulis | Belum ada screenshot/log uji form dengan field wajib kosong | Sedang | Kirim form dengan field wajib kosong; catat pesan validasi dan pastikan request tidak terkirim jika memang diharapkan oleh implementasi. | Belum diuji |
| 3 | Kondisi jaringan/API gagal belum memiliki bukti | Pengujian API sukses tercatat; uji tanpa koneksi belum dicatat | Sedang | Matikan koneksi internet, buka/muat ulang katalog, catat pesan error dan tindakan coba lagi. | Belum diuji |
| 4 | Data POST pada service disimpan dalam cache sesi | Catatan implementasi sebelumnya menyebut data POST ditambahkan ke daftar/cache proses; data tersebut tidak dijamin bertahan setelah aplikasi dimulai ulang | Sedang | Untuk pengembangan berikutnya, gunakan penyimpanan persisten atau backend/database yang memang menyimpan data; jelaskan keterbatasan simulasi pada versi saat ini. | Diketahui; belum diperbaiki |
| 5 | Semua modul belum memiliki smoke test terpisah yang terdokumentasi pada APK Release | APK Release sudah berhasil dibuat dan dipasang; bukti pemindaian barcode dan modul lain belum dilabeli sebagai pengujian khusus build Release | Sedang | Setelah pemasangan Release, buka beranda, katalog, integrasi, dan pemindai; ambil screenshot tiap modul. | Perlu verifikasi tambahan |
| 6 | Dua info lint terkait nama file | Pemeriksaan `flutter analyze` sebelumnya tidak menemukan error, tetapi mencatat 2 info penamaan file | Rendah | Pertimbangkan penyesuaian nama file ke format snake_case pada perbaikan berikutnya dan perbarui seluruh import yang terkait. | Belum diperbaiki |
| 7 | Emulator Android sangat lambat pada laptop pengembang | AVD API 37 Google Play mengonsumsi sumber daya tinggi; log mencatat ANR/system_server restart pada percobaan sebelumnya | Rendah untuk fungsi aplikasi; batasan lingkungan | Gunakan HP Android fisik untuk pengujian, catat perangkat yang dipakai, dan jangan menyatakan emulator sebagai target uji akhir. | Ditangani dengan pengujian HP fisik |
| 8 | Data API bukan katalog dan transaksi perpustakaan sebenarnya | REST API dan JSONPlaceholder adalah sumber simulasi | Rendah untuk tugas latihan; batasan produk | Pertahankan label data simulasi; bila dikembangkan menjadi sistem nyata, rancang backend, database, autentikasi, dan integrasi resmi sesuai izin. | Batasan versi saat ini |

## Prioritas sebelum UAS

1. **Utama:** lengkapi bukti POST setelah submit, validasi input kosong, dan kondisi jaringan gagal.
2. **Berikutnya:** lakukan smoke test singkat pada APK Release yang terpasang di HP fisik dan simpan bukti tiap modul.
3. **Penyempurnaan:** rapikan dua info lint penamaan file bila masih relevan setelah pemeriksaan ulang.
4. **Pengembangan lanjutan:** pertimbangkan penyimpanan persisten/backend jika aplikasi dikembangkan melampaui tujuan latihan REST API simulasi.

Tidak ada perubahan kode yang diklaim telah dilakukan dalam dokumen ini. Tabel ini merupakan rencana tindak lanjut, bukan daftar perbaikan yang sudah selesai.
