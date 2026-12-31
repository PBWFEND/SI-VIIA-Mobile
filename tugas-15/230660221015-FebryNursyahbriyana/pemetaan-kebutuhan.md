# Pemetaan Kebutuhan — KampusFood

## 1. Pemetaan Kebutuhan ke Fitur/Halaman

| Kebutuhan | Fitur atau halaman | Status | Alasan atau catatan |
|:----------|:------------------|:-------|:-------------------|
| Melihat daftar pesanan/mitra | Halaman utama (`ListView.builder`) | Selesai | Data dari `GET /posts`, dibuktikan `tc01-daftar.png` |
| Mengajukan pesanan baru | Form "Tambah Pesanan" + tombol Kirim | Selesai | Validasi (`tc02`), POST sukses (`tc03`) |
| Validasi input sebelum kirim | `TextFormField` dengan validator | Selesai | Pesan "Mitra wajib diisi" & "Item wajib diisi" |
| Penanganan error koneksi | Pesan error + tombol "Coba Lagi" | Selesai | Dibuktikan `tc05-error.png` |
| Tata letak responsif | `LayoutBuilder` 2 kolom ↔ 1 kolom | Selesai | Dibuktikan `tc04-responsif.png` |
| CRUD lokal (Tugas 7) | Halaman daftar + dialog hapus | Belum diuji di layar Integrated | Tersedia di file `crud-lokal.dart`, tidak dipanggil `main.dart` saat ini |
| Melampirkan foto bukti (Tugas 11) | `image_picker` | Belum diuji di layar Integrated | Tersedia di `halaman-fitur.dart` |
| Validasi Nomor HP & Durasi (Tugas 12) | `halaman-validasi.dart` | Belum diuji di layar Integrated | File tersedia, tidak dipanggil `main.dart` saat ini |
| Mencegah double submit (Tugas 13) | State `_sedangMenyimpan` | Belum diuji di layar Integrated | Diterapkan di `halaman-validasi.dart` |

## 2. Diagram Arsitektur

```mermaid
flowchart TB
  UI[Halaman Utama / Form] --> STATE[State Halaman / setState]
  STATE --> SERVICE[KampusFoodService]
  SERVICE --> API[REST API JSONPlaceholder]
```

## 3. Keputusan Teknis Utama

1. **Kebutuhan:** Data pesanan perlu dilihat banyak pengguna.
   **Keputusan:** Memakai REST API (`GET`/`POST`) lewat package `http`.
   **Alasan:** Data lokal perangkat tidak bisa diakses pengguna lain.
   **Konsekuensi:** Aplikasi butuh koneksi internet dan penanganan loading/error/timeout.

2. **Kebutuhan:** Mencegah data tidak valid terkirim ke server.
   **Keputusan:** Memakai `Form` + `GlobalKey<FormState>` dan validator pada tiap `TextFormField`.
   **Alasan:** Memberi umpan balik cepat ke pengguna.
   **Konsekuensi:** Aturan validasi harus konsisten dengan backend (validasi server tetap wajib).

3. **Kebutuhan:** Tampilan nyaman di layar lebar maupun sempit.
   **Keputusan:** Memakai `LayoutBuilder` dengan ambang 720px.
   **Alasan:** Menentukan tata letak berdasarkan ruang tersedia, bukan jenis perangkat.
   **Konsekuensi:** Perlu diuji pada beberapa ukuran jendela (`tc04-responsif.png`).