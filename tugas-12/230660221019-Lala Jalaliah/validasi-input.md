# Dokumentasi Validasi Input

## 1. Tujuan
Validasi input dilakukan untuk memastikan data yang dimasukkan pengguna sesuai dengan aturan sebelum diproses oleh aplikasi.

## 2. Daftar Validasi

| No | Input | Aturan Validasi Client | Validasi Server | Pesan Kesalahan |
|---|---|---|---|---|
| 1 | Judul surat | Wajib diisi, tidak boleh hanya spasi, maksimal 100 karakter | Belum diterapkan pada API demo | Judul surat wajib diisi / Judul surat maksimal 100 karakter |
| 2 | Pengirim | Wajib diisi, tidak boleh hanya spasi, maksimal 100 karakter | Belum diterapkan pada API demo | Pengirim wajib diisi / Nama pengirim maksimal 100 karakter |
| 3 | Status surat | Harus memilih status yang tersedia | Belum diterapkan pada API demo | Pilih status surat yang tersedia |
| 4 | Foto lampiran | Ukuran maksimal 5 MB, foto dibatalkan tidak diproses | Tidak diterapkan pada API demo | Ukuran foto melebihi 5 MB |
| 5 | Pencarian surat | Kata kunci digunakan untuk menyaring daftar surat dan boleh kosong | Tidak diperlukan karena pencarian dilakukan secara lokal | Tidak ada pesan kesalahan khusus |

## 3. Implementasi
Validasi judul, pengirim, dan status menggunakan class `SuratValidator` pada file `lib/validators/surat_validator.dart`.

Validasi formulir dipanggil melalui `Form` dan `GlobalKey<FormState>` pada halaman surat.

Pemeriksaan ukuran foto dilakukan pada `lib/services/foto_service.dart` dengan batas maksimal 5 MB.

## 4. Hasil Pengujian
- Validasi judul dan pengirim kosong berhasil.
- Validasi judul dan pengirim lebih dari 100 karakter berhasil.
- Validasi status diuji melalui unit test.
- Pengambilan foto dan preview berhasil dilakukan melalui Chrome.
- Pengujian foto yang melebihi 5 MB belum dilakukan.

## 5. Catatan
Validasi client-side tidak menggantikan validasi server-side. Aplikasi masih menggunakan JSONPlaceholder sebagai API demo sehingga validasi server pada backend sebenarnya belum diterapkan.
