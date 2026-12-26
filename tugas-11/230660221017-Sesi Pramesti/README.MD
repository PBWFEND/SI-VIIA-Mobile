# TUGAS 11 — INTEGRASI FITUR PERANGKAT

## SI-FASKAM (Sistem Informasi Pengaduan Fasilitas Kampus)

### 1. Deskripsi Aplikasi

SI-FASKAM merupakan aplikasi yang digunakan untuk membantu mahasiswa menyampaikan pengaduan terkait fasilitas kampus. Pada Tugas 11 ini, aplikasi dikembangkan dengan menambahkan fitur perangkat berupa kamera dan galeri untuk melampirkan foto sebagai bukti pengaduan.

Fitur ini bertujuan agar mahasiswa dapat memberikan informasi yang lebih jelas mengenai kondisi fasilitas yang mengalami kerusakan atau masalah.

### 2. Aktor dan Tujuan Penggunaan

**Aktor:** Mahasiswa.

**Tujuan:** Mahasiswa dapat mengambil foto secara langsung menggunakan kamera atau memilih foto yang sudah tersedia di galeri sebagai bukti pendukung pengaduan fasilitas kampus.

### 3. Fitur yang Diimplementasikan

Fitur perangkat yang diterapkan adalah:

- **Kamera:** Mengambil foto secara langsung menggunakan kamera perangkat.
- **Galeri:** Memilih foto yang sudah tersimpan pada perangkat.
- **Pratinjau foto:** Menampilkan foto yang dipilih pada formulir pengaduan.
- **Lampiran pengaduan:** Menampilkan foto pada halaman konfirmasi dan detail pengaduan.
- **Penanganan pembatalan:** Jika pengguna membatalkan pemilihan foto, foto sebelumnya tetap dipertahankan.
- **Penanganan kesalahan:** Aplikasi menampilkan pesan kesalahan dan menyediakan pilihan untuk mencoba kembali.

### 4. Data yang Dihasilkan

Data yang dihasilkan dari fitur ini berupa objek `XFile` dari package `image_picker`. Foto kemudian dibaca menjadi `Uint8List` untuk ditampilkan pada aplikasi.

Data foto disimpan sementara di dalam memori aplikasi dan diteruskan bersama data pengaduan.

### 5. Izin Akses Perangkat

Fitur kamera dan galeri memerlukan akses terhadap sumber foto pada perangkat.

- **Kamera:** Membutuhkan izin penggunaan kamera pada platform yang menerapkannya.
- **Galeri:** Membutuhkan akses pemilihan gambar sesuai mekanisme platform.

Jika izin ditolak atau fitur perangkat tidak tersedia, aplikasi akan menampilkan pesan kesalahan. Pengguna dapat mencoba kembali atau memilih sumber foto lainnya.

### 6. Platform Pengujian

Target platform pengujian adalah:

- **Web (Google Chrome):** Untuk menguji pemilihan gambar melalui file picker browser.
- **Android:** Untuk menguji pemilihan gambar dari galeri dan pengambilan foto menggunakan kamera perangkat.

Pengujian kamera secara langsung memerlukan perangkat atau emulator yang mendukung kamera.

### 7. Dependensi

Package yang digunakan:

```yaml
dependencies:
  flutter:
    sdk: flutter
  image_picker: ^1.1.2
```

### 8. Langkah Menjalankan Aplikasi

Aplikasi utama SI-FASKAM dijalankan dari folder proyek `si_faskam_app`, bukan dari folder pengumpulan Tugas 11.

Langkah penggunaan fitur:

1. Buka aplikasi SI-FASKAM.
2. Pilih menu **Buat Pengaduan**.
3. Isi kategori, lokasi, dan deskripsi pengaduan.
4. Tekan tombol **Pilih Foto**.
5. Pilih sumber foto kamera atau galeri.
6. Periksa pratinjau foto.
7. Tekan **Kirim Pengaduan**.
8. Periksa data pada halaman konfirmasi.
9. Simpan pengaduan.

### 9. Skenario Pengujian

| No. | Skenario | Hasil yang Diharapkan |
|---|---|---|
| 1 | Pengguna berhasil memilih foto dari galeri | Foto tampil pada pratinjau formulir |
| 2 | Pengguna membatalkan pemilihan foto | Aplikasi tidak mengalami error dan foto sebelumnya tetap ada |
| 3 | Izin kamera ditolak | Aplikasi menampilkan pesan kesalahan dan pengguna dapat mencoba kembali |
| 4 | Terjadi kesalahan saat membuka kamera atau galeri | Aplikasi menampilkan pesan kesalahan dan menyediakan tindakan coba lagi |

**Catatan:** Kolom hasil aktual perlu diisi setelah pengujian langsung pada perangkat atau browser.

### 10. Keterbatasan

Foto yang dipilih hanya disimpan sementara dalam memori aplikasi. Foto belum diunggah ke server dan belum disimpan secara permanen ke database. Ketersediaan kamera dan mekanisme izin bergantung pada platform serta perangkat yang digunakan.

### 11. Kesimpulan

Melalui Tugas 11 ini, aplikasi SI-FASKAM telah dikembangkan dengan fitur integrasi perangkat berupa kamera dan galeri. Fitur tersebut membantu mahasiswa melampirkan bukti foto pada pengaduan sehingga informasi yang disampaikan menjadi lebih jelas dan mudah dipahami.