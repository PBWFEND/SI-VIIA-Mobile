# Dokumen Kebutuhan dan User Flow — RuangKita

## 1. Deskripsi Aplikasi
**RuangKita** adalah aplikasi mobile yang dirancang untuk mempermudah mahasiswa dalam mengajukan peminjaman ruang kelas atau laboratorium di lingkungan kampus. Masalah utama saat ini adalah proses peminjaman yang masih manual (harus datang ke loket atau via pesan WhatsApp), sehingga sering terjadi bentrokan jadwal dan mahasiswa kesulitan memantau status pengajuan mereka. Solusi ini cocok berbentuk aplikasi mobile karena mahasiswa dapat mengecek ketersediaan ruangan dan mengajukan pinjaman secara **spontan** dari mana saja (konteks bergerak), dengan **sesi penggunaan singkat** yang hanya membutuhkan beberapa ketukan jari.

## 2. User Persona

### Persona 1 — Rani — Mahasiswa
| Komponen | Isi |
|:---------|:----|
| Nama dan peran | Rani — Mahasiswa Tingkat Akhir |
| Tujuan | Meminjam ruang laboratorium untuk kegiatan belajar kelompok tanpa harus datang ke Gedung C. |
| Kendala | Jadwal kuliah sangat padat, sehingga hanya bisa mengurus peminjaman di sela-sela jam istirahat. |
| Perangkat dan konteks | Ponsel Android, digunakan di area kampus saat jam istirahat. |
| Frekuensi penggunaan | 1–2 kali per minggu (terutama saat mendekati ujian). |

### Persona 2 — Budi — Laboran
| Komponen | Isi |
|:---------|:----|
| Nama dan peran | Budi — Petugas Laboran / Admin Gedung |
| Tujuan | Mengelola dan menyetujui pengajuan peminjaman ruangan secara cepat dan terpusat. |
| Kendala | Mengurus persetujuan manual dari banyak kertas form yang sering tertumpuk atau hilang. |
| Perangkat dan konteks | Komputer Desktop (Web) atau Tablet di ruang administrasi. |
| Frekuensi penggunaan | Setiap hari kerja (2 kali pengecekan: pagi dan sore). |

## 3. Kebutuhan Fungsional

| ID | Rumusan Kebutuhan | Terkait Persona |
|:---|:------------------|:----------------|
| F-01 | Mahasiswa dapat melihat daftar ruang beserta status ketersediaannya. | Persona 1 |
| F-02 | Mahasiswa dapat mengajukan peminjaman ruang dengan mengisi tanggal, jam, dan keterangan. | Persona 1 |
| F-03 | Sistem dapat memvalidasi ketersediaan ruang untuk mencegah bentrokan jadwal. | Persona 1 |
| F-04 | Laboran dapat melihat daftar pengajuan peminjaman yang masuk. | Persona 2 |
| F-05 | Laboran dapat menyetujui atau menolak pengajuan peminjaman beserta catatan. | Persona 2 |
| F-06 | Mahasiswa dapat melihat status pengajuan (Menunggu, Disetujui, Ditolak). | Persona 1 |

## 4. Kebutuhan Nonfungsional

| ID | Kategori | Rumusan | Kriteria Terukur |
|:---|:---------|:--------|:-----------------|
| NF-01 | Kinerja | Daftar ruangan tampil dengan cepat saat aplikasi dibuka. | Daftar ruangan tampil kurang dari 3 detik pada jaringan kampus. |
| NF-02 | Keamanan | Fitur persetujuan hanya dapat diakses oleh pihak berwenang. | Hanya akun dengan *role* Laboran yang dapat mengakses tombol "Setujui". |

## 5. Prioritas Fitur (MoSCoW)

| Prioritas | ID Kebutuhan | Alasan |
|:----------|:-------------|:-------|
| Must have | F-01, F-02, F-04, F-05, F-06 | Fitur inti agar proses peminjaman dasar dapat berjalan dari pengajuan hingga persetujuan. |
| Should have | F-03 | Validasi bentrok jadwal otomatis sangat penting, namun bisa ditangani manual oleh laboran sementara jika waktu pengembangan terbatas. |
| Could have | - | Fitur notifikasi *push* ketika status berubah. |
| Won't have (saat ini) | - | Pembatalan peminjaman sepihak oleh mahasiswa (harus melalui laboran). |

## 6. User Flow — Alur Utama Mahasiswa

```mermaid
flowchart TD
    S(["Mulai: Mahasiswa membuka aplikasi"]) --> A["Halaman Utama:<br>Daftar Ruangan"]
    A --> B["Pilih salah satu ruangan"]
    B --> C["Halaman Form:<br>isi tanggal, jam, keterangan"]
    C --> D{"Validasi input<br>terisi semua?"}
    D -- "Tidak" --> E["Tampilkan pesan error form"]
    E --> C
    D -- "Ya" --> F["Cek ketersediaan ruang"]
    F --> G{"Jadwal<br>bentrok?"}
    G -- "Ya" --> H["Tampilkan pesan:<br>Ruang sudah dipesan"]
    H --> B
    G -- "Tidak" --> I["Simpan pengajuan"]
    I --> J["Tampilkan status:<br>'Menunggu'"]
    J --> T(["Tujuan tercapai:<br>Pengajuan tercatat"])
```

## 7. Pemetaan Kebutuhan ke Antarmuka

```mermaid
| ID Kebutuhan | Rumusan (ringkas) | Prioritas | Halaman yang Memenuhi | Widget yang Direncanakan |
|:-------------|:------------------|:----------|:----------------------|:-------------------------|
| F-01 | Melihat daftar ruang | Must | Halaman Utama | `ListView.builder`, `Card`, `ListTile` |
| F-02 | Mengajukan peminjaman | Must | Halaman Form Pengajuan | `Scaffold`, `Column`, `TextFormField` |
| F-04 | Melihat daftar pengajuan (Laboran) | Must | Halaman Dashboard Laboran | `ListView.builder`, `ListTile` |
| F-05 | Menyetujui/menolak | Must | Halaman Detail Pengajuan | `Row`, `ElevatedButton` |
| F-06 | Melihat status pengajuan | Must | Halaman Riwayat Mahasiswa | `ListView.builder`, `Container` (sebagai badge status) |