# Jawaban Quiz Pertemuan 14

Integrasi Project dan Penyempurnaan UI/UX | Galih Permana Sidik | NIM 230660221002 | SI-VIIA

## Soal 1: Integrasi Fitur

Integrasi berarti satu data yang sama dilihat dari beberapa layar. Kalau setiap halaman punya model sendiri, tiap halaman mengartikan "laporan" dengan caranya sendiri, dan perbedaan kecil menjadi bug yang baru muncul setelah halaman-halaman itu disambungkan.

Di SiLapor, daftar awalnya memakai model dari API (`title`, `body`), sedangkan form memakai isian lepas (`kategori`, `lokasi`, `deskripsi`). Laporan yang Dina isi tidak punya bentuk yang bisa ditampilkan daftar, jadi tidak pernah muncul di sana. Risiko lainnya: nama field berbeda sehingga perlu konversi di banyak tempat, status ditulis sebagai teks di satu halaman dan sebagai nilai lain di halaman berikutnya, dan aturan validasi tertulis ganda lalu berselisih.

Solusi di project ini adalah satu definisi bersama di `lib/models/laporan.dart`: `Laporan` untuk daftar dan detail, `LaporanBaru` untuk isian form, dan `StatusLaporan` sebagai enum tunggal. Konversi dari `LaporanBaru` ke `Laporan` terjadi di satu tempat, yaitu repository.

## Soal 2: Sumber Data

Satu sumber data berarti ada satu tempat yang memegang data laporan, dan semua layar membaca dari tempat itu, bukan menyimpan salinan sendiri.

Pembagian tugasnya: service mengambil dan mengirim data ke luar (`SumberDataApi` yang memanggil REST API). Repository memegang keadaan data di dalam aplikasi dan memberi tahu pendengarnya saat data berubah (`LaporanRepository` yang turunan `ChangeNotifier`). Widget hanya menampilkan dan meneruskan aksi pengguna (`ListenableBuilder` pada daftar dan detail). Widget tidak memanggil API sendiri.

Akibat nyatanya terlihat di detail. Halaman itu dibuka lewat id, lalu membaca dari repository. Saat status diubah di detail, daftar di belakangnya ikut berubah, dan itu tetap benar walau pengguna kembali lewat tombol Kembali sistem. Kalau detail menerima objek lewat route, perubahan itu hanya terjadi pada salinannya.

## Soal 3: Tata Letak Responsif

`LayoutBuilder` lebih tepat ketika keputusan tata letak bergantung pada ruang yang tersedia untuk widget itu, bukan pada ukuran seluruh layar. `MediaQuery.sizeOf` menjawab "seberapa besar jendelanya", sedangkan `LayoutBuilder` menjawab "seberapa lebar ruang yang diberikan induk kepada saya". Dua angka itu bisa berbeda saat widget berada di dalam panel, kolom, atau jendela yang dibagi.

Contoh di halaman daftar: isi daftar berada di dalam `Expanded` di bawah baris filter. `_isiDaftar` memakai `LayoutBuilder` dan memilih dua kolom (`GridView`) bila lebar yang diterima minimal 720 px, selain itu satu kolom (`ListView`). Pada halaman detail, konten dibatasi 640 px dan diletakkan di tengah dengan `ConstrainedBox`, supaya baris teks tidak melebar di layar 900 atau 1200 px.

## Soal 4: Keadaan Antarmuka

Ketiga keadaan itu memberi tahu pengguna hal yang berbeda dan meminta tindakan yang berbeda. Memuat berarti "tunggu". Kosong berarti "belum ada data, ini normal, silakan mulai". Gagal berarti "ada masalah, coba lagi".

Kalau ketiganya memakai pesan yang sama, pengguna kehilangan pegangan. Bila gagal ditampilkan sebagai kosong, pengguna mengira laporannya memang tidak ada dan tidak mencoba lagi, padahal data hanya belum berhasil dimuat. Bila kosong ditampilkan sebagai gagal, pengguna menekan "Coba Lagi" berulang-ulang pada layar yang sebenarnya sehat. Bila memuat tidak dibedakan, layar tampak macet atau kosong selama permintaan berjalan.

Di SiLapor, daftar membedakan keempatnya: indikator berputar saat memuat, pesan "Belum ada laporan..." saat kosong, ikon awan tercoret dengan tombol "Coba Lagi" saat gagal, dan pesan khusus saat filter tidak punya hasil. Data kosong tidak diperlakukan sebagai error.

## Soal 5: Aksesibilitas

Tiga pemeriksaan dasar:

1. **Target sentuh.** Target praktis minimal 48 x 48 dp. Cara menerapkannya: tombol di tema diberi `minimumSize: Size(64, 48)`, dan komponen Material memakai ukuran bawaan yang sudah memenuhi syarat. Diperiksa dengan `androidTapTargetGuideline` pada widget test.
2. **Kontras teks.** Rasio minimal 4,5:1 untuk teks biasa dan 3:1 untuk teks besar. Cara menerapkannya: warna diambil dari pasangan `ColorScheme` (misalnya `onTertiaryContainer` di atas `tertiaryContainer`), bukan memilih warna per widget. Diperiksa dengan `textContrastGuideline`.
3. **Label dan tidak bergantung pada warna.** Setiap kontrol harus punya nama yang terbaca pembaca layar, dan makna tidak boleh hanya lewat warna. Cara menerapkannya: tombol ikon diberi `tooltip`, dan status memakai ikon plus teks, bukan hanya warna chip. Diperiksa dengan `labeledTapTargetGuideline`, lalu dicoba langsung dengan TalkBack.

Pemeriksaan otomatis menangkap pelanggaran yang bisa diukur, tetapi tidak menggantikan uji pembaca layar dan ukuran font terbesar di perangkat.

## Soal 6: Candidate Release

Komponen catatan rilis: versi dan tanggal build, target platform, fitur utama, perbaikan pada versi itu, batasan pengujian dan masalah yang masih diketahui, cara menjalankan atau memasang, serta versi lingkungan (Flutter dan Dart) beserta hasil pemeriksaan (analyze, test, build). Di project ini versinya `1.0.0-rc.1`.

Tanda `rc` berarti "calon final": kodenya dianggap lengkap, dan versi ini akan menjadi final bila tidak ditemukan masalah serius. Versi itu perlu dicatat supaya jelas apa yang diuji dan dapat ditelusuri bila masalah muncul. Versi itu perlu diuji pihak lain karena penulis membawa asumsinya sendiri: ia tahu urutan tombol yang benar dan tanpa sadar menghindari jalur yang rapuh. Penguji baru mengambil jalur yang tidak terpikir oleh penulis.

Contohnya ada di project ini. Tombol "Buat Laporan" awalnya tidak membuka form karena tipe route tidak cocok dengan `pushNamed<Laporan>`. Masalah itu baru kelihatan saat aplikasi benar-benar dijalankan, dan ditulis di catatan rilis sebagai perbaikan.
