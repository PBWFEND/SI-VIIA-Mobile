# Ringkasan Integrasi — SI Perpustakaan Kampus

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA

## Ringkasan Komponen Terintegrasi

| Bagian | Isi |
|:-------|:----|
| **Nama alur** | Pengajuan, Pemantauan, dan Verifikasi Status Peminjaman Buku |
| **Halaman yang terlibat** | `HalamanUtamaPerpustakaan` (Daftar, Filter Status, Panel/Sheet Detail) dan `HalamanFormPengajuan` (Input Bervalidator & Simulasi Lampiran). |
| **Model data yang dipakai** | Kelas tunggal `PengajuanBuku` dengan kunci unik `id` (`PMJ-2026-xxx`) serta method `copyWith()` pada `lib/models/pengajuan_buku_model.dart`. |
| **Status yang dipakai** | `enum StatusPengajuan` (`menunggu`, `disetujui`, `ditolak`) beserta label tampilan yang seragam di daftar, chip filter, dan panel detail. |
| **Fitur yang terintegrasi** | 1) Validasi input & sesi keamanan token (Tugas 12); 2) Lampiran ukuran foto kondisi buku (Tugas 11); 3) Daftar pengajuan, filter status, detail item berdasarkan `id`, ubah status verifikasi, dan hapus item (Tugas 7–13). |
| **Batasan yang masih ada** | Penyimpanan data menggunakan state memori terpusat pada `PerpustakaanIntegrasiService` karena backend REST API produksi kampus belum tersedia. |

## Diagram Alur Data dan Navigasi

```mermaid
flowchart LR
    A[HalamanUtamaPerpustakaan<br/>Daftar & Filter Status] -->|Tap item dengan id| B[Panel / Sheet Detail<br/>PengajuanBuku id]
    B -->|Ubah Status id| C[PerpustakaanIntegrasiService<br/>Single Source of Truth]
    A -->|Tap FAB Ajukan Pinjam| D[HalamanFormPengajuan<br/>PengajuanValidator]
    D -->|Valid & HTTPS Ready| C
    C -->|Kembalikan PengajuanBuku baru| A