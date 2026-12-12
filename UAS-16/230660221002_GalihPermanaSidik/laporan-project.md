# SiLapor Kampus: Aplikasi Pelaporan Kerusakan Fasilitas Kampus

Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA | Mata kuliah Pemrograman Aplikasi Bergerak | Versi 1.0.0

## 1. Judul

**SiLapor Kampus: aplikasi pelaporan kerusakan fasilitas kampus dan pemantauan statusnya.**

## 2. Pendahuluan

Kerusakan fasilitas kampus seperti proyektor, AC, keran, dan kursi selama ini dilaporkan lewat pesan berantai atau lisan. Laporan mudah terlewat, sering ganda karena banyak orang melaporkan hal yang sama, dan pelapor tidak tahu apakah laporannya sudah ditangani. Project ini ditujukan bagi mahasiswa pelapor (persona Dina) dan petugas sarana dan prasarana (persona Pak Asep). Aplikasi membantu Dina mengirim laporan dengan isian yang jelas dan memantau statusnya, serta membantu Pak Asep melihat laporan masuk dan mengubah statusnya.

Tujuan project bukan menghasilkan sistem yang lengkap, melainkan aplikasi Flutter yang alur utamanya berjalan dari ujung ke ujung (daftar, buat, detail, ubah status) dan dapat dibuktikan lewat pengujian. Sampai versi ini, tujuan itu tercapai sebagian: alur untuk pelapor berjalan, sedangkan pemisahan peran, pencegahan laporan ganda, dan penyimpanan permanen belum ada.

## 3. Metodologi

### 3.1 Kebutuhan

Kebutuhan berasal dari dokumen kebutuhan Tugas 4 (`dokumen-kebutuhan.md`) yang disusun dari dua persona dan alur pelaporan. Prioritas memakai MoSCoW.

| Prioritas | Kebutuhan |
|:----------|:----------|
| Must | F-01 membuat laporan, F-03 melihat status, F-04 melihat laporan serupa sebelum kirim, F-05 daftar laporan masuk, F-06 mengubah status dengan catatan |
| Should | F-02 melampirkan satu foto, F-07 mencari laporan |
| Could | F-08 membatalkan laporan Menunggu, F-09 menyaring menurut kategori |
| Won't | F-10 pemberitahuan perubahan status |
| Nonfungsional | NF-01 maksimal 6 langkah membuat laporan, NF-02 daftar tampil kurang dari 3 detik, NF-03 nama pelapor tidak terlihat pada laporan serupa milik orang lain |

### 3.2 Rancangan dan keputusan teknis

### Arsitektur

Diagram ini mencerminkan kode di `lib/`. Tidak ada penyimpanan lokal permanen pada versi ini, jadi tidak digambar.

```mermaid
flowchart TB
    UI[HalamanDaftar, HalamanDetail, HalamanForm] -->|membaca dan mendengarkan| REPO[LaporanRepository]
    UI -->|aksi: tambah, ubah status, muat| REPO
    FORM[HalamanForm] --> FOTO[BagianFoto dan FotoService]
    FORM --> VAL[ValidatorLaporan]
    REPO --> SUMBER[SumberDataApi]
    SUMBER --> API[(JSONPlaceholder via HTTPS)]
```

| Lapisan | Berkas | Tugas |
|:--------|:-------|:------|
| Halaman dan widget | `lib/ui/` | Menampilkan data dan meneruskan aksi pengguna |
| Repository (state bersama) | `lib/data/laporan_repository.dart` | Memegang daftar laporan, status lokal, dan laporan baru. Memberi tahu halaman lewat `ChangeNotifier` |
| Service | `lib/services/sumber_data.dart`, `foto_service.dart` | Memanggil API dan memilih foto. Pesan kesalahan untuk pengguna ditulis di sini |
| Model | `lib/models/laporan.dart` | `Laporan`, `LaporanBaru`, `StatusLaporan` |
| Validasi | `lib/validators/validator_laporan.dart` | Aturan isian form, murni dan mudah diuji |

