# HASIL PEMERIKSAAN DAN PENGUJIAN
## UAS-16 — Aplikasi Penjualan Warung

**Nama:** Amelia Oktaviani
**NIM:** 230660221127
**Kelas:** SI-VIIA
**Tanggal Pengujian:** 26 Desember 2026

---

## 1. Pemeriksaan Kode

**Perintah:**

```powershell
flutter analyze
```

**Hasil:**

```text
No issues found!
```

**Kesimpulan:** Pemeriksaan kode berhasil dilakukan dan tidak ditemukan masalah oleh Flutter Analyze.

---

## 2. Pengujian Widget

**Perintah:**

```powershell
flutter test
```

**Hasil:**

```text
00:21 +2: All tests passed!
```

**Kesimpulan:** Kedua pengujian widget berhasil dijalankan.

---

## 3. Rincian Skenario Pengujian

| Kode | Skenario | Hasil |
|---|---|---|
| TC-01 | Dashboard berhasil dibuka | Berhasil |
| TC-02 | Form tambah barang berhasil dibuka dan ditutup | Berhasil |

### TC-01 — Dashboard Berhasil Dibuka

Tujuan: Memastikan halaman utama aplikasi dapat ditampilkan.

Hasil yang diharapkan: Dashboard tampil dan tombol tambah barang tersedia.

Hasil aktual: Dashboard berhasil dibuka dan tombol tambah barang ditemukan.

Status: **Lulus**

### TC-02 — Form Tambah Barang Berhasil Dibuka dan Ditutup

Tujuan: Memastikan form tambah barang dapat ditampilkan dan ditutup kembali.

Hasil yang diharapkan: Form tampil ketika tombol tambah ditekan dan menghilang setelah tombol Batal ditekan.

Hasil aktual: Form berhasil ditampilkan dan ditutup kembali.

Status: **Lulus**

---

## 4. Kesimpulan Pengujian

Berdasarkan pemeriksaan dan pengujian yang dilakukan:

1. Flutter Analyze berhasil tanpa menemukan masalah.
2. Dua skenario pengujian widget berhasil dijalankan.
3. Dashboard dapat dibuka.
4. Form tambah barang dapat dibuka dan ditutup.

Dengan demikian, pemeriksaan dasar aplikasi Penjualan Warung telah berhasil dilakukan.
