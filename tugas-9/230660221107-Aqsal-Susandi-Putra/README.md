# Tugas 9 — Implementasi Konsumsi REST API

| | |
|:--|:--|
| **Aplikasi** | Absensi Pekerja DAMRI |
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Absensi pekerja di lingkungan Perum DAMRI (sama dengan Tugas 1–8) |

## Deskripsi Singkat

Tugas ini memindahkan data absensi dari memori lokal ke layanan REST API. Lapisan service `AbsensiService` mengisolasi seluruh interaksi HTTP: `GET` untuk mengambil daftar dan `POST` untuk mengirim absen, lengkap dengan model `fromJson` yang aman terhadap null, `try-catch`, penanganan status code, dan batas waktu 10 detik. Antarmuka menangani tiga kondisi (loading, sukses, error dengan tombol Coba Lagi), dan form kirim absen menonaktifkan tombol selama pengiriman. API yang dipakai adalah JSONPlaceholder (API tiruan); detailnya ada pada catatan integrasi.

## Berkas

| Berkas | Isi |
|:-------|:----|
| [`service-api.dart`](service-api.dart) | Model, `fromJson`/`toJson`, `AbsensiService` (GET dan POST), `ApiException` |
| [`halaman-api.dart`](halaman-api.dart) | Halaman daftar tiga kondisi, form POST, tombol Coba Lagi |
| [`screenshot-loading.png`](screenshot-loading.png) | Indikator loading aktif |
| [`screenshot-sukses.png`](screenshot-sukses.png) | Data berhasil dimuat |
| [`screenshot-error.png`](screenshot-error.png) | Pesan error dan tombol Coba Lagi |
| [`catatan-integrasi-api.md`](catatan-integrasi-api.md) | Endpoint, struktur model, penanganan error, skenario pengujian |

## Bukti Eksekusi

**Loading:**

![Loading](screenshot-loading.png)

**Sukses:**

![Sukses](screenshot-sukses.png)

**Error:**

![Error](screenshot-error.png)

## Cara Menjalankan

```bash
flutter pub add http
# salin service-api.dart dan halaman-api.dart ke folder lib/, lalu:
flutter run -d chrome -t lib/halaman-api.dart
```

## Refleksi

Bagian yang paling sulit saya pahami adalah penanganan error, karena satu permintaan HTTP dapat gagal dengan banyak cara berbeda, yaitu waktu tunggu habis, jaringan terputus, status 404 atau 5xx, dan JSON yang tidak sesuai. Setiap kegagalan itu harus diterjemahkan menjadi pesan yang dipahami pengguna dan tampilan harus kembali ke keadaan yang dapat dicoba ulang, sementara kode asinkronnya juga harus memeriksa `mounted` sebelum memanggil `setState`. Karena itu saya memusatkan seluruh penanganan error pada kelas `AbsensiService` dan memakai satu jenis `ApiException` agar halaman cukup menampilkan pesannya.

---