#### Keputusan 1: satu repository sebagai sumber data bersama

- **Kebutuhan:** status yang diubah petugas harus sama dengan status yang dilihat pelapor (F-03, F-06), dan laporan baru harus muncul di daftar (F-01).
- **Keputusan:** daftar, detail, dan form membaca dan menulis lewat satu `LaporanRepository` berbasis `ChangeNotifier`. Detail dibuka lewat `id`, bukan lewat objek laporan.
- **Alasan:** objek yang dikirim lewat route hanya menyalin data, sehingga perubahan status di detail tidak sampai ke daftar saat pengguna kembali dengan tombol Kembali sistem. Dengan id dan repository, daftar mendengarkan sumber yang sama.
- **Konsekuensi:** konsistensi antar layar terjamin dan mudah diuji (`repository_test.dart`, `integrasi_alur_test.dart`). Harganya, repository menyimpan status dan laporan baru di memori, sehingga semuanya hilang saat aplikasi ditutup.

#### Keputusan 2: REST API simulasi lewat JSONPlaceholder

- **Kebutuhan:** daftar laporan harus berasal dari layanan, bukan data tertulis di kode (F-05).
- **Keputusan:** memakai JSONPlaceholder (`/posts` dan `/users`) dan menggabungkannya lewat `userId`. Status disimulasikan dari id laporan. Pengiriman laporan memakai `POST /posts`.
- **Alasan:** belum ada backend milik project, dan layanan ini cukup untuk mendemonstrasikan pemanggilan API, penanganan loading, kosong, dan gagal.
- **Konsekuensi:** aplikasi bergantung pada jaringan dan menampilkan pesan gagal bila tidak ada koneksi. Server tidak menyimpan data (POST selalu membalas id 101), sehingga id laporan baru dibuat lokal. Status pada data dari API bukan data asli.

#### Keputusan 3: service dipisah dari widget lewat kontrak `SumberData`

- **Kebutuhan:** alur utama dan kondisi gagal harus bisa diuji berulang tanpa bergantung pada internet.
- **Keputusan:** halaman tidak memanggil API. `LaporanRepository` menerima `SumberData`, dan tes memakai `SumberDataPalsu`.
- **Alasan:** tes tidak gagal karena koneksi dan kondisi gagal bisa dipancing dengan satu baris (`gagal = true`).
- **Konsekuensi:** ada satu lapisan tambahan yang harus dipahami. Tes otomatis tidak membuktikan perilaku jaringan asli, jadi kondisi tanpa internet tetap diuji manual (TC-07, TC-08).

#### Keputusan 4: aturan validasi dipisah sebagai fungsi murni

- **Kebutuhan:** form harus menolak isian tidak wajar (F-01) dan aturan itu harus terbukti benar.
- **Keputusan:** enam validator di `ValidatorLaporan` tanpa ketergantungan pada widget.
- **Alasan:** fungsi murni diuji langsung dengan 28 tes, termasuk batas nilai dan regresi bug email (BUG-01).
- **Konsekuensi:** aturan satu tempat dan konsisten. Aturan tertentu bersifat ketat, misalnya email dengan karakter non-ASCII ditolak, dan batas 30 hari ke belakang dihitung dengan `Duration(days: 30)` yang bisa bergeser sehari di zona waktu ber-DST.

### 3.3 Implementasi

Project dibangun bertahap dari Tugas 4 sampai Tugas 14. Pada versi ini, daftar laporan diambil dari JSONPlaceholder (`/posts` dan `/users`, digabung lewat `userId`) dan ditampilkan dengan status berikon. Form membuat laporan memvalidasi lokasi, kategori, tanggal, deskripsi, dan email opsional lewat `ValidatorLaporan`, mengirim lewat `POST /posts`, lalu menambahkan hasilnya ke repository. Foto dipilih lewat `image_picker` dan ditampilkan sebagai pratinjau dan di detail. Detail dibuka lewat id dan memungkinkan perubahan status yang langsung terlihat di daftar. Tata letak berubah menjadi dua kolom mulai lebar 720 px. Kondisi memuat, kosong, dan gagal punya tampilan sendiri.

