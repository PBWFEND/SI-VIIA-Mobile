# Tugas 10 — Integrasi Data dan Proses Bisnis

| | |
|:--|:--|
| **Aplikasi** | Absensi Pekerja DAMRI |
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Absensi pekerja di lingkungan Perum DAMRI (sama dengan Tugas 1–9) |
| **Proses bisnis** | Daftar pengajuan izin pekerja: nama pemohon digabung dengan perihal dan status pengajuan |

## Deskripsi Singkat

Aplikasi menampilkan satu daftar ringkas pengajuan izin yang memuat **nama pemohon**, perihal, dan status. Nama pemohon berasal dari endpoint pekerja, sedangkan perihal dan status berasal dari endpoint pengajuan. `IntegrasiService` mengambil kedua endpoint, mengurai JSON menjadi model Dart, menggabungkannya berdasarkan identifier `userId`, menerapkan aturan proses bisnis, lalu mengembalikan `List<PengajuanRingkas>`. Halaman tidak memuat kode HTTP maupun parsing JSON dan membedakan empat kondisi: loading, data, kosong, dan error dengan tombol Coba Lagi.

## 1. Endpoint dan Metode HTTP

API yang dipakai adalah **JSONPlaceholder**, API simulasi untuk latihan.

| Data | Metode | URL | Dipakai sebagai |
|:-----|:-------|:----|:----------------|
| Pekerja | `GET` | `https://jsonplaceholder.typicode.com/users` | Sumber nama pemohon |
| Pengajuan izin | `GET` | `https://jsonplaceholder.typicode.com/todos` | Sumber perihal dan status pengajuan |

Kedua request diperiksa status code-nya (`200` diharapkan), dibatasi `timeout` 10 detik, dan dibungkus `try-catch`.

## 2. Pemetaan Field JSON ke Model Dart

**`DataPengguna`** (endpoint `/users`):

| Key JSON | Field Dart | Tipe | Nilai bawaan bila hilang |
|:---------|:-----------|:-----|:-------------------------|
| `id` | `id` | `int` | `0` |
| `name` | `nama` | `String` | `'Tanpa nama'` |

**`DataPengajuan`** (endpoint `/todos`):

| Key JSON | Field Dart | Tipe | Nilai bawaan bila hilang |
|:---------|:-----------|:-----|:-------------------------|
| `id` | `id` | `int` | `0` |
| `userId` | `userId` | `int` | `0` |
| `title` | `perihal` | `String` | `'Tanpa perihal'` |
| `status` (bila ada) atau `completed` | `status` | `StatusPengajuan` | `menunggu` |

**`PengajuanRingkas`** (model tampilan, hasil gabungan): `id`, `namaPemohon`, `perihal`, `status`.

## 3. Identifier Penghubung

`todos.userId` = `users.id`. Service membuat kamus `id pekerja -> nama` dari endpoint pekerja, lalu mencarinya untuk setiap pengajuan. Bila identifier tidak ditemukan, nama ditampilkan sebagai `Pekerja #<id>` sehingga daftar tidak gagal.

## 4. Aturan Proses Bisnis

Aturan diletakkan di model dan service, bukan di widget, agar perubahan aturan cukup diperiksa pada satu tempat.

| No. | Aturan | Letak |
|:---:|:-------|:------|
| 1 | Status pengajuan: bila server mengirim key `status`, nilainya dipakai; bila tidak (API simulasi), `completed: true` menjadi **disetujui** dan selain itu **menunggu** | `DataPengajuan._tentukanStatus` |
| 2 | Tiap pekerja ditampilkan maksimal 2 pengajuan agar daftar ringkas | `IntegrasiService._gabung` |
| 3 | Pengajuan berstatus **menunggu** ditampilkan paling atas karena membutuhkan keputusan atasan, lalu disetujui, lalu ditolak | `IntegrasiService._gabung` |

## 5. Alasan Penggunaan `Future.wait`

Request pekerja dan request pengajuan **tidak saling bergantung**: permintaan pengajuan tidak memerlukan hasil permintaan pekerja untuk dibentuk. Karena itu keduanya dijalankan bersamaan dengan `Future.wait`, sehingga waktu tunggu mengikuti request yang paling lambat, bukan jumlah keduanya. Penggabungan dilakukan setelah keduanya selesai. Bila salah satu gagal, `Future.wait` ikut gagal dan pesan error menyebut data mana yang bermasalah (pekerja atau pengajuan izin). Seandainya request kedua membutuhkan identifier dari hasil request pertama, keduanya harus dijalankan berurutan.

