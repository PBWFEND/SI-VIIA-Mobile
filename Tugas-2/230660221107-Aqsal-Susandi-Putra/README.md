# Tugas 2 — Modul Hitung Nilai

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Skema penilaian** | Kedisiplinan kehadiran pekerja (domain absensi Perum DAMRI) |
| **Berkas kode** | [`hitung_nilai.dart`](hitung_nilai.dart) |

## Skema Penilaian

Lima komponen dengan total bobot 100. Skor maksimal tiap komponen sama dengan bobotnya.

| No. | Komponen | Bobot | Skor |
|:---:|:---------|:-----:|:----:|
| 1 | Kehadiran | 30 | 26 |
| 2 | Ketepatan absen masuk | 25 | 20 |
| 3 | Ketepatan absen pulang | 15 | 12 |
| 4 | Kelengkapan catatan absen | 15 | 11 |
| 5 | Kepatuhan prosedur izin | 15 | 12 |

Rata-rata skor dihitung dari jumlah seluruh skor dibagi jumlah komponen. Karena total bobot 100 dan ada 5 komponen, rata-rata maksimum adalah 20.

## Aturan Predikat

| Rata-rata skor | Predikat |
|:---------------|:---------|
| ≥ 17,0 | A (Sangat disiplin) |
| 15,0 sampai < 17,0 | B (Disiplin) |
| 12,0 sampai < 15,0 | C (Cukup disiplin) |
| < 12,0 | Perlu pembinaan |

## Cara Menjalankan

```bash
dart hitung_nilai.dart
```

## Hasil Keluaran

```text
Mata Kuliah : Pemrograman Aplikasi Bergerak
Skema       : Penilaian Kedisiplinan Kehadiran Pekerja (Absensi Perum DAMRI)

Daftar komponen:
1. Kehadiran                  bobot:  30  skor:  26
2. Ketepatan absen masuk      bobot:  25  skor:  20
3. Ketepatan absen pulang     bobot:  15  skor:  12
4. Kelengkapan catatan absen  bobot:  15  skor:  11
5. Kepatuhan prosedur izin    bobot:  15  skor:  12
Total bobot : 100 (valid)

Rata-rata skor : 16.2 (maksimum 20.0)
Predikat akhir : B (Disiplin)
```

## Refleksi

Sintaks yang paling sering saya salahgunakan adalah `var`, karena saya cenderung memakainya untuk semua variabel padahal sebagian besar nilainya tidak pernah berubah. Dalam modul ini hanya `totalSkor` dan `totalBobot` yang memang berubah sehingga pantas memakai `var`, sedangkan daftar komponen dan nilai tetap lebih tepat memakai `final` atau `const`. Kebiasaan itu muncul karena `var` terasa paling praktis ditulis, tetapi materi menegaskan bahwa `final` adalah pilihan default agar nilai tidak berubah tanpa sengaja.

---