Pertemuan 15 dan 16 tidak menambah fitur. Perubahan kode sejak candidate release 1.0.0-rc.1 hanya nomor versi.

## 4. Hasil

### Pemetaan kebutuhan ke implementasi

Status memakai arti: selesai berarti perilaku yang diminta sudah ada dan teruji, sebagian berarti ada tetapi tidak lengkap, belum berarti tidak ada di kode.

| Kebutuhan | Prioritas | Fitur atau halaman | Status | Alasan atau catatan |
|:----------|:----------|:-------------------|:-------|:--------------------|
| F-01 Membuat laporan (lokasi, kategori, deskripsi) | Must | `halaman_form.dart`, `ValidatorLaporan`, `LaporanRepository.tambah` | Sebagian | Form, validasi, dan tampil di daftar dengan status Menunggu sudah berjalan (TC-02, TC-04). Yang belum: laporan hilang saat aplikasi ditutup karena JSONPlaceholder tidak menyimpan data, dan daftar menampilkan semua laporan, bukan hanya "laporan saya" karena belum ada login |
| F-02 Melampirkan satu foto | Should | `bagian_foto.dart`, `foto_service.dart`, `halaman_detail.dart` | Selesai | Pilihan kamera dan galeri, pratinjau, hapus, dan tampilan foto di detail sudah dibuat. Bagian foto kosong teruji dengan bukti (TC-09), sedangkan pengambilan foto nyata dan tampil di detail dilaporkan lulus tanpa tangkapan layar (TC-10). Foto tidak dikirim ke server
| F-03 Melihat status laporan | Must | `ChipStatus` pada daftar dan detail, filter status | Sebagian | Tiga status (Menunggu, Diproses, Selesai) tampil dan berubah konsisten di semua layar (TC-03, TC-05). Status Ditolak belum ada |
| F-04 Melihat laporan serupa sebelum kirim | Must | Belum ada | Belum | Tidak ada halaman atau logika pencarian laporan serupa. Tertulis di bagian 5 laporan ini sebagai prioritas tinggi karena kebutuhan Must |
| F-05 Daftar laporan masuk untuk petugas | Must | `halaman_daftar.dart` | Sebagian | Daftar dari API tampil (TC-01). Belum ada halaman atau peran petugas terpisah, dan urutan terbaru hanya berlaku untuk laporan baru yang dibuat di aplikasi, sedangkan data dari API tampil menurut urutan server |
| F-06 Mengubah status beserta catatan penanganan | Must | `halaman_detail.dart` (ubah status simulasi petugas), `LaporanRepository.ubahStatus` | Sebagian | Ubah status berjalan dan langsung terlihat di daftar (TC-05). Catatan penanganan belum ada, dan siapa pun bisa mengubah status karena belum ada peran |
| F-07 Mencari laporan | Should | Belum ada | Belum | Yang ada hanya filter status, itu bukan pencarian lokasi atau kata kunci |
| F-08 Membatalkan laporan Menunggu | Could | Belum ada | Belum | Tidak ada tombol batal pada detail |
| F-09 Menyaring laporan menurut kategori | Could | Belum ada | Belum | Filter yang ada berdasarkan status. Kategori saat ini hanya menjadi bagian judul ("AC di Ruang 6A"), belum menjadi field sendiri pada `Laporan` |
| F-10 Pemberitahuan perubahan status | Won't | Belum direncanakan | Belum | Sengaja ditunda sesuai prioritas MoSCoW pada dokumen kebutuhan |

Ringkasan: 1 kebutuhan selesai (F-02), 4 sebagian (F-01, F-03, F-05, F-06), 5 belum (F-04, F-07, F-08, F-09, F-10). Dari lima kebutuhan Must, empat sebagian dan satu belum ada.

