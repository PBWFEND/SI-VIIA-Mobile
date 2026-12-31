# Tugas 10: Integrasi Data dan Proses Bisnis (KampusFood)

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA |
| **Project** | KampusFood (Multi-Vendor Food Ordering) |

## 1. Endpoint dan Penggabungan Data
Aplikasi mengambil data dari dua endpoint JSONPlaceholder:
1. `GET /posts` -> Sebagai data **Pesanan** (id, userId, title, body).
2. `GET /users` -> Sebagai data **Pelanggan** (id, name, email).

**Identifier Penggabung:** `userId` pada Pesanan dicocokkan dengan `id` pada Pelanggan.
**Future.wait:** Digunakan karena pengambilan data Pesanan dan Pelanggan tidak saling bergantung, sehingga dapat dijalankan secara bersamaan untuk menghemat waktu.

## 2. Pemetaan Model
| Model | Field | Key JSON | Sumber |
|:------|:------|:---------|:-------|
| Pelanggan | id | `id` | `/users` |
| Pelanggan | nama | `name` | `/users` |
| Pelanggan | email | `email` | `/users` |
| Pesanan | id | `id` | `/posts` |
| Pesanan | pelangganId | `userId` | `/posts` |
| Pesanan | namaMenu | `title` | `/posts` |

## 3. Batasan Simulasi
Karena menggunakan JSONPlaceholder, data nama menu dan detail berupa teks *dummy* (Lorem Ipsum). Pada backend nyata, endpoint akan mengarah ke `/api/pesanan` dan `/api/pelanggan`.