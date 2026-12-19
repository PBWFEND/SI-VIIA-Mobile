# Pemetaan Kebutuhan dan Keputusan Teknis

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA

## 1. Pemetaan Kebutuhan ke Fitur / Halaman

| Kebutuhan | Fitur atau halaman | Status | Alasan atau catatan |
|:----------|:------------------|:-------|:--------------------|
| Pengguna dapat melihat daftar peminjaman buku mahasiswa | `HalamanDaftarPeminjaman` (`lib/pages/halaman_daftar_peminjaman.dart`) | Selesai | Memuat data paralel `/users` dan `/todos?_limit=12` lalu menggabungkannya dengan `DetailPeminjamanModel` |
| Pengguna dapat memfilter transaksi berdasarkan status | `ChoiceChip` filter pada `HalamanDaftarPeminjaman` | Selesai | Menyaring berdasarkan `StatusTransaksiPustaka` (`dipinjam`, `menungguVerifikasiBerkas`, `bebasPustakaTerverifikasi`) |
| Pengguna dapat melihat detail transaksi berdasarkan ID | `HalamanDetailPeminjaman` (`lib/pages/halaman_detail_peminjaman.dart`) | Selesai | Diverifikasi melalui `test/integrasi_release_test.dart` |
| Pengguna dapat mengisi formulir & mengunggah berkas administrasi | `HalamanPengajuanBerkas` (`lib/pages/halaman_pengajuan_berkas.dart`) | Selesai (state lokal) | Menggunakan `PerpustakaanValidator` dan `file_picker`; belum tersimpan ke database server |
| Tampilan menyesuaikan layar sempit dan lebar | `LayoutBuilder` & `ConstrainedBox` | Selesai | 1 kolom pada lebar `< 700 px`, grid 2 kolom pada `>= 700 px` (teruji di Chrome), serta `maxWidth: 720` pada halaman detail/form |

## 2. Diagram Arsitektur Project

```mermaid
flowchart TB
  UI[HalamanDaftarPeminjaman / Detail / Pengajuan] --> STATE[State halaman & Navigator push/pop]
  STATE --> MODEL[Model bersama: AnggotaModel, DetailPeminjamanModel, BerkasPengajuanModel]
  STATE --> VALIDATOR[PerpustakaanValidator]
  STATE --> SERVICE_API[PerpustakaanIntegrasiService]
  STATE --> SERVICE_FILE[BerkasPerangkatService]
  SERVICE_API --> API[REST API JSONPlaceholder]
  SERVICE_FILE --> PICKER[file_picker / penyimpanan perangkat]
```

## 3. Keputusan Teknis Utama

1. **Penggabungan REST API secara paralel:** Kebutuhan untuk menampilkan informasi peminjam (nama, NIM, email) bersamaan dengan data transaksi peminjaman diputuskan dengan menggunakan `Future.wait` pada `PerpustakaanIntegrasiService` untuk mengambil `/users` dan `/todos?_limit=12`. Alasan keputusan ini adalah mempercepat waktu muat dibandingkan pemanggilan berurutan dan memudahkan pemetaan `userId` ke `AnggotaModel`, namun konsekuensinya aplikasi bergantung pada ketersediaan jaringan sehingga jika gagal atau timeout akan tampil pesan error dengan tombol **Coba Lagi**.
2. **Satu model data bersama lintas halaman:** Kebutuhan agar perubahan status transaksi dan lampiran berkas dari halaman pengajuan langsung tercermin di halaman detail dan daftar diputuskan dengan menggunakan `DetailPeminjamanModel` yang diteruskan melalui `Navigator.push` dan dikembalikan melalui `Navigator.pop`. Alasan keputusan ini adalah menghindari duplikasi model dan mencegah ketidakkonsistenan data antarhalaman, namun konsekuensinya perubahan masih bersifat *in-memory* dan kembali ke data awal API saat aplikasi dimuat ulang.
3. **Pemisahan validasi input pada kelas khusus:** Kebutuhan untuk mencegah data tidak valid (NIM bukan 12 digit, email salah, durasi di luar 1–14 hari, atau berkas > 5 MB) masuk ke state transaksi diputuskan dengan menempatkan seluruh aturan validasi di `PerpustakaanValidator`. Alasan keputusan ini adalah agar aturan mudah dibaca, konsisten, dan dapat dipakai ulang di `Form` maupun `BerkasPerangkatService`, namun konsekuensinya penambahan jenis dokumen atau aturan baru perlu diperbarui pada satu file validator tersebut.