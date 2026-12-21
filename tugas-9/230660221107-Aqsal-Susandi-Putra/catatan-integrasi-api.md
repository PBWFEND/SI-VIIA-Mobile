# Catatan Integrasi API — Tugas 9

| | |
|:--|:--|
| **Aplikasi** | Absensi Pekerja DAMRI |
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kode** | [`service-api.dart`](service-api.dart), [`halaman-api.dart`](halaman-api.dart) |
| **Dependensi** | package `http` (`flutter pub add http`) |

> **Catatan penting:** API yang dipakai adalah **JSONPlaceholder**, layanan tiruan untuk latihan. Perum DAMRI tidak memiliki backend yang dapat dipakai pada tugas ini. JSONPlaceholder menerima permintaan `POST` tetapi **tidak menyimpan data**, sehingga data yang dikirim tidak muncul pada `GET` berikutnya. Karena itu, item hasil `POST` ditambahkan ke daftar secara lokal. Struktur JSON-nya tidak memuat jam masuk atau status absen, sehingga field domain tersebut belum tercakup pada tugas ini.

## 1. Endpoint yang Digunakan

| Operasi | Metode HTTP | URL Endpoint | Payload Request | Response Sukses |
|:--------|:-----------|:-------------|:----------------|:----------------|
| Ambil daftar absensi | GET | `https://jsonplaceholder.typicode.com/posts` | — | `200 OK`, array JSON (100 objek; aplikasi mengambil 10 pertama) |
| Kirim absensi baru | POST | `https://jsonplaceholder.typicode.com/posts` | `{"title": "Pool Pupar", "body": "Absen masuk shift pagi", "userId": 1}` dengan header `Content-Type: application/json; charset=UTF-8` | `201 Created`, objek JSON berisi data yang dikirim ditambah `"id": 101` |

Contoh satu objek response:

```json
{
  "userId": 1,
  "id": 1,
  "title": "…",
  "body": "…"
}
```

Alamat dasar dan path disimpan sebagai konstanta (`urlDasar`, `pathDaftar`, `pathKirim`) pada `service-api.dart` agar mudah diganti ketika backend Sistem Informasi tersedia pada Milestone M5.

## 2. Struktur Model Data

Model `DataAbsensi` (diterima dari server) memetakan field JSON ke domain absensi:

| Field | Tipe Dart | Key JSON | Sumber Nilai | Nilai bawaan bila key hilang atau null |
|:------|:----------|:---------|:-------------|:---------------------------------------|
| `id` | `int` | `"id"` | Server | `0` |
| `pekerjaId` | `int` | `"userId"` | Aplikasi saat `POST` (konstanta simulasi `1`); server saat `GET` | `0` |
| `lokasi` | `String` | `"title"` | Form (field Lokasi kerja) | `'Tanpa lokasi'` |
| `catatan` | `String` | `"body"` | Form (field Catatan) | `'-'` |

Factory `DataAbsensi.fromJson` memakai pola `json['key'] as Tipe? ?? nilaiBawaan` sehingga satu field yang hilang tidak membuat aplikasi berhenti. Model terpisah `DataAbsensiBaru` (tanpa `id`, karena `id` dibuat server) memiliki method `toJson` untuk membentuk body `POST`.

## 3. Penanganan Error

Seluruh pemanggilan HTTP berada di class `AbsensiService` dan dibungkus `try-catch`. Semua kegagalan diterjemahkan oleh method `_terjemahkan` menjadi satu jenis `ApiException` yang pesannya langsung ditampilkan kepada pengguna, sehingga widget tidak perlu mengenali jenis error teknis.

| Kegagalan | Cara terdeteksi | Pesan untuk pengguna |
|:----------|:----------------|:---------------------|
| Waktu tunggu habis | `.timeout(Duration(seconds: 10))` melempar `TimeoutException` | "Waktu tunggu habis. Periksa jaringan Anda lalu coba lagi." |
| Tidak ada koneksi / server tidak terjangkau | `http.ClientException` | "Tidak dapat terhubung ke server. Pastikan perangkat terhubung internet." |
| Status `404` | `response.statusCode == 404` | "Data tidak ditemukan di server (404). Periksa alamat endpoint." |
| Status `400` | `response.statusCode == 400` | "Permintaan tidak valid (400). Periksa data yang dikirim." |
| Status `5xx` | `response.statusCode >= 500` | "Server sedang bermasalah (kode). Coba lagi beberapa saat." |
| JSON tidak sesuai | `FormatException` dari `jsonDecode` | "Data dari server tidak dapat dibaca (format JSON tidak sesuai)." |
| Kegagalan lain | Cabang terakhir | "Terjadi kegagalan tak terduga. Coba lagi." |

Perilaku antarmuka:
- **Daftar (GET):** tiga kondisi dikendalikan `_sedangMemuat` dan `_pesanError`. Saat error tampil pesan beserta tombol **Coba Lagi** yang memanggil ulang `_muatData`. Tombol muat ulang pada AppBar dinonaktifkan selama memuat.
- **Form (POST):** selama `_sedangMengirim` bernilai `true`, tombol Kirim dan Batal dinonaktifkan (`onPressed: null`), field tidak dapat diedit, dan tombol menampilkan indikator berputar. Hal ini mencegah kirim ganda. Bila gagal, pesan error tampil pada form dan tombol aktif kembali.
- **Setelah `await`:** `if (!mounted) return;` mencegah pemanggilan `setState` atau `Navigator` pada halaman yang sudah ditutup.

## 4. Skenario Pengujian

| No. | Skenario | Cara memicu | Hasil yang diharapkan |
|:---:|:---------|:------------|:----------------------|
| 1 | Loading | Ubah `jedaSimulasiDetik` menjadi `3`, jalankan ulang | Indikator berputar tampil selama 3 detik, lalu daftar |
| 2 | Sukses | Jalankan dengan pengaturan normal | 10 kartu tampil dengan lokasi, catatan, dan nomor `#id` |
| 3 | Error 404 | Ubah `pathDaftar` menjadi `'/postsx'`, jalankan ulang | Pesan 404 dan tombol Coba Lagi |
| 4 | Retry | Kembalikan `pathDaftar` ke `'/posts'`, tekan Coba Lagi | Aplikasi memuat ulang dan menampilkan daftar |
| 5 | Offline | Matikan koneksi internet, tekan muat ulang | Pesan "Tidak dapat terhubung ke server" |
| 6 | Validasi form | Tekan Kirim dengan field kosong | Pesan validator tampil, tidak ada permintaan HTTP |
| 7 | POST sukses | Isi form lengkap, tekan Kirim (gunakan jeda 3 detik untuk melihat tombol nonaktif) | Tombol nonaktif dan berputar, lalu `SnackBar`, kembali ke daftar, item `#101` di atas |
| 8 | POST gagal | Matikan internet, tekan Kirim | Pesan error pada form, tombol aktif kembali |

## 5. Keterbatasan

- Belum ada autentikasi: pekerja diwakili konstanta `pekerjaIdSimulasi`.
- Data tidak dipersistenkan oleh API tiruan, dan isi `title` serta `body` berupa teks acak.
- Jam masuk, jam pulang, dan status absen belum ada pada kontrak API ini; kontrak nyata akan disusun pada Milestone M5 bersama backend.

---
