# Skenario Uji Penerima

Skenario ini dijalankan pada hasil build. Kolom hasil aktual hanya diisi dari apa yang dilaporkan penguji atau terbukti di `bukti-build/`. Langkah yang hasilnya belum terbukti ditandai Sebagian atau Belum diuji, bukan dianggap berhasil.

Perangkat: Chrome (localhost) dan emulator Android Pixel 6, API 33 (APK rilis) | Tanggal: 7 sampai 8 Desember 2026

| Langkah | Tindakan | Hasil yang diharapkan | Hasil aktual | Status |
|:--------|:---------|:----------------------|:-------------|:------:|
| 1 | Buka aplikasi | Muncul indikator memuat, lalu daftar laporan dengan chip filter "Semua (10)" dan status tiap laporan | Daftar tampil dengan "Semua (10)", chip filter berisi jumlah, dan tiap kartu memuat chip status berikon. Terlihat di Chrome dan di emulator Android. Indikator memuat tidak difoto | Berhasil |
| 2 | Tekan filter "Selesai" | Hanya laporan berstatus Selesai yang tampil. Jumlah di chip tidak berubah | Penulis melaporkan filter berjalan sesuai harapan. Perilakunya juga diuji otomatis (tes "filter hanya menyaring tampilan, data tidak berubah") | Berhasil |
| 3 | Tekan tombol "Buat Laporan" lalu tekan "Kirim laporan" tanpa mengisi apa pun | Pesan wajib muncul pada lokasi, kategori, tanggal, dan deskripsi. Laporan tidak terkirim | Form terbuka. Pesan "Lokasi wajib diisi.", "Kategori wajib dipilih.", "Tanggal kejadian wajib dipilih.", dan "Deskripsi wajib diisi." muncul. Email dan foto tidak diberi pesan karena opsional | Berhasil |
| 4 | Isi form lengkap (lokasi, kategori AC, tanggal hari ini, deskripsi), lalu kirim | Kembali ke daftar, muncul pesan "Laporan berhasil dikirim.", dan laporan baru ada di urutan paling atas berstatus Menunggu | Penulis melaporkan pengiriman berhasil sesuai harapan. Alurnya juga diuji otomatis (tes "form menambah laporan baru ke daftar") | Berhasil |
| 5 | Buka satu laporan dan ubah status | Chip status di detail berubah | Penulis melaporkan status berubah di halaman detail sesuai harapan. | Berhasil |
| 6 | Kembali ke daftar | Status laporan di daftar ikut berubah, jumlah pada chip filter berubah | Penulis melaporkan status dan jumlah pada chip ikut berubah sesuai harapan. Alurnya juga diuji otomatis (tes "ubah status di detail langsung terlihat di daftar") | Berhasil |
| 7 | Tarik daftar ke bawah untuk memuat ulang | Laporan baru dan status yang diubah tetap ada | Penulis melaporkan laporan baru dan status tetap ada setelah dimuat ulang. Penggabungan data lokal juga diuji otomatis di `repository_test.dart` | Berhasil |
| 8 | Matikan internet, buka ulang aplikasi | Pesan gagal terhubung pada daftar dan tombol "Coba Lagi". Setelah koneksi hidup, "Coba Lagi" memuat daftar | Daftar menampilkan pesan "Tidak dapat terhubung ke server. Periksa koneksi internet Anda." dan tombol "Coba Lagi". Penulis melaporkan setelah koneksi hidup, "Coba Lagi" memuat daftar. Perilaku ini juga diuji otomatis (tes "error menampilkan pesan dan Coba Lagi memuat ulang") | Berhasil |
| 9 | Matikan internet, isi form lengkap, lalu tekan "Kirim laporan" | Muncul pesan "Laporan belum terkirim. ..." dan isian form tidak dikosongkan, tombol kembali ke "Kirim laporan" | Pesan "Laporan belum terkirim. Tidak dapat terhubung ke server. Periksa koneksi internet Anda." tampil. Lokasi "Gedung B2", kategori Keran, tanggal 07/12/2026, dan deskripsi tetap terisi | Berhasil |

Status yang dipakai: Berhasil, Gagal, Sebagian, atau Belum diuji.
