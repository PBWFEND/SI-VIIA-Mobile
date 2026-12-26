# Tugas 15 â€” Dokumentasi dan Pengujian Project

**Mata Kuliah:** Pemrograman Aplikasi Bergerak
**Pertemuan:** 15
**CPMK:** CPMK-5
**Nama:** Amelia Oktaviani
**NIM:** 230660221127
**Kelas:** SI-VIIA

## 1. Deskripsi Project

Project ini merupakan aplikasi **Penjualan Warung** yang dibuat menggunakan Flutter dan bahasa pemrograman Dart. Aplikasi digunakan untuk mengelola data barang, meliputi penambahan, pengubahan, penghapusan, pengelompokan kategori, pengelolaan stok, dan pemilihan foto produk.

## 2. Struktur Folder

```text
230660221127-AmeliaOktaviani/
â”œâ”€â”€ dokumentasi-penggunaan.md
â”œâ”€â”€ pemetaan-kebutuhan.md
â”œâ”€â”€ catatan-pengujian.md
â”œâ”€â”€ tindak-lanjut.md
â”œâ”€â”€ refleksi.md
â”œâ”€â”€ README.md
â””â”€â”€ bukti-pengujian/
```

## 3. Persyaratan

- Flutter SDK.
- Dart SDK.
- Visual Studio Code.
- Google Chrome untuk menjalankan aplikasi melalui web.
- Koneksi internet untuk mengambil dependensi jika diperlukan.

## 4. Cara Instalasi dan Menjalankan Project

Buka terminal pada folder project aplikasi Flutter, kemudian jalankan:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Perintah tersebut digunakan untuk mengambil dependensi, memeriksa kode, menjalankan pengujian otomatis, dan menjalankan aplikasi melalui Chrome.

**Catatan:** Folder Tugas 15 ini berisi dokumentasi. Untuk menjalankan aplikasi, gunakan folder source code project Flutter Penjualan Warung dari tugas sebelumnya.

## 5. Fitur Aplikasi

1. Menampilkan daftar barang.
2. Menambahkan barang baru.
3. Mengubah data barang.
4. Menghapus barang dengan konfirmasi.
5. Memvalidasi nama dan harga barang.
6. Memilih foto produk dari galeri.
7. Menampilkan status stok: Habis, Stok Menipis, dan Tersedia.

## 6. Ringkasan Hasil Pengujian

- `flutter analyze`: tidak ditemukan masalah.
- `flutter test`: sembilan pengujian otomatis berhasil.
- Pengujian manual Android oleh teman penguji: fitur utama berhasil dijalankan sesuai skenario yang diuji.

Rincian pengujian dan bukti pendukung tersedia pada `catatan-pengujian.md` dan folder `bukti-pengujian/`.

## 7. Keterbatasan Aplikasi

- Data barang masih disimpan sementara di memori aplikasi.
- Data dapat hilang ketika aplikasi dimulai ulang.
- Penyimpanan permanen menggunakan database belum diterapkan.
- Responsivitas dan aksesibilitas masih perlu disempurnakan.

## 8. Dokumentasi Lainnya

| File/Folder | Keterangan |
|---|---|
| `dokumentasi-penggunaan.md` | Panduan penggunaan aplikasi |
| `pemetaan-kebutuhan.md` | Pemetaan kebutuhan dan implementasi |
| `catatan-pengujian.md` | Skenario dan hasil pengujian |
| `tindak-lanjut.md` | Daftar perbaikan selanjutnya |
| `refleksi.md` | Refleksi hasil pemeriksaan |
| `bukti-pengujian/` | Bukti pendukung pengujian |

## 9. Deklarasi Penggunaan AI

Dalam pengerjaan Tugas 15, ChatGPT digunakan sebagai alat bantu untuk menyusun dan memperbaiki dokumentasi, merapikan struktur penulisan, serta memahami proses pengujian aplikasi. Pemeriksaan hasil, penyesuaian isi dokumentasi, dan verifikasi aplikasi dilakukan berdasarkan hasil pengerjaan dan pengujian yang telah dilakukan.
