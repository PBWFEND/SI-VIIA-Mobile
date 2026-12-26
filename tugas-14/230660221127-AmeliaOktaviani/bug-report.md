# Bug Report — Tugas 13

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA  
**Aplikasi:** Penjualan Warung

## 1. Identitas Bug

**ID Bug:** BUG-001  
**Judul:** Status stok habis tidak ditampilkan ketika jumlah stok nol.  
**Jenis:** Kesalahan logika kondisi (*conditional logic*).  
**Status:** Diperbaiki.

Bug ini merupakan simulasi regresi yang sengaja diperkenalkan sementara untuk menguji proses debugging dan pengujian ulang.

## 2. Langkah Reproduksi

1. Buka file `lib/main.dart`.
2. Ubah kondisi pemeriksaan stok dari `barang.stok == 0` menjadi `barang.stok < 0`.
3. Jalankan perintah `flutter test`.
4. Periksa hasil pengujian TC-09.

## 3. Hasil yang Diharapkan

Ketika jumlah stok barang bernilai 0, aplikasi menampilkan status **Habis**.

## 4. Hasil Aktual

Pengujian TC-09 gagal karena teks `Habis` tidak ditemukan. Hasil pengujian menunjukkan bahwa tidak ada widget yang cocok dengan teks tersebut.

## 5. Analisis Penyebab

Kesalahan terjadi karena operator perbandingan kondisi diubah dari `==` menjadi `<`.

Kondisi `barang.stok < 0` hanya terpenuhi ketika stok kurang dari nol. Akibatnya, stok bernilai 0 tidak dikenali sebagai kondisi stok habis.

## 6. Perbaikan

Kondisi dikembalikan menjadi:

```dart
if (barang.stok == 0) {
  return 'Habis';
}
```

Dengan kondisi tersebut, barang yang memiliki stok nol kembali ditampilkan dengan status Habis.

## 7. Pengujian Regresi

Pengujian regresi dilakukan menggunakan test case TC-09, yaitu memastikan stok nol menampilkan status Habis.

Setelah perbaikan, perintah `flutter test` dijalankan kembali.

**Hasil:** 9 pengujian berhasil (`All tests passed!`).

## 8. Kesimpulan

Simulasi bug berhasil menunjukkan bahwa kesalahan operator perbandingan dapat menyebabkan fitur menampilkan hasil yang tidak sesuai. Setelah kondisi diperbaiki, pengujian regresi berhasil dan seluruh sembilan pengujian otomatis dinyatakan lulus.