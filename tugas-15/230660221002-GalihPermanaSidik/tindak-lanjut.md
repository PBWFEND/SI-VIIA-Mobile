# Tindak Lanjut

Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA

Temuan berasal dari `catatan-pengujian.md` (TC), `pemetaan-kebutuhan.md` (F dan NF), dan pemeriksaan kode. Urutan menurut dampak pada alur utama: Dina melapor, petugas memproses, Dina memantau. UAS dikumpulkan pada Pertemuan 16, jadi tindakan berprioritas tinggi harus selesai sebelum itu.

| No. | Temuan dan bukti | Prioritas | Tindakan perbaikan | Status |
|:---:|:-----------------|:---------|:------------------|:------:|
| 1 | Laporan baru dan status yang diubah hilang saat aplikasi ditutup, karena disimpan hanya di memori (F-01, F-03; `pemetaan-kebutuhan.md`) | Tinggi | Simpan daftar laporan lokal dan status ke penyimpanan perangkat (misalnya `shared_preferences` atau `sqflite`), dan muat kembali saat aplikasi dibuka. Tambahkan test repository untuk kasus tutup dan buka | Belum |
| 2 | F-04 (laporan serupa, prioritas Must) belum ada, sehingga laporan ganda belum tercegah | Tinggi | Sebelum kirim, cari laporan berstatus aktif dengan lokasi yang sama dari repository dan tampilkan dengan status tanpa nama pelapor (NF-03). Tambahkan test case dan tangkapan layar | Belum |
| 3 | Belum ada peran mahasiswa dan petugas. Daftar menampilkan semua laporan, dan siapa pun bisa mengubah status (F-01, F-05, F-06) | Sedang | Tambahkan pilihan peran sederhana di awal (tanpa login), lalu pisahkan "laporan saya" dan "laporan masuk". Ubah status hanya tampil pada peran petugas | Belum |
| 4 | F-06 meminta catatan penanganan, dan F-03 meminta status Ditolak. Keduanya belum ada | Sedang | Tambahkan field catatan pada `Laporan`, isian catatan di detail untuk petugas, dan nilai `ditolak` pada `StatusLaporan` beserta ikon dan warnanya | Belum |
| 5 | F-02 lulus pada uji manual (TC-10), tetapi `FotoService` belum punya tes otomatis dan hasil uji tidak punya tangkapan layar | Rendah | Tulis tes untuk jalur batal, ukuran terlalu besar, dan format tidak didukung, lalu ulangi TC-10 sekali dengan tangkapan layar | Belum |
| 6 | NF-01 dan NF-02 lulus menurut laporan (TC-14, TC-15), tetapi waktu dan jumlah langkah tidak dicatat. Jalur terpendek tepat 6 interaksi, tanpa ruang tambahan | Rendah | Ulangi dengan stopwatch dan satu orang selain penulis, catat angkanya di `catatan-pengujian.md`. Bila batas 6 langkah terlampaui, isi tanggal dengan nilai awal hari ini | Belum |
| 7 | F-07 (pencarian, Should) belum ada. Filter yang ada hanya menurut status | Sedang | Tambahkan kolom pencarian pada daftar yang menyaring menurut lokasi atau kata kunci judul, beserta test | Belum |
| 8 | Kategori hanya menjadi bagian judul, bukan field sendiri, sehingga F-09 tidak bisa dibuat | Rendah | Pisahkan `kategori` dan `lokasi` pada model `Laporan` bila F-09 dikerjakan | Belum |
| 9 | F-08 (batal laporan) dan F-09 (filter kategori) belum ada | Rendah | Kerjakan setelah temuan 1 sampai 7 bila waktu tersisa. F-10 tetap ditunda sesuai MoSCoW | Belum |
| 10 | TalkBack dan font terbesar lulus menurut laporan (TC-16), tetapi jenis perangkat tidak dicatat dan uji ponsel fisik belum jelas | Rendah | Catat perangkat dan versi Android yang dipakai, lalu ulangi di ponsel fisik bila ada | Belum |
| 11 | Batas 30 hari memakai `Duration(days: 30)` dan bisa bergeser sehari di zona waktu ber-DST. Email dengan karakter non-ASCII ditolak | Rendah | Hitung batas dengan tanggal kalender, dan putuskan apakah email internasional perlu didukung | Belum |
| 12 | Build APK pertama gagal karena Gradle tidak menemukan jalur berkas di folder `build` (`build-apk.txt`). Dugaan: jalur project di `Downloads` panjang atau terkunci proses lain | Rendah | Pindahkan project ke jalur pendek seperti `C:\dev\silapor` sebelum build berikutnya, dan catat apakah gagal berulang | Belum |
| 13 | Tombol "Buat Laporan" tidak membuka form karena tipe route tidak cocok (`catatan-pengujian.md`, bagian 6) | Tinggi | Ubah ke `MaterialPageRoute<Laporan>` di `lib/main.dart`. Alur form dijaga `integrasi_alur_test.dart` | Selesai |
| 14 | Ditemukan peringatan "tap() would not hit test" pada dua tes form (`test.txt`) | Rendah | Ganti target ketukan ke `DropdownButtonFormField` di `integrasi_alur_test.dart`. Jalankan ulang `flutter test` untuk memastikan peringatan hilang | Proses |