## 6. Diagram Alur Request dan Response

```mermaid
flowchart LR
    H["HalamanIntegrasi<br>(widget)"] -->|"1. ambilDataTerintegrasi()"| S["IntegrasiService"]
    S -->|"2a. GET /users"| U["Endpoint pekerja"]
    S -->|"2b. GET /todos"| T["Endpoint pengajuan"]
    U -->|"JSON array"| S
    T -->|"JSON array"| S
    S --> M["3. fromJson:<br>DataPengguna, DataPengajuan"]
    M --> G["4. Gabung berdasarkan<br>todos.userId = users.id"]
    G --> R["5. Aturan proses:<br>maks 2 per pekerja,<br>menunggu di atas"]
    R -->|"List PengajuanRingkas"| H
```

Diagram lengkap (sequence, state halaman, dan relasi model) ada di [`diagram-integrasi.md`](diagram-integrasi.md).

## 7. Struktur Proyek

```text
lib/
├── main.dart                         # aplikasi dan tema
├── models/
│   ├── data_pengguna.dart            # DataPengguna
│   ├── data_pengajuan.dart           # DataPengajuan + enum StatusPengajuan
│   └── pengajuan_ringkas.dart        # model tampilan hasil gabungan
├── services/
│   └── integrasi_service.dart        # HTTP, parsing, gabung, aturan proses, error
└── pages/
    └── halaman_integrasi.dart        # tampilan: loading, data, kosong, error
```

## 8. Cara Menjalankan

```bash
# dari folder proyek Flutter yang sudah berisi lib/ ini
flutter pub get
flutter analyze
flutter run -d chrome
```

Dependensi `http` tercatat pada [`pubspec.yaml`](pubspec.yaml). Aplikasi diuji pada target web (Chrome).

## 9. Skenario Pengujian

| No. | Skenario | Cara memicu | Hasil yang diharapkan | Hasil uji |
|:---:|:---------|:------------|:----------------------|:----------|
| 1 | Loading | Ubah `jedaSimulasiDetik` menjadi `3` | Indikator berputar tampil 3 detik | [isi setelah uji] |
| 2 | Sukses | Jalankan normal | 20 pengajuan dengan nama pemohon; yang menunggu di atas | [isi setelah uji] |
| 3 | Penggabungan | Periksa beberapa kartu | Nama pemohon sesuai `userId` pengajuan (bukan "Pekerja #n") | [isi setelah uji] |
| 4 | Data kosong | Ketuk filter **Ditolak** | Pesan "Tidak ada pengajuan dengan status ini." tanpa tombol Coba Lagi | [isi setelah uji] |
| 5 | Error endpoint pengajuan | Ubah `pathPengajuan` menjadi `'/todosx'` | Pesan "Data pengajuan izin tidak dapat dimuat: tidak ditemukan di server (404)." + Coba Lagi | [isi setelah uji] |
| 6 | Error endpoint pekerja | Ubah `pathPengguna` menjadi `'/usersx'` | Pesan yang menyebut data **pekerja** | [isi setelah uji] |
| 7 | Retry | Kembalikan path, tekan Coba Lagi | Data dimuat ulang dan tampil | [isi setelah uji] |
| 8 | Offline | Matikan internet, tekan muat ulang | Pesan "Tidak dapat terhubung ke server" | [isi setelah uji] |

## 10. Batasan API Simulasi

- JSONPlaceholder tidak memiliki field domain absensi atau izin. Endpoint `/todos` dipakai sebagai pengganti data pengajuan, dengan `title` sebagai perihal dan `completed` sebagai pengganti status persetujuan; isi `title` berupa teks acak.
- Status **ditolak** tidak pernah muncul dari API simulasi (hanya disetujui dan menunggu), tetapi tetap didukung model dan filter agar siap untuk backend nyata yang mengirim key `status`.
- Data hanya dibaca (`GET`); pengajuan baru dan keputusan atasan belum diimplementasikan.
- Tidak ada token, kredensial, atau data pribadi pada source code.

---

