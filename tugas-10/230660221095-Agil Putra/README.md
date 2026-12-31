# Tugas 10 — Integrasi Data dan Proses Bisnis (RuangKita)

| | |
|:--|:--|
| **Nama** | Agil Putra |
| **NIM** | 230660221095 |

## 1. Endpoint dan Penggabungan Data
Aplikasi mengambil data dari tiga endpoint JSONPlaceholder:
1. `GET /users` -> Data **Pengguna** (`id`, `name`).
2. `GET /posts` -> Data **Peminjaman** (`id`, `userId`).
3. `GET /albums` -> Data **Ruang** (`id`, `title`).

**Identifier Penggabung:**
- `userId` pada Peminjaman dicocokkan dengan `id` pada Pengguna.
- `roomId` (simulasi dari `id % 10 + 1`) pada Peminjaman dicocokkan dengan `id` pada Ruang.

**Future.wait:** Digunakan karena pengambilan data Pengguna, Peminjaman, dan Ruang tidak saling bergantung, sehingga dapat dijalankan secara bersamaan untuk menghemat waktu.

## 2. Pemetaan Model
| Model | Field | Key JSON | Sumber |
|:------|:------|:---------|:-------|
| Pengguna | id, nama | `id`, `name` | `/users` |
| Ruang | id, nama | `id`, `title` | `/albums` |
| Peminjaman | id, userId, roomId, status | `id`, `userId` | `/posts` |

## 3. Cara Menjalankan
1. `flutter pub get`
2. `flutter run -d chrome`