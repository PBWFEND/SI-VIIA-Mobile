# Hubungan Kebutuhan dan Implementasi RuangKita

## 1. Tabel Pemetaan Kebutuhan

| Kebutuhan | Wujud pada aplikasi | Status | Catatan |
|:--|:--|:--|:--|
| Melihat daftar peminjaman | Halaman utama dengan `ListView.builder` | Selesai | Sumber data `GET /posts`, bukti `tc01-daftar.png` |
| Mengirim pengajuan baru | Form "Tambah Peminjaman" dan tombol kirim | Selesai | Validasi `tc02`, pengiriman `tc03` |
| Memeriksa isian sebelum dikirim | `TextFormField` dengan fungsi validator | Selesai | Pesan kesalahan tampil di bawah field |
| Menangani gangguan koneksi | Pesan kesalahan dan tombol "Coba Lagi" | Selesai | Terlihat pada `tc05-error.png` |
| Menyesuaikan tata letak | `LayoutBuilder` dua kolom dan satu kolom | Selesai | Terlihat pada `tc04-responsif.png` |
| Operasi data lokal (Tugas 7) | Berkas `crud-lokal.dart` | Belum terhubung ke `main.dart` | Tersedia tetapi tidak dipanggil layar utama |
| Lampiran foto (Tugas 11) | `halaman-fitur.dart` | Belum terhubung ke `main.dart` | Fitur ada namun tidak aktif di alur utama |
| Validasi HP dan durasi (Tugas 12) | `halaman-validasi.dart` | Belum terhubung ke `main.dart` | Belum masuk alur utama |
| Pencegahan pengiriman ganda (Tugas 13) | Status `_sedangMenyimpan` | Belum terhubung ke `main.dart` | Diterapkan pada halaman validasi |

## 2. Gambaran Arsitektur

```mermaid
flowchart TB
  Tampilan[Halaman dan Form] --> Status[State halaman / setState]
  Status --> Layanan[PeminjamanService]
  Layanan --> Server[REST API JSONPlaceholder]
```

## 3. Pertimbangan Teknis

1. **Kebutuhan:** Data peminjaman perlu terbaca oleh lebih dari satu pengguna.  
   **Pilihan:** Berkomunikasi dengan REST API melalui paket `http`.  
   **Alasan:** Data pada perangkat sendiri tidak dapat dijangkau pengguna lain.  
   **Dampak:** Aplikasi memerlukan jaringan dan harus menyiapkan kondisi memuat maupun gagal.

2. **Kebutuhan:** Isian yang tidak sah tidak boleh diteruskan ke server.  
   **Pilihan:** Menggunakan `Form`, `GlobalKey<FormState>`, dan validator pada masing-masing `TextFormField`.  
   **Alasan:** Pengguna memperoleh peringatan secara langsung.  
   **Dampak:** Aturan validasi perlu selaras dengan pemeriksaan di sisi server.

3. **Kebutuhan:** Kenyamanan tampilan di layar sempit maupun lebar.  
   **Pilihan:** Ambang 720 piksel pada `LayoutBuilder`.  
   **Alasan:** Penentuan tata letak berdasarkan ruang yang tersedia, bukan jenis perangkat.  
   **Dampak:** Pengujian dilakukan pada beberapa ukuran jendela, seperti tampak di `tc04-responsif.png`.