# Catatan Rilis SIAngkut

## 1. Informasi Rilis

| Keterangan | Informasi |
|---|---|
| Nama Aplikasi | SIAngkut |
| Versi | 1.0.0-rc.1 |
| Jenis Rilis | Release Candidate |
| Tanggal Build | 20 Desember 2026 |
| Platform Target | Web dan Android Emulator |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |

## 2. Fitur Utama

Fitur yang dikembangkan dalam aplikasi SIAngkut meliputi:

1. Informasi layanan pengangkutan sampah.
2. Informasi jadwal pengangkutan sampah.
3. Detail jadwal dan status pengangkutan.
4. Form laporan pengangkutan sampah.
5. Validasi data laporan.
6. Pemilihan foto sebagai bukti laporan.

## 3. Perbaikan dan Penyempurnaan

Penyempurnaan yang menjadi target pada rilis ini:

- Mengintegrasikan fitur utama dalam satu alur penggunaan.
- Menyeragamkan tampilan warna dan tipografi.
- Memperbaiki tata letak agar responsif.
- Meningkatkan ukuran area sentuh tombol.
- Menambahkan penanganan kondisi loading, data kosong, dan error.

## 4. Batasan Pengujian

Pengujian rilis mencakup pemeriksaan fungsi utama, navigasi, validasi input, dan tampilan aplikasi pada beberapa ukuran layar.

Pengujian build Android, instalasi APK, dan pengujian pada emulator akan dicatat setelah proses tersebut benar-benar dilakukan.

## 5. Versi Pengembangan

Versi Flutter dan Dart akan dicatat berdasarkan hasil perintah `flutter --version` pada lingkungan pengembangan.

## 6. Cara Menjalankan Aplikasi

Jalankan perintah berikut dari folder project Flutter:

```bash
flutter pub get
flutter run -d chrome
```

Untuk membuat build web:

```bash
flutter build web --release
```

Untuk membuat APK Android:

```bash
flutter build apk --release
```

## 7. Status Rilis

Versi `1.0.0-rc.1` merupakan kandidat rilis yang masih memerlukan pengujian dan evaluasi. Perubahan versi kandidat berikutnya akan dilakukan apabila ditemukan bug atau perbaikan tambahan sebelum rilis final.