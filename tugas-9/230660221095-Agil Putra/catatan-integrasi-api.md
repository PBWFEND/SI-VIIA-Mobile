# Catatan Integrasi API — Tugas 9

## 1. Endpoint yang Digunakan
| Operasi | Metode HTTP | URL Endpoint | Payload Request |
|:--------|:-----------|:-------------|:----------------|
| Ambil daftar peminjaman | GET | `https://jsonplaceholder.typicode.com/posts` | — |
| Kirim peminjaman baru | POST | `https://jsonplaceholder.typicode.com/posts` | `{"title": "Lab Komputer 1", "body": "Belajar Kelompok", "userId": 1}` |

## 2. Struktur Model Data
| Field | Tipe Dart | Key JSON | Sumber Nilai |
|:------|:----------|:---------|:-------------|
| id | int | `"id"` | Server |
| namaRuang | String | `"title"` | Server / Input Form |
| keterangan | String | `"body"` | Server / Input Form |
| status | String | `"status"` | Server (default: "Menunggu") |

## 3. Penanganan Error
- Setiap pemanggilan HTTP dibungkus dengan `try-catch`.
- Menggunakan `.timeout(const Duration(seconds: 10))` untuk mencegah loading tanpa henti.
- `TimeoutException` ditangkap khusus untuk memberikan pesan "Koneksi terputus: waktu tunggu habis".
- Antarmuka menampilkan pesan error yang ramah pengguna dan tombol **Coba Lagi**.
- Tombol "Kirim Pengajuan" dinonaktifkan (onPressed: null) selama proses POST berlangsung untuk mencegah duplikasi data.