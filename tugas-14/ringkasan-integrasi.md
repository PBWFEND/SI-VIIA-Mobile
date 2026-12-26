# Ringkasan Integrasi — Tugas 14

## 1. Deskripsi
Tugas ini mengintegrasikan fitur pengelolaan surat masuk UKM, pengambilan data melalui API, dan penggabungan data API dalam satu aplikasi Flutter.

## 2. Fitur yang Diintegrasikan

1. **Pengelolaan Surat Masuk**
   - Menampilkan daftar surat.
   - Menambahkan surat.
   - Mengubah status surat.
   - Menghapus surat.
   - Mencari surat berdasarkan informasi yang tersedia.

2. **Surat API**
   - Mengambil data surat dari API.
   - Mengirim data surat melalui API.
   - Menampilkan status surat.
   - Menyinkronkan perubahan status dan penghapusan dengan halaman Beranda.

3. **Integrasi Data**
   - Mengambil data pengguna dan surat dari API.
   - Menggabungkan data berdasarkan informasi pengguna.
   - Menampilkan hasil integrasi dalam satu halaman.

## 3. Penyatuan Data
Model `SuratMasuk` digunakan sebagai model utama untuk pengelolaan surat. `SuratRepository` digunakan untuk menyimpan dan membagikan perubahan data ant halaman.

Status surat menggunakan dua nilai:
- Belum diperiksa
- Sudah diperiksa

Data repository masih disimpan sementara di memori aplikasi dan belum menggunakan database permanen.

## 4. Pengujian Integrasi
Pengujian manual yang telah dilakukan:
- Menambahkan surat dari Beranda.
- Mengubah status surat dari Beranda.
- Menghapus surat dari Beranda.
- Mengirim surat melalui halaman Surat API.
- Memastikan surat API muncul di Beranda.
- Memastikan perubahan status tampil di halaman Surat API.
- Memastikan penghapusan dari Beranda ikut menghapus surat kiriman API.

Seluruh skenario tersebut berhasil saat diuji.

## 5. Hasil Pemeriksaan
- `flutter analyze`: No issues found.
- `flutter test`: All tests passed (+1).
- `flutter build web --release`: berhasil menghasilkan folder `build/web`.
- Pengujian tampilan pada lebar 400 px dan 900 px: berhasil berdasarkan pengujian manual.

## 6. Batasan
- Data repository belum disimpan secara permanen.
- API yang digunakan merupakan API pengujian.
- Build dan pengujian APK Android belum dilakukan karena Android SDK belum tersedia pada lingkungan pengembangan.