Kebutuhan nonfungsional:

| Kebutuhan | Kriteria | Status | Catatan |
|:----------|:---------|:-------|:--------|
| NF-01 Kegunaan | Maksimal 6 langkah dari halaman utama sampai konfirmasi | Terpenuhi (laporan penulis, TC-15) | Jalur terpendek tanpa foto: Buat Laporan, lokasi, kategori, tanggal, deskripsi, Kirim. Itu tepat 6 interaksi, jadi batas tidak punya ruang tambahan. Jumlah langkah tiap percobaan dan identitas penguji tidak dicatat |
| NF-02 Kinerja | Daftar tampil kurang dari 3 detik | Terpenuhi (laporan penulis, TC-14) | Daftar tampil dari API di bawah 3 detik menurut laporan penulis. Waktu tiap percobaan dan jenis jaringan tidak dicatat, jadi angkanya tidak bisa diperiksa ulang |
| NF-03 Keamanan | Nama pelapor tidak terlihat pada laporan serupa milik orang lain | Tidak berlaku | Tergantung F-04 yang belum ada. Terkait keamanan, email kontak dan foto tidak dikirim ke server, dan seluruh sambungan memakai HTTPS (diperiksa tes `keamanan_test.dart`) |

### Implementasi fitur

Fitur yang berjalan menutup alur Dina: melihat laporan, memfilter, membuat laporan dengan validasi dan foto, membuka detail, dan melihat status berubah. Alur Pak Asep hanya berupa simulasi: pilihan ubah status ada di halaman detail yang sama, tanpa peran. Itu sebabnya F-05 dan F-06 saya tandai sebagian, meskipun layarnya ada. Keputusan menilai ketat ini sengaja dibuat, supaya angka "selesai" tidak lebih besar dari yang bisa saya buktikan.

### Hasil pengujian

Pengujian meliputi 16 test case dan pemeriksaan project. Bukti ada di folder `bukti-pengujian/`, dan rincian lengkap (prasyarat, data uji, rincian 77 tes otomatis) di `bukti-pengujian/catatan-pengujian.md`.

