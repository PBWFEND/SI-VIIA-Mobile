# Pemetaan Kebutuhan dan Keputusan Teknis

Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA | Project: SiLapor Kampus versi 1.0.0-rc.1

Kebutuhan diambil dari `dokumen-kebutuhan.md` (Tugas 4). Kode project ada di folder `tugas-14/230660221002-galih-permana-sidik/`. Tugas 15 tidak menambah fitur, jadi status di bawah menilai apa yang benar-benar ada di kode pada versi rc.1.

## 1. Pemetaan kebutuhan fungsional

| Kebutuhan | Prioritas | Fitur atau halaman | Status | Alasan atau catatan |
|:----------|:----------|:-------------------|:-------|:--------------------|
| F-01 Membuat laporan (lokasi, kategori, deskripsi) | Must | `halaman_form.dart`, `ValidatorLaporan`, `LaporanRepository.tambah` | Sebagian | Form, validasi, dan tampil di daftar dengan status Menunggu sudah berjalan (TC-02, TC-04). Yang belum: laporan hilang saat aplikasi ditutup karena JSONPlaceholder tidak menyimpan data, dan daftar menampilkan semua laporan, bukan hanya "laporan saya" karena belum ada login |
| F-02 Melampirkan satu foto | Should | `bagian_foto.dart`, `foto_service.dart`, `halaman_detail.dart` | Selesai | Pilihan kamera dan galeri, pratinjau, hapus, dan tampilan foto di detail sudah dibuat. Bagian foto kosong teruji dengan bukti (TC-09), sedangkan pengambilan foto nyata dan tampil di detail dilaporkan lulus tanpa tangkapan layar (TC-10). Foto tidak dikirim ke server
| F-03 Melihat status laporan | Must | `ChipStatus` pada daftar dan detail, filter status | Sebagian | Tiga status (Menunggu, Diproses, Selesai) tampil dan berubah konsisten di semua layar (TC-03, TC-05). Status Ditolak belum ada |
| F-04 Melihat laporan serupa sebelum kirim | Must | Belum ada | Belum | Tidak ada halaman atau logika pencarian laporan serupa. Tertulis di `tindak-lanjut.md` sebagai prioritas tinggi karena kebutuhan Must |
| F-05 Daftar laporan masuk untuk petugas | Must | `halaman_daftar.dart` | Sebagian | Daftar dari API tampil (TC-01). Belum ada halaman atau peran petugas terpisah, dan urutan terbaru hanya berlaku untuk laporan baru yang dibuat di aplikasi, sedangkan data dari API tampil menurut urutan server |
| F-06 Mengubah status beserta catatan penanganan | Must | `halaman_detail.dart` (ubah status simulasi petugas), `LaporanRepository.ubahStatus` | Sebagian | Ubah status berjalan dan langsung terlihat di daftar (TC-05). Catatan penanganan belum ada, dan siapa pun bisa mengubah status karena belum ada peran |
| F-07 Mencari laporan | Should | Belum ada | Belum | Yang ada hanya filter status, itu bukan pencarian lokasi atau kata kunci |
| F-08 Membatalkan laporan Menunggu | Could | Belum ada | Belum | Tidak ada tombol batal pada detail |
| F-09 Menyaring laporan menurut kategori | Could | Belum ada | Belum | Filter yang ada berdasarkan status. Kategori saat ini hanya menjadi bagian judul ("AC di Ruang 6A"), belum menjadi field sendiri pada `Laporan` |
| F-10 Pemberitahuan perubahan status | Won't | Belum direncanakan | Belum | Sengaja ditunda sesuai prioritas MoSCoW pada dokumen kebutuhan |

Ringkasan: 1 kebutuhan selesai (F-02), 4 sebagian (F-01, F-03, F-05, F-06), 5 belum (F-04, F-07, F-08, F-09, F-10). Dari lima kebutuhan Must, empat sebagian dan satu belum ada.

## 2. Kebutuhan nonfungsional

