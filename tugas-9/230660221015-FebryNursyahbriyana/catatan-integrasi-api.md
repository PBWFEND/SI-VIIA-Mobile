# Catatan Integrasi API — Tugas 9

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA |
| **Project** | KampusFood (Multi-Vendor Food Ordering) |

## 1. Endpoint yang Digunakan

Karena backend asli KampusFood belum tersedia, pengujian dilakukan menggunakan endpoint simulasi dari JSONPlaceholder. Berikut adalah pemetaan endpoint yang digunakan:

| Operasi | Metode HTTP | URL Endpoint | Payload Request |
|:--------|:-----------|:-------------|:----------------|
| Ambil daftar pesanan | GET | `https://jsonplaceholder.typicode.com/posts` | — |
| Kirim pesanan baru | POST | `https://jsonplaceholder.typicode.com/posts` | `{"title": "Warteg Bu Budi", "body": "Nasi + Ayam Geprek", "userId": 1, "metodePengambilan": "ambil", "status": "menunggu"}` |

*(Catatan: Pada implementasi backend nyata, URL akan diubah menjadi `GET /api/pesanan` dan `POST /api/pesanan`).*

## 2. Struktur Model Data

Model data Dart dibuat menggunakan *factory constructor* `fromJson` agar tipe data aman (type-safe) dan memiliki penanganan nilai null (menggunakan `??`). Berikut adalah pemetaan field-nya:

| Field Model | Tipe Dart | Key JSON (Simulasi) | Sumber Nilai |
|:------------|:----------|:--------------------|:-------------|
| id | int | `"id"` | Server |
| namaMitra | String | `"title"` | Server / Input Form |
| itemPesanan | String | `"body"` | Server / Input Form |
| pelangganId | int | `"userId"` | Server / ID Mahasiswa |
| status | String | `"status"` | Server (default: `"menunggu"`) |
| metodePengambilan | String | `"metodePengambilan"` | Server / Input Form (ambil/antar) |

## 3. Penanganan Error

Strategi penanganan error dilakukan secara berlapis untuk mencegah aplikasi *crash* dan memberikan informasi yang jelas kepada pengguna:

1. **Pencegahan Unhandled Exception:** Seluruh pemanggilan `http.get` dan `http.post` dibungkus dalam blok `try-catch`.
2. **Batas Waktu (Timeout):** Diterapkan `.timeout(const Duration(seconds: 10))` pada setiap request untuk mencegah aplikasi menunggu selamanya jika server tidak merespons.
3. **Spesifik Error Jaringan:** 
   - Menangkap `TimeoutException` dengan pesan *"Koneksi terputus: waktu tunggu habis"*.
   - Menangkap `http.ClientException` dengan pesan *"Tidak dapat terhubung ke server"*.
4. **Validasi Status Code:** Memeriksa apakah `statusCode == 200` (untuk GET) atau `201/200` (untuk POST). Jika server mengembalikan kode error (4xx/5xx), aplikasi akan melempar pesan error yang sesuai.
5. **Umpan Balik UI:** Jika terjadi error, antarmuka akan menampilkan ikon peringatan, pesan error yang ramah pengguna, dan tombol **"Coba Lagi"** untuk memicu ulang proses `_muatData()`.

## 4. Keputusan Teknis

- **Pemisahan Logika (Service Layer):** Seluruh interaksi HTTP dan parsing JSON dipindahkan ke dalam class `KampusFoodService` pada file terpisah. Hal ini membuat widget UI (`halaman-api.dart`) tetap bersih dan hanya fokus pada tampilan.
- **Pencegahan Duplikasi (Double Submit):** Saat melakukan POST pesanan baru, tombol kirim diubah menjadi nonaktif (`onPressed: null`) dan menampilkan indikator loading. Ini mencegah pengguna menekan tombol berkali-kali yang dapat mengakibatkan pesanan ganda di server.
- **Pengecekan `mounted`:** Setelah fungsi `await` selesai, terdapat pengecekan `if (!mounted) return;` sebelum memanggil `setState`. Ini sangat penting untuk mencegah error jika pengguna menutup halaman saat proses pengambilan data masih berlangsung.