# Ringkasan Integrasi

## Alur utama

Alur utama aplikasi Glazent.pro (Tugas 14) menggabungkan fitur-fitur dari pertemuan sebelumnya menjadi satu alur yang dapat dijalankan dari awal sampai akhir:

1. **Daftar pesanan terintegrasi** (Tugas 10) — memuat data pelanggan, pesanan, dan progres secara paralel (`Future.wait`) lalu menggabungkannya menjadi `PesananRingkas`.
2. **Form pengajuan validasi & keamanan** (Tugas 12) — pengguna membuat pengajuan baru; data divalidasi, disanitasi, lalu hasilnya dikembalikan ke daftar.
3. **Bukti pekerjaan + tandai selesai** (Tugas 11) — pengguna membuka detail pesanan, melampirkan foto sebelum/sesudah, lalu menandai pekerjaan selesai sehingga status pada daftar ikut berubah.

Diagram alur:

```mermaid
flowchart LR
    A[Halaman Daftar Pesanan] -->|Buat Pengajuan / ikon form| B[Form Pengajuan Aman]
    B -->|validasi lolos + kirim simulasi HTTPS| C[HasilPengajuan dikembalikan]
    C -->|setState tambah item| A
    A -->|ketuk KartuPesanan| D[Halaman Bukti Pekerjaan]
    D -->|pilih foto sebelum & sesudah| D
    D -->|Tandai Selesai| E[onSelesai callback]
    E -->|setState status = selesai| A
    A -->|filter status| A
    A -->|muat ulang| F[IntegrasiService.ambilDataTerintegrasi]
    F --> A
```

## Ringkasan komponen

| Bagian | Isi |
|:-------|:----|
| Nama alur | Pengajuan layanan → daftar terintegrasi → bukti pekerjaan → selesai |
| Halaman yang terlibat | `HalamanDaftarPesanan` (`lib/main.dart`), `HalamanValidasiPesanan` (`lib/halaman-validasi-pesanan.dart`), `HalamanBuktiPekerjaan` (`lib/halaman-bukti-pekerjaan.dart`) |
| Model data yang dipakai | `PesananRingkas` (`lib/models/pesanan_ringkas.dart`), `HasilPengajuan` (hasil form), `DataPelanggan/DataPesanan/DataProgres` (sumber API) |
| Status yang dipakai | `enum StatusPesanan { menunggu, dijadwalkan, selesai }` (satu sumber di `pesanan_ringkas.dart`) |
| Fitur yang terintegrasi | (1) Integrasi 3 endpoint + gabung data, (2) Form validasi/sanitasi/HTTPS-simulasi, (3) Bukti foto kamera/galeri + tandai selesai, (4) Filter status daftar |
| Batasan yang masih ada | Data API simulasi (jsonplaceholder); pengajuan baru hanya tersimpan di state (belum ke server); foto hanya di memori sesi; tidak ada autentikasi/token nyata; build APK diuji sebatas ketersediaan toolchain di mesin |

## Kontrak data dan status

- **Identifier utama:** `PesananRingkas.id` (int) dipakai untuk membuka bukti pekerjaan dan memperbarui status saat "Tandai Selesai".
- **Sumber status tunggal:** `StatusPesanan` (enum) dipakai oleh service (`IntegrasiService.tentukanStatus`), daftar (`KartuPesanan`/`ChipStatus`/filter), dan detail (status awal "dijadwalkan/selesai").
- **Alur data form → daftar:** `HalamanValidasiPesanan` memvalidasi field (nama, email, layanan, tanggal, catatan), melakukan sanitasi `trim`, lalu `Navigator.pop(HasilPengajuan)`. `HalamanDaftarPesanan._bukaFormPengajuan()` menerima hasil dan membuat `PesananRingkas` baru dengan `status = StatusPesanan.menunggu`, lalu `setState` menambahkannya ke daftar (langsung terlihat).
- **Alur daftar → detail → daftar:** `HalamanDaftarPesanan._bukaBuktiPekerjaan()` mengirim `onSelesai` callback; callback memanggil `_tandaiPesananSelesai(id)` yang `setState` mengganti item berdasarkan `id`.

## Perbaikan integrasi yang diterapkan (Tugas 14)

1. Form pengajuan dihubungkan ke daftar: submit valid mengembalikan `HasilPengajuan` dan menambah item baru ke daftar (sebelumnya form hanya reset lokal).
2. Tombol aksi utama "Buat Pengajuan" (FAB) ditambahkan pada daftar; state kosong juga menyediakan aksi buat pengajuan.
3. Filter status (Semua/Menunggu/Dijadwalkan/Selesai) memakai `StatusPesanan` yang sama, dengan keadaan "filter kosong" yang jelas.
4. Form dibuat responsif (dua kolom pada layar lebar) dan menambah field "Jenis layanan" agar data pengajuan konsisten dengan model pesanan.
5. Touch target tombol submit diperjelas (`height: 48`) dan aksi utama daftar mudah dijangkau.
