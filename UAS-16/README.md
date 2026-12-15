# UAS-16: PROJECT AKHIR INDIVIDU

## Identitas Mahasiswa

- **Nama:** Ade Yusup Maulana
- **NIM:** 230660221009
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

## Deskripsi Project

**Integrasi Data Pengajuan** merupakan aplikasi berbasis Flutter yang dikembangkan untuk menerapkan integrasi data dari REST API. Aplikasi mengambil data pengguna dan data pengajuan dari dua endpoint berbeda, kemudian menggabungkan kedua data tersebut berdasarkan `userId`.

Project ini merupakan hasil pengembangan aplikasi yang dikerjakan secara bertahap pada Tugas 1 sampai Tugas 15. Pada tahap UAS-16, project difinalisasi melalui pemeriksaan kode, pengujian aplikasi, dokumentasi, dan penyusunan laporan akhir.

## Informasi Aplikasi

| Komponen | Keterangan |
|---|---|
| Nama Aplikasi | Integrasi Data Pengajuan |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Versi Aplikasi | 1.0.0+1 |
| Package | pab_p1_230660221009 |
| Platform | Web |
| Browser Pengujian | Google Chrome |

## Teknologi yang Digunakan

- **Flutter:** framework pengembangan aplikasi.
- **Dart:** bahasa pemrograman aplikasi.
- **HTTP:** package untuk komunikasi dengan REST API.
- **JSONPlaceholder:** layanan REST API publik sebagai sumber data simulasi.
- **Visual Studio Code:** lingkungan pengembangan.
- **Google Chrome:** browser untuk menjalankan dan menguji aplikasi.

## Sumber Data API

Aplikasi menggunakan dua endpoint dari JSONPlaceholder:

1. **Data Pengguna**

   `https://jsonplaceholder.typicode.com/users`

   Digunakan untuk mengambil data identitas dan nama pengguna.

2. **Data Pengajuan**

   `https://jsonplaceholder.typicode.com/posts`

   Digunakan untuk mengambil data yang ditampilkan sebagai informasi pengajuan, meliputi ID, userId, judul, dan deskripsi.

Kedua data diambil menggunakan metode HTTP GET dan digabungkan berdasarkan `userId`.

**Catatan:** Data yang digunakan merupakan data simulasi dari JSONPlaceholder, bukan data pengajuan nyata dari suatu instansi.

## Fitur Utama

1. Mengambil data pengguna dari REST API.
2. Mengambil data pengajuan dari REST API.
3. Menggabungkan data pengguna dan pengajuan berdasarkan `userId`.
4. Menampilkan indikator loading ketika data sedang dimuat.
5. Menampilkan pesan kesalahan ketika pengambilan data gagal.
6. Menampilkan informasi ketika data kosong.
7. Menampilkan data hasil integrasi dalam bentuk daftar.
8. Memuat ulang data melalui tombol refresh.

## Struktur Folder

```text
UAS-16/
├── README.md
├── final-app/
│   ├── lib/
│   ├── test/
│   ├── assets/
│   ├── pubspec.yaml
│   └── ...
├── laporan-project.md
└── bukti-pengujian/
    ├── hasil-pengujian.md
    ├── screenshot-error.png
    ├── screenshot-loading.png
    └── screenshot-sukses.png
```

Struktur di atas merupakan gambaran folder utama dan beberapa isi project. Folder `assets/` dicantumkan apabila memang tersedia di dalam project.

## Persyaratan

Sebelum menjalankan project, pastikan perangkat telah memiliki:

- Flutter SDK.
- Dart SDK.
- Visual Studio Code.
- Google Chrome.
- Koneksi internet untuk mengakses REST API.

## Cara Menjalankan Project

1. Buka folder `UAS-16/final-app` menggunakan Visual Studio Code.
2. Buka terminal pada folder tersebut.
3. Jalankan perintah untuk menyiapkan dependensi:

```bash
flutter pub get
```

4. Periksa kode menggunakan:

```bash
flutter analyze
```

5. Jalankan pengujian otomatis:

```bash
flutter test
```

6. Jalankan aplikasi melalui Google Chrome:

```bash
flutter run -d chrome
```

## Hasil Pemeriksaan dan Pengujian

Berdasarkan proses pemeriksaan dan pengujian yang telah dilakukan, diperoleh hasil berikut:

| Pemeriksaan | Hasil |
|---|---|
| Instalasi dependensi (`flutter pub get`) | Berhasil |
| Analisis kode (`flutter analyze`) | No issues found |
| Pengujian otomatis (`flutter test`) | 4 pengujian berhasil |
| Pengujian tampilan loading | Berhasil |
| Pengujian penanganan timeout | Berhasil |
| Pengujian tampilan data | Berhasil |
| Pengujian tombol refresh | Berhasil |

## Dokumentasi dan Laporan

Dokumentasi project disimpan dalam beberapa bagian:

- `laporan-project.md`: laporan akhir project UAS-16 yang berisi pendahuluan, metodologi, implementasi, hasil, pembahasan, dan kesimpulan.
- `bukti-pengujian/hasil-pengujian.md`: dokumentasi skenario dan hasil pengujian aplikasi.
- `bukti-pengujian/screenshot-error.png`: bukti tampilan ketika terjadi kegagalan pengambilan data.
- `bukti-pengujian/screenshot-loading.png`: bukti tampilan ketika aplikasi sedang memuat data.
- `bukti-pengujian/screenshot-sukses.png`: bukti tampilan ketika aplikasi berhasil menampilkan data.

## Keterbatasan Aplikasi

1. Aplikasi membutuhkan koneksi internet untuk mengambil data dari REST API.
2. Data yang digunakan berasal dari JSONPlaceholder dan masih berupa data simulasi.
3. Proses pengambilan data memiliki batas waktu 15 detik. Apabila permintaan melewati batas tersebut, aplikasi akan menampilkan pesan kesalahan.
4. Data yang ditampilkan bergantung pada ketersediaan layanan REST API.

## Versi Project

- **Nama Project:** Integrasi Data Pengajuan
- **Versi:** 1.0.0+1
- **Status:** Finalisasi UAS-16
- **Platform Pengujian:** Web (Google Chrome)

## Pernyataan Penggunaan AI

AI digunakan sebagai alat bantu dalam memahami materi, memberikan saran perbaikan, dan membantu penyusunan dokumentasi. Seluruh implementasi dan hasil pengujian diperiksa kembali oleh mahasiswa. Tanggung jawab terhadap kebenaran kode, dokumentasi, dan hasil project tetap berada pada mahasiswa.