| Kebutuhan | Kriteria | Status | Catatan |
|:----------|:---------|:-------|:--------|
| NF-01 Kegunaan | Maksimal 6 langkah dari halaman utama sampai konfirmasi | Terpenuhi (laporan penulis, TC-15) | Jalur terpendek tanpa foto: Buat Laporan, lokasi, kategori, tanggal, deskripsi, Kirim. Itu tepat 6 interaksi, jadi batas tidak punya ruang tambahan. Jumlah langkah tiap percobaan dan identitas penguji tidak dicatat |
| NF-02 Kinerja | Daftar tampil kurang dari 3 detik | Terpenuhi (laporan penulis, TC-14) | Daftar tampil dari API di bawah 3 detik menurut laporan penulis. Waktu tiap percobaan dan jenis jaringan tidak dicatat, jadi angkanya tidak bisa diperiksa ulang |
| NF-03 Keamanan | Nama pelapor tidak terlihat pada laporan serupa milik orang lain | Tidak berlaku | Tergantung F-04 yang belum ada. Terkait keamanan, email kontak dan foto tidak dikirim ke server, dan seluruh sambungan memakai HTTPS (diperiksa tes `keamanan_test.dart`) |

## 3. Arsitektur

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

## 4. Keputusan teknis

### Keputusan 1: satu repository sebagai sumber data bersama

- **Kebutuhan:** status yang diubah petugas harus sama dengan status yang dilihat pelapor (F-03, F-06), dan laporan baru harus muncul di daftar (F-01).
- **Keputusan:** daftar, detail, dan form membaca dan menulis lewat satu `LaporanRepository` berbasis `ChangeNotifier`. Detail dibuka lewat `id`, bukan lewat objek laporan.
- **Alasan:** objek yang dikirim lewat route hanya menyalin data, sehingga perubahan status di detail tidak sampai ke daftar saat pengguna kembali dengan tombol Kembali sistem. Dengan id dan repository, daftar mendengarkan sumber yang sama.
- **Konsekuensi:** konsistensi antar layar terjamin dan mudah diuji (`repository_test.dart`, `integrasi_alur_test.dart`). Harganya, repository menyimpan status dan laporan baru di memori, sehingga semuanya hilang saat aplikasi ditutup.

### Keputusan 2: REST API simulasi lewat JSONPlaceholder

- **Kebutuhan:** daftar laporan harus berasal dari layanan, bukan data tertulis di kode (F-05).
- **Keputusan:** memakai JSONPlaceholder (`/posts` dan `/users`) dan menggabungkannya lewat `userId`. Status disimulasikan dari id laporan. Pengiriman laporan memakai `POST /posts`.
- **Alasan:** belum ada backend milik project, dan layanan ini cukup untuk mendemonstrasikan pemanggilan API, penanganan loading, kosong, dan gagal.
- **Konsekuensi:** aplikasi bergantung pada jaringan dan menampilkan pesan gagal bila tidak ada koneksi. Server tidak menyimpan data (POST selalu membalas id 101), sehingga id laporan baru dibuat lokal. Status pada data dari API bukan data asli.

### Keputusan 3: service dipisah dari widget lewat kontrak `SumberData`

- **Kebutuhan:** alur utama dan kondisi gagal harus bisa diuji berulang tanpa bergantung pada internet.
- **Keputusan:** halaman tidak memanggil API. `LaporanRepository` menerima `SumberData`, dan tes memakai `SumberDataPalsu`.
- **Alasan:** tes tidak gagal karena koneksi dan kondisi gagal bisa dipancing dengan satu baris (`gagal = true`).
- **Konsekuensi:** ada satu lapisan tambahan yang harus dipahami. Tes otomatis tidak membuktikan perilaku jaringan asli, jadi kondisi tanpa internet tetap diuji manual (TC-07, TC-08).

### Keputusan 4: aturan validasi dipisah sebagai fungsi murni

- **Kebutuhan:** form harus menolak isian tidak wajar (F-01) dan aturan itu harus terbukti benar.
- **Keputusan:** enam validator di `ValidatorLaporan` tanpa ketergantungan pada widget.
- **Alasan:** fungsi murni diuji langsung dengan 28 tes, termasuk batas nilai dan regresi bug email (BUG-01).
- **Konsekuensi:** aturan satu tempat dan konsisten. Aturan tertentu bersifat ketat, misalnya email dengan karakter non-ASCII ditolak, dan batas 30 hari ke belakang dihitung dengan `Duration(days: 30)` yang bisa bergeser sehari di zona waktu ber-DST.
