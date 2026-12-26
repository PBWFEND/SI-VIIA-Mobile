# Tugas 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA

## 1. Deskripsi

Tugas ini berisi pengujian fungsional aplikasi Penjualan Warung, pemeriksaan kode, dan pengujian widget untuk memastikan fitur utama berjalan sesuai hasil yang diharapkan.

## 2. Fitur yang Diuji

- Menampilkan dashboard dan daftar barang.
- Menambahkan barang.
- Mengedit data barang.
- Menghapus data barang.
- Validasi nama, kategori, harga, dan stok.
- Memilih, mengganti, dan menghapus foto produk.
- Menampilkan status stok barang.

## 3. Dokumen Pengujian

- `test-case.md`: dokumentasi sembilan skenario pengujian.
- `test/widget_test.dart`: sembilan pengujian otomatis.
- `bug-report.md`: dokumentasi proses identifikasi dan perbaikan bug.

## 4. Perintah Verifikasi

Jalankan perintah berikut dari direktori proyek:

```bash
flutter pub get
flutter analyze
flutter test