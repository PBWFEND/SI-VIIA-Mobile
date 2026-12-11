# Bug Report - SiRuang Kampus

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Tugas:** 13 - Test Case dan Bug Fixes  
**Nama:** Dede Dian Permana  
**NIM:** 230660221010  
**Kelas:** SI-VIIA

## 1. Identitas Bug

| Bagian | Isi |
|---|---|
| ID Bug | BUG-01 |
| Nama Bug | Dokumen lama tetap tampil setelah pemilihan dokumen baru gagal |
| Fitur | File Picker - Lampiran Dokumen |
| Prioritas | Sedang |
| Status | Sudah diperbaiki |

## 2. Skenario Reproduksi

1. Buka halaman Lampiran Dokumen pada aplikasi SiRuang Kampus.
2. Pilih dokumen PDF yang valid dengan ukuran kurang dari 5 MB.
3. Pastikan nama dan ukuran dokumen muncul pada halaman.
4. Pilih dokumen PDF lain yang ukurannya lebih dari 5 MB.
5. Perhatikan tampilan setelah aplikasi menampilkan pesan kesalahan.

## 3. Expected Result

Ketika pemilihan dokumen baru gagal, dokumen sebelumnya tidak lagi ditampilkan sebagai dokumen terpilih yang aktif. Aplikasi harus menampilkan pesan kesalahan sesuai penyebab kegagalan dan menyediakan tombol Coba Lagi.

## 4. Actual Result Sebelum Perbaikan

Aplikasi menampilkan pesan kesalahan bahwa ukuran dokumen maksimal 5 MB, tetapi nama dan ukuran dokumen sebelumnya masih muncul pada halaman.

Kondisi ini dapat membingungkan pengguna karena dokumen lama masih terlihat seolah-olah menjadi pilihan aktif.

## 5. Dugaan Penyebab

Pada bagian catch di file `lib/halaman_file_picker.dart`, aplikasi hanya memperbarui pesan kesalahan dan status. Variabel `_fileTerpilih` dan `_ukuranFile` tidak dibersihkan ketika terjadi kegagalan pemilihan dokumen.

Akibatnya, informasi dokumen sebelumnya masih tersimpan pada state halaman dan tetap ditampilkan.

## 6. Perbaikan

Bagian penanganan error diperbaiki dengan menghapus informasi dokumen lama ketika pemilihan dokumen gagal:

- `_fileTerpilih` diatur menjadi `null`.
- `_ukuranFile` tidak lagi digunakan setelah refaktor model dokumen.
- Pesan error ditampilkan tanpa awalan `Exception:`.
- Dependency FileService dibuat dapat diganti dengan service tiruan agar halaman dapat diuji secara otomatis.

Perbaikan diterapkan pada:

- `lib/halaman_file_picker.dart`
- `lib/services/file_service.dart`

## 7. Test Regresi

Pengujian regresi dilakukan melalui file `test/halaman_file_picker_test.dart`.

| ID Test | Skenario | Hasil |
|---|---|---|
| TC-17 | Dokumen lama berhasil dipilih, kemudian pemilihan dokumen baru menghasilkan error. | Lulus. Dokumen lama hilang dan pesan error muncul. |
| TC-18 | Dokumen lama berhasil dipilih, kemudian pemilihan berikutnya dibatalkan. | Lulus. Dokumen lama tetap ditampilkan. |

## 8. Hasil Verifikasi

Pengujian otomatis keseluruhan dilakukan dengan perintah:

`flutter test`

Hasil:

**20 tests passed.**

Pemeriksaan kode dilakukan menggunakan:

`flutter analyze`

Hasil:

**No issues found!**

Dengan demikian, BUG-01 telah diperbaiki dan pengujian regresi berhasil memastikan perilaku aplikasi sesuai harapan.