| ID | Kebutuhan atau fitur | Prasyarat dan data uji | Langkah pengujian | Hasil yang diharapkan | Hasil aktual | Status |
|:---|:--------------------|:----------------------|:-----------------|:---------------------|:-------------|:------:|
| TC-01 | F-05 daftar laporan | Internet hidup. Data dari API (10 laporan) | Buka aplikasi | Indikator memuat, lalu daftar dengan chip "Semua (10)" dan status tiap kartu | Daftar tampil dengan "Semua (10)", Menunggu (4), Diproses (4), Selesai (2). Kartu memuat chip status berikon. Terlihat di Chrome dan emulator | Lulus |
| TC-02 | F-01 validasi form | Form kosong | Buka Buat Laporan, tekan Kirim laporan tanpa mengisi | Pesan wajib pada lokasi, kategori, tanggal, deskripsi. Laporan tidak terkirim | Keempat pesan wajib muncul. Email dan foto tidak diberi pesan karena opsional | Lulus |
| TC-03 | F-03 filter status | Daftar terisi | Tekan chip Selesai, lalu Semua | Hanya laporan Selesai tampil. Angka pada chip tidak berubah | Dilaporkan penulis: sesuai harapan | Lulus |
| TC-04 | F-01 kirim laporan | Internet hidup. Lokasi "Ruang 6A", kategori AC, tanggal hari ini, deskripsi "AC ruang 6A bocor" | Isi form lengkap, tekan Kirim laporan | Kembali ke daftar, pesan "Laporan berhasil dikirim.", laporan baru di urutan teratas berstatus Menunggu | Dilaporkan penulis: sesuai harapan | Lulus |
| TC-05 | F-06 dan F-03 ubah status | Ada laporan baru dari TC-04 | Buka laporan, pilih Diproses, kembali ke daftar | Status di detail berubah. Di daftar, status dan jumlah pada chip ikut berubah | Dilaporkan penulis: sesuai harapan. Halaman detail ada pada bukti | Lulus |
| TC-06 | F-01 dan F-03 data lokal bertahan | Laporan baru dan status yang diubah dari TC-04 dan TC-05 | Tarik daftar ke bawah (di Android) | Laporan baru dan status tetap ada setelah dimuat ulang | Dilaporkan penulis: sesuai harapan | Lulus |
| TC-07 | Kondisi gagal: daftar | Internet dimatikan, aplikasi dibuka | Buka aplikasi tanpa internet | Pesan gagal terhubung dan tombol Coba Lagi. Setelah internet hidup, Coba Lagi memuat daftar | Muncul ikon awan tercoret, pesan "Tidak dapat terhubung ke server. Periksa koneksi internet Anda.", dan tombol Coba Lagi. Pemuatan ulang setelah internet hidup dilaporkan penulis berhasil | Lulus |
| TC-08 | Kondisi gagal: kirim | Internet dimatikan. Form terisi lengkap | Tekan Kirim laporan | Pesan "Laporan belum terkirim. ...", isian tidak dikosongkan, tombol kembali ke "Kirim laporan" | Pesan "Laporan belum terkirim. Tidak dapat terhubung ke server. Periksa koneksi internet Anda." tampil. Lokasi, kategori, tanggal, dan deskripsi tetap terisi | Lulus |
| TC-09 | F-02 bagian foto | Form kosong | Buka Buat Laporan | Bagian foto menampilkan "Belum ada foto..." dan tombol Kamera dan Galeri | Teks dan kedua tombol tampil | Lulus |
| TC-10 | F-02 foto nyata | Emulator atau perangkat dengan kamera dan galeri | Pilih foto dari kamera dan galeri, periksa pratinjau, hapus, batalkan pemilihan, lalu kirim laporan dan buka detail | Pratinjau tampil di form, batal bukan error, foto tampil di detail | Dilaporkan penulis: sesuai harapan pada semua langkah. Tidak ada tangkapan layar | Lulus |
| TC-11 | F-01 validasi email | Form terisi | Isi email "dina@kampus", kirim | Pesan "Format email tidak valid." | Lulus pada tes otomatis (`widget_form_test.dart`, `regresi_email_test.dart`, 12 tes). Tidak diulang manual | Lulus |
| TC-12 | Tata letak responsif | Daftar terisi | Buka pada lebar sekitar 400 dan 900 px | 400: satu kolom, judul panjang dipotong. 900: dua kolom | Sesuai pada tangkapan layar. Tes otomatis tanpa overflow pada lebar 360, 400, 900, 1200 dan form pada 360 x 640 juga lulus | Lulus |
| TC-13 | Aksesibilitas dasar | Daftar, detail, form pada lebar 400 dp | Jalankan `flutter test test/aksesibilitas_test.dart` | Target sentuh 48 dp, label target sentuh, dan kontras teks memenuhi pedoman Flutter | 3 tes lulus (daftar, detail, form) | Lulus |
| TC-14 | NF-02 waktu tampil daftar | Aplikasi ditutup penuh lalu dibuka, lima percobaan | Ukur waktu dari membuka aplikasi sampai daftar tampil | Kurang dari 3 detik | Dilaporkan penulis: semua percobaan di bawah 3 detik. Waktu tiap percobaan dan jenis jaringan tidak dicatat | Lulus |
| TC-15 | NF-01 jumlah langkah membuat laporan | Penguji mengerjakan tugas membuat laporan tanpa bantuan | Hitung langkah dari halaman utama sampai konfirmasi | Maksimal 6 langkah | Dilaporkan penulis: sesuai harapan. Jumlah langkah tiap percobaan dan identitas penguji tidak dicatat. Jalur terpendek tanpa foto tepat 6 langkah | Lulus |
| TC-16 | Aksesibilitas manual | TalkBack aktif, lalu ukuran font terbesar | Jelajahi daftar, form, dan detail dengan TalkBack, lalu buka ketiganya pada font terbesar | Nama kontrol terbaca, tidak ada teks terpotong | Dilaporkan penulis: sesuai harapan. Jenis perangkat yang dipakai tidak dicatat. Tidak ada tangkapan layar | Lulus |

