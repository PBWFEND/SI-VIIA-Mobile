# TUGAS 14
# INTEGRASI PROJECT DAN CANDIDATE RELEASE

## IDENTITAS MAHASISWA

| Keterangan | Identitas |
|---|---|
| Nama | Clara Desmiati |
| NIM | 230660221005 |
| Kelas | SI-VIIA |
| Nama Aplikasi | SiAngkut |

## DESKRIPSI PROJECT

SIAngkut merupakan aplikasi informasi layanan pengangkutan sampah di wilayah Tanggulun, Desa Cimalaka. Aplikasi ini dikembangkan untuk membantu pengguna memperoleh informasi jadwal pengangkutan sampah, melihat detail jadwal, serta membuat laporan terkait layanan pengangkutan sampah.

Pada Tugas 14, project dikembangkan melalui integrasi fitur, penyempurnaan tampilan antarmuka (UI/UX), pengujian aplikasi, dan persiapan kandidat rilis (*Release Candidate*).

## TUJUAN PENGERJAAN

1. Mengintegrasikan minimal tiga fitur utama aplikasi ke dalam satu alur penggunaan.
2. Menggunakan data dan status yang konsisten antarhalaman.
3. Meningkatkan kualitas tampilan dan pengalaman pengguna.
4. Menguji responsivitas aplikasi pada ukuran layar berbeda.
5. Melakukan pengujian fungsi dan menyiapkan kandidat rilis aplikasi.

## STRUKTUR FOLDER

```text
230660221005-ClaraDesmiati/
├── bukti-build/
├── catatan-rilis.md
├── checklist-uiux.md
├── Jawaban_Quiz_Pertemuan_14.md
├── README.md
├── refleksi.md
├── ringkasan-integrasi.md
└── skenario-uji-penerima.md
```

## TEKNOLOGI YANG DIGUNAKAN

- Flutter sebagai framework pengembangan aplikasi.
- Dart sebagai bahasa pemrograman.
- Visual Studio Code sebagai editor kode.
- Git dan GitHub sebagai pengelola versi dan repositori project.

## DAFTAR DOKUMENTASI

| Nama File | Keterangan |
|---|---|
| `ringkasan-integrasi.md` | Penjelasan alur integrasi fitur aplikasi. |
| `checklist-uiux.md` | Daftar pemeriksaan dan penyempurnaan UI/UX. |
| `catatan-rilis.md` | Informasi kandidat rilis aplikasi. |
| `skenario-uji-penerima.md` | Skenario pengujian oleh pengguna atau penerima. |
| `Jawaban_Quiz_Pertemuan_14.md` | Jawaban quiz pertemuan 14. |
| `refleksi.md` | Refleksi pengerjaan tugas. |
| `bukti-build/` | Tempat menyimpan bukti proses build dan pengujian. |

## CARA MENJALANKAN PROJECT

Pastikan Flutter sudah terpasang, kemudian jalankan perintah berikut dari direktori project Flutter:

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Untuk membuat build release web:

```bash
flutter build web --release
```

Untuk membuat APK Android:

```bash
flutter build apk --release
```

Build Android memerlukan Android SDK yang sudah dikonfigurasi.

## PENGUJIAN APLIKASI

Pengujian aplikasi dilakukan untuk memeriksa:

1. Fungsi utama dan navigasi antarhalaman.
2. Validasi data pada form laporan.
3. Pemilihan foto bukti laporan.
4. Tampilan aplikasi pada lebar layar 400 px dan 900 px.
5. Kondisi loading, data kosong, dan error.
6. Pengujian penerimaan berdasarkan skenario yang telah disusun.

Hasil pengujian, analisis kode, dan proses build akan dicatat berdasarkan hasil pelaksanaan sebenarnya pada folder `bukti-build/`.

## PERNYATAAN PENGGUNAAN AI

Dalam pengerjaan Tugas 14 ini, saya menggunakan ChatGPT sebagai alat bantu pembelajaran dan pengembangan project. Penggunaan AI meliputi:

1. Membantu memahami materi integrasi project dan penyempurnaan UI/UX.
2. Membantu menyusun struktur dokumentasi, seperti ringkasan integrasi, checklist UI/UX, catatan rilis, dan skenario pengujian.
3. Memberikan saran dalam pengembangan dan perbaikan kode program Flutter.
4. Membantu memahami pesan kesalahan serta mencari alternatif penyelesaian masalah.
5. Membantu menyusun jawaban quiz berdasarkan materi perkuliahan.

Seluruh saran dan hasil yang diberikan AI diperiksa serta disesuaikan kembali dengan kebutuhan project. Saya bertanggung jawab terhadap kode program, dokumentasi, proses pengujian, dan hasil akhir tugas yang dikumpulkan. AI digunakan sebagai alat bantu, bukan sebagai pengganti proses pemahaman dan pengerjaan tugas secara mandiri.

## PENUTUP

Melalui Tugas 14 ini, diharapkan aplikasi SIAngkut memiliki integrasi fitur yang lebih baik, tampilan yang konsisten, serta kesiapan untuk memasuki tahap kandidat rilis. Dokumentasi dan hasil pengujian digunakan sebagai bahan evaluasi sebelum aplikasi dinyatakan siap untuk dirilis.