# CATATAN INTEGRASI REST API — SI-FASKAM

## 1. API yang Digunakan

Aplikasi SI-FASKAM menggunakan JSONPlaceholder sebagai API simulasi untuk latihan mengambil dan mengirim data.

Alamat API:
`https://jsonplaceholder.typicode.com`

## 2. Endpoint API

| Metode | Endpoint | Fungsi |
|---|---|---|
| GET | `/posts` | Mengambil daftar data pengaduan |
| POST | `/posts` | Mengirim data pengaduan baru |

## 3. Struktur Model Data

Model data yang digunakan adalah `Pengaduan`, dengan atribut berikut:

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| id | int | ID data pengaduan |
| kategori | String | Kategori pengaduan |
| lokasi | String | Lokasi pengaduan |
| deskripsi | String | Deskripsi pengaduan |
| status | String | Status pengaduan |

Data dari API diubah menjadi objek menggunakan fungsi `fromJson()`, sedangkan data yang dikirim ke API diubah ke format JSON menggunakan fungsi `toJson()`.

Pemetaan data JSONPlaceholder:
- `id` digunakan sebagai ID pengaduan.
- `title` digunakan sebagai kategori.
- `userId` digunakan sebagai informasi lokasi.
- `body` digunakan sebagai deskripsi.
- `status` menggunakan nilai default Menunggu.

## 4. Proses Integrasi API

### A. GET (Mengambil Data)

Aplikasi mengirim permintaan GET ke endpoint `/posts`. Data yang diterima dalam format JSON kemudian diubah menjadi objek Pengaduan dan ditampilkan pada halaman aplikasi menggunakan `ListView.builder`.

### B. POST (Mengirim Data)

Aplikasi mengirim data pengaduan melalui endpoint `/posts` menggunakan metode POST. Data dikirim dalam format JSON dengan header `Content-Type: application/json`.

## 5. Penanganan Error

Aplikasi menyediakan beberapa kondisi untuk menangani proses komunikasi dengan API.

| Kondisi | Penanganan |
|---|---|
| Loading | Menampilkan indikator CircularProgressIndicator |
| Berhasil | Menampilkan daftar data pengaduan |
| Gagal | Menampilkan pesan kesalahan |
| Timeout | Menampilkan informasi koneksi timeout |
| Tidak ada koneksi | Menampilkan pesan kegagalan koneksi |
| POST berhasil | Menampilkan notifikasi keberhasilan |

Selain itu, tersedia tombol untuk mencoba kembali mengambil data apabila terjadi kegagalan.

## 6. Kesimpulan

Integrasi REST API pada aplikasi SI-FASKAM berhasil diterapkan menggunakan package `http`. Aplikasi dapat mengambil data menggunakan metode GET dan mengirim data menggunakan metode POST.

Melalui implementasi ini, saya memahami proses komunikasi antara aplikasi Flutter dengan layanan API serta cara menangani kondisi loading, keberhasilan, dan kesalahan.

**Catatan:** JSONPlaceholder merupakan API simulasi. Data yang dikirim melalui POST menghasilkan respons berhasil, tetapi tidak disimpan secara permanen di server.