Ringkasan: 16 lulus, 0 gagal. TC-01 sampai TC-09 punya bukti (tangkapan layar, keluaran terminal, atau tes otomatis) atau dijaga tes otomatis. TC-10, TC-14, TC-15, dan TC-16 berdasar laporan saya tanpa angka dan tangkapan layar, jadi bobot buktinya lebih lemah.

Pemeriksaan project (dijalankan pada 1.0.0-rc.1, kode sama dengan 1.0.0):

| Perintah | Hasil | Bukti |
|:---------|:------|:------|
| `flutter analyze` | No issues found! | `analyze.txt` |
| `flutter test` | 77 tes lulus | `test.txt` |
| `flutter test test/aksesibilitas_test.dart` | 3 tes lulus | `aksesibilitas.txt` |
| `flutter build web --release` | Berhasil | `build-web.txt` |
| `flutter build apk --release` | Berhasil, 49,5 MB. Percobaan pertama gagal, ulang otomatis berhasil | `build-apk.txt` |

## 5. Pembahasan

**Bug route form (ditemukan saat uji manual).** Pada kandidat rilis, tombol "Buat Laporan" tidak membuka form. Hasil aktual tidak sesuai harapan, dan `flutter analyze` tidak melaporkan apa pun, karena penyebabnya tipe route `MaterialPageRoute<Object?>` tidak cocok dengan `pushNamed<Laporan>`, yaitu kesalahan saat dijalankan, bukan saat dikompilasi. Perbaikannya satu baris menjadi `MaterialPageRoute<Laporan>`. Kini alur membuka form dan menambah laporan dijaga `integrasi_alur_test.dart`. Pelajaran yang saya ambil: analisis statis bersih tidak berarti alur berjalan, dan alur utama perlu tes yang benar-benar menekan tombolnya.

**Validasi email (BUG-01 dari Tugas 13).** Regresi email dijaga 12 tes. Harga yang dibayar adalah aturan yang ketat: email dengan karakter non-ASCII ditolak. Saya menerima konsekuensi ini untuk versi ini dan mencatatnya sebagai batasan.

**TC-10, TC-14, TC-15, TC-16.** Hasil aktual sesuai harapan menurut laporan saya, tetapi saya tidak mencatat waktu tiap percobaan, jumlah langkah, jenis perangkat, ataupun menyimpan tangkapan layar. Artinya klaim NF-01 dan NF-02 tidak bisa diperiksa ulang oleh orang lain. Khusus NF-01, jalur terpendek tepat 6 interaksi, jadi tanpa ruang tambahan: satu isian ekstra saja akan melampaui batas.

**Peringatan tap pada tes form.** `test.txt` memuat dua peringatan "tap() would not hit test". Tes tetap lulus. Target ketukan di `integrasi_alur_test.dart` sudah saya ganti ke `DropdownButtonFormField`, tetapi keluaran tes ulang belum saya catat, jadi `test.txt` di bukti masih versi lama.

**Build APK.** Percobaan pertama gagal karena Gradle tidak menemukan berkas di folder `build`. Flutter mengulang otomatis dan berhasil. Dugaan saya jalur project di `Downloads` terlalu panjang, tetapi penyebab pastinya tidak saya pastikan.

### Tindak lanjut

Urutan prioritas jika project dilanjutkan:

