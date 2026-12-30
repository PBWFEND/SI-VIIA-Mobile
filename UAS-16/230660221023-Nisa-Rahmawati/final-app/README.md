# Tugas 14 — Integrasi Project dan Candidate Release (`1.0.0-rc.1`)

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA
- **Studi Kasus:** Sistem Informasi Perpustakaan Kampus

## 1. Deskripsi Rilis

Candidate Release `1.0.0-rc.1` menggabungkan seluruh modul utama dari Tugas 10–13 menjadi satu alur aplikasi terintegrasi:
- **Integrasi Data REST API (Tugas 10):** Pengambilan paralel data anggota (`/users`) dan transaksi peminjaman (`/todos`).
- **Detail & Navigasi Lintas Halaman:** Berbagi objek `DetailPeminjamanModel` berdasarkan `id` transaksi.
- **Fitur Perangkat & Validasi Keamanan (Tugas 11–13):** Pengunggahan dokumen administrasi perpustakaan (`file_picker`) yang dilindungi validasi input client dan penanganan error aman.
- **Penyempurnaan UI/UX:** Tata letak responsif untuk lebar `400 px` dan `900 px`, target sentuh minimal `48 px`, dan tema Material 3.

## 2. Struktur Folder Pengumpulan

```text
tugas-14/230660221023-Nisa-Rahmawati/
├── bukti-build/
│   └── hasil-build-dan-pengujian.md
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── anggota_model.dart
│   │   ├── berkas_pengajuan_model.dart
│   │   └── detail_peminjaman_model.dart
│   ├── pages/
│   │   ├── halaman_daftar_peminjaman.dart
│   │   ├── halaman_detail_peminjaman.dart
│   │   └── halaman_pengajuan_berkas.dart
│   ├── services/
│   │   ├── berkas_perangkat_service.dart
│   │   └── perpustakaan_integrasi_service.dart
│   └── validators/
│       └── perpustakaan_validator.dart
├── test/
│   └── integrasi_release_test.dart
├── .gitignore
├── README.md
├── catatan-rilis.md
├── checklist-uiux.md
├── jawaban-quiz-pertemuan-14.md
├── pubspec.yaml
├── refleksi.md
├── ringkasan-integrasi.md
└── skenario-uji-penerima.md