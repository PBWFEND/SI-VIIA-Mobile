# Dokumentasi Validasi Input

**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  
**Proyek:** Aplikasi Penjualan Warung

## 1. Tujuan Validasi

Validasi input diterapkan untuk memastikan data barang yang dimasukkan pengguna sesuai dengan aturan aplikasi. Pemeriksaan dilakukan pada sisi klien menggunakan validator pada Flutter Form.

Aplikasi belum memiliki backend sehingga pemeriksaan di sisi server belum diterapkan.

## 2. Aturan Validasi Input

| No. | Input | Aturan Validasi Sisi Klien | Pemeriksaan Sisi Server | Pesan / Penanganan |
|---|---|---|---|---|
| 1 | Nama barang | Wajib diisi, tidak boleh hanya berisi spasi, maksimal 100 karakter. | Belum diterapkan. Jika backend tersedia, nama perlu diperiksa kembali. | Nama barang wajib diisi atau Nama barang maksimal 100 karakter. |
| 2 | Kategori | Wajib diisi, tidak boleh hanya berisi spasi, maksimal 50 karakter. | Belum diterapkan. Jika backend tersedia, kategori perlu diperiksa kembali. | Kategori wajib diisi atau Kategori maksimal 50 karakter. |
| 3 | Harga | Wajib diisi, hanya menerima angka, dan harus lebih dari 0. | Belum diterapkan. Server perlu memastikan harga merupakan bilangan bulat positif. | Harga wajib diisi atau Harga harus berupa angka lebih dari 0. |
| 4 | Stok | Wajib diisi, hanya menerima angka, dan nilai minimal 0. | Belum diterapkan. Server perlu memastikan stok merupakan bilangan bulat tidak negatif. | Stok wajib diisi atau Stok harus berupa bilangan bulat minimal 0. |
| 5 | Foto produk | Foto dipilih melalui fitur pemilihan foto. Pengguna dapat melihat pratinjau dan menghapus foto pilihan. | Belum diterapkan. Jika menggunakan backend, jenis dan ukuran file perlu diperiksa kembali di server. | Foto tidak dapat dipilih. Silakan coba kembali. |

## 3. Implementasi pada Flutter

Validasi diterapkan menggunakan beberapa fitur Flutter berikut:

- `Form` dan `GlobalKey<FormState>` untuk mengelola formulir.
- `TextFormField` untuk menerima input pengguna.
- `validator` untuk memeriksa nilai setiap kolom.
- `FilteringTextInputFormatter.digitsOnly` untuk membatasi input harga dan stok agar hanya menerima angka.
- `maxLength` untuk membatasi panjang nama barang dan kategori.
- `formKey.currentState!.validate()` untuk menjalankan pemeriksaan sebelum data disimpan.

## 4. Hasil Pengujian

| No. | Skenario Pengujian | Hasil yang Diharapkan | Hasil Pengujian |
|---|---|---|---|
| 1 | Nama barang dikosongkan | Data ditolak dan pesan wajib diisi muncul. | Berhasil |
| 2 | Kategori dikosongkan | Data ditolak dan pesan wajib diisi muncul. | Berhasil |
| 3 | Harga dikosongkan | Data ditolak dan pesan wajib diisi muncul. | Berhasil |
| 4 | Harga diisi 0 | Data ditolak. | Berhasil |
| 5 | Stok dikosongkan | Data ditolak dan pesan wajib diisi muncul. | Berhasil |
| 6 | Stok diisi 0 | Data diterima karena stok nol diperbolehkan. | Berhasil |
| 7 | Data barang valid | Barang berhasil ditambahkan. | Berhasil |
| 8 | Memilih foto produk | Foto berhasil dipilih dan ditampilkan. | Berhasil |
| 9 | Mengedit barang | Perubahan data berhasil diterapkan. | Berhasil |
| 10 | Menghapus barang | Barang berhasil dihapus. | Berhasil |

## 5. Perbedaan Validasi Klien dan Server

Validasi klien merupakan pemeriksaan yang dilakukan langsung pada aplikasi sebelum data diproses lebih lanjut. Pada proyek ini, validasi klien menggunakan validator Flutter.

Validasi server merupakan pemeriksaan ulang yang dilakukan oleh backend ketika menerima data dari aplikasi. Validasi ini penting karena pemeriksaan pada aplikasi klien saja tidak cukup untuk menjamin keamanan dan kebenaran data.

Pada proyek ini, validasi server belum diterapkan karena belum tersedia backend.

## 6. Kesimpulan

Validasi input pada aplikasi Penjualan Warung telah diterapkan dan diuji pada kolom nama barang, kategori, harga, dan stok. Pengujian menunjukkan bahwa input yang tidak sesuai aturan ditolak, sedangkan data yang valid dapat diproses. Validasi sisi server masih menjadi pengembangan berikutnya apabila aplikasi menggunakan backend.