| No. | Temuan | Prioritas | Tindakan |
|:---:|:-------|:---------|:---------|
| 1 | Laporan dan status hilang saat aplikasi ditutup (F-01, F-03) | Tinggi | Simpan ke penyimpanan lokal (`shared_preferences` atau `sqflite`), tambahkan tes tutup dan buka |
| 2 | F-04 laporan serupa belum ada, padahal prioritas Must | Tinggi | Cari laporan aktif dengan lokasi sama sebelum kirim, tampilkan tanpa nama pelapor (NF-03) |
| 3 | Belum ada peran mahasiswa dan petugas | Sedang | Pilihan peran sederhana, pisahkan "laporan saya" dan "laporan masuk" |
| 4 | Status Ditolak dan catatan penanganan belum ada (F-03, F-06) | Sedang | Tambah field catatan dan nilai `ditolak` |
| 5 | F-07 pencarian belum ada | Sedang | Kolom pencarian lokasi atau judul |
| 6 | Bukti TC-10, TC-14, TC-15, TC-16 lemah, `FotoService` tanpa tes otomatis | Rendah | Ulangi dengan stopwatch, catat perangkat dan angka, tulis tes `FotoService` |
| 7 | Kategori hanya bagian judul, F-08 dan F-09 belum ada | Rendah | Pisahkan `kategori` dan `lokasi` pada model |
| 8 | Batas 30 hari bisa bergeser sehari di zona waktu ber-DST, email non-ASCII ditolak | Rendah | Hitung dengan tanggal kalender, tentukan dukungan email internasional |
| 9 | Dokumentasi belum dicoba orang lain di mesin bersih | Rendah | Minta satu orang mengikuti README dari awal |

Temuan 1 sampai 5 tidak saya kerjakan pada UAS karena Pertemuan 16 menyatakan tidak ada fitur baru dan saya tidak dapat menjalankan Flutter dengan perubahan sebesar itu tanpa menguji ulang seluruh alur. Itu keputusan sadar dengan konsekuensi nyata pada pemetaan kebutuhan di atas.

## 6. Kesimpulan

**Ketercapaian CPMK-5.** Project menghasilkan aplikasi Flutter yang berjalan di Chrome dan emulator Android, dengan satu alur utama dari ujung ke ujung yang dijaga 80 tes otomatis (77 ditambah 3 aksesibilitas), analisis statis bersih, dan build web serta APK berhasil. Saya dapat mempertanggungjawabkannya karena setiap kebutuhan dipetakan ke berkas kode dan test case, dan setiap keputusan teknis disertai konsekuensinya. Ketercapaiannya sebagian: dari sepuluh kebutuhan fungsional, satu selesai, empat sebagian, dan lima belum ada, termasuk F-04 yang berprioritas Must.

**Batasan.** Data tidak permanen, belum ada login dan peran, lima kebutuhan belum ada, uji hanya pada Chrome dan emulator Pixel 6 (API 33) di Flutter channel beta, dan empat test case manual tanpa angka maupun tangkapan layar. Selebihnya tercantum pada README.

**Refleksi dan kontribusi individu.** Kontribusi saya mencakup seluruh project: dokumen kebutuhan dan alur pengguna, rancangan UI, form dan validasi, integrasi REST API, repository bersama, pengujian otomatis dan manual, serta dokumentasi. Dari hasil pengujian, saya mengetahui bahwa bug yang paling merusak, tombol utama yang tidak berfungsi, justru lolos dari `flutter analyze`, dan baru terlihat saat aplikasi dijalankan. Karena itu saya percaya pada tes alur lebih daripada pada analisis statis. Pengembangan berikutnya yang saya prioritaskan adalah penyimpanan lokal permanen dan F-04, karena yang pertama mengubah perilaku seluruh aplikasi dan yang kedua adalah kebutuhan Must yang justru menjawab masalah awal, yaitu laporan ganda.

**Deklarasi penggunaan AI.** Saya memakai Claude sebagai teman bekerja pada project ini: usulan struktur, penulisan awal sebagian kode dan tes, dan kerangka dokumen. Claude tidak dapat menjalankan Flutter, sehingga semua pemeriksaan dan uji manual saya jalankan sendiri, dan hasil yang tertulis berasal dari keluaran terminal serta pengamatan saya. Isi laporan ini saya periksa terhadap kode dan bukti yang ada.
