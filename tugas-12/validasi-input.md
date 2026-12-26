# Validasi Input SI-FASKAM

Dokumen ini menjelaskan aturan validasi input pada aplikasi SI-FASKAM sebagai bagian dari penerapan keamanan praktis.

## 1. Aturan Validasi Input

| No. | Input | Validasi pada Aplikasi (Client) | Validasi Server yang Diperlukan | Pesan Kesalahan |
|---|---|---|---|---|
| 1 | Kategori pengaduan | Wajib dipilih dari daftar kategori yang tersedia. | Memastikan kategori termasuk daftar kategori yang sah. | Pilih kategori yang tersedia. |
| 2 | Lokasi fasilitas | Wajib diisi dan maksimal 100 karakter. | Memastikan lokasi tidak kosong dan panjangnya tidak melebihi batas. | Lokasi fasilitas wajib diisi atau maksimal 100 karakter. |
| 3 | Deskripsi pengaduan | Wajib diisi, minimal 10 dan maksimal 500 karakter. | Memastikan deskripsi sesuai batas panjang dan tidak berisi data yang tidak valid. | Deskripsi minimal 10 dan maksimal 500 karakter. |
| 4 | Status pengaduan | Hanya menerima Menunggu, Diproses, dan Selesai. | Memastikan perubahan status hanya berasal dari nilai yang diizinkan dan pengguna memiliki hak akses. | Status pengaduan tidak valid. |
| 5 | Foto lampiran | Format JPG, JPEG, PNG, atau WEBP dengan ukuran maksimal 5 MB. | Memeriksa format file berdasarkan isi file, ukuran, dan keamanan file sebelum disimpan. | Format foto tidak sesuai atau ukuran melebihi 5 MB. |

## 2. Lokasi Penerapan Validasi

- Kategori, lokasi, dan deskripsi: `lib/main.dart`, pada form pengaduan.
- Status: `lib/main.dart`, pada fungsi `ubahStatus()`.
- Foto: `lib/services/foto-service.dart`, pada proses pemilihan foto.
- Data API: `lib/service-api.dart` dan `lib/services/service-integrasi.dart`.

## 3. Pengujian Validasi

Pengujian dilakukan dengan memeriksa kondisi input yang tidak sesuai aturan.

| No. | Skenario Pengujian | Hasil yang Diharapkan |
|---|---|---|
| 1 | Kategori tidak dipilih | Form menampilkan pesan kesalahan. |
| 2 | Lokasi dikosongkan | Form menolak pengiriman. |
| 3 | Lokasi lebih dari 100 karakter | Form menolak input. |
| 4 | Deskripsi kurang dari 10 karakter | Form menolak pengiriman. |
| 5 | Deskripsi lebih dari 500 karakter | Form membatasi atau menolak input. |
| 6 | Status di luar tiga pilihan | Perubahan status ditolak. |
| 7 | Foto dengan format tidak didukung | Foto ditolak. |
| 8 | Foto lebih dari 5 MB | Foto ditolak. |

## 4. Validasi pada Sisi Server

Project SI-FASKAM saat ini menggunakan JSONPlaceholder sebagai API simulasi. Oleh karena itu, validasi kategori, lokasi, deskripsi, status, dan file pada server milik aplikasi belum dapat diterapkan atau diuji secara langsung.

Apabila aplikasi dikembangkan dengan backend sendiri, seluruh aturan validasi harus diperiksa kembali di server. Validasi pada client hanya membantu pengguna dan tidak boleh dianggap sebagai pengganti validasi server.

## 5. Kesimpulan

Validasi input diterapkan untuk mengurangi kesalahan pengisian data, menjaga konsistensi informasi, dan membatasi file lampiran yang dipilih. Validasi server tetap menjadi kebutuhan pengembangan berikutnya karena aplikasi belum memiliki backend sendiri.
