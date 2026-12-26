# Bug Report — Aplikasi Pengelolaan Surat Masuk UKM

## BUG-01 — Test TC-05 Gagal Menemukan Surat Baru

### 1. Deskripsi Masalah
Pada pengujian otomatis TC-05, test mengalami kegagalan ketika mencari surat yang baru ditambahkan. Surat sebenarnya berhasil ditambahkan, tetapi elemen surat belum ditemukan oleh pengujian.

### 2. Kondisi Pengujian
- **ID Test:** TC-05
- **Fitur:** Penambahan surat baru
- **Jenis Pengujian:** Flutter Widget Test
- **Komponen terkait:** `ListView.builder`

### 3. Langkah Reproduksi
1. Jalankan pengujian otomatis TC-05.
2. Buka form tambah surat.
3. Isi judul dan nama pengirim.
4. Tekan tombol Simpan.
5. Test langsung mencari surat yang baru ditambahkan.

### 4. Hasil yang Diharapkan
Surat baru berhasil ditambahkan dan dapat ditemukan pada daftar surat.

### 5. Hasil Aktual
Pengujian gagal menemukan surat baru karena item pada `ListView.builder` belum dibangun ketika belum masuk ke area tampilan.

### 6. Analisis Penyebab
`ListView.builder` menggunakan mekanisme pembangunan item secara dinamis. Item yang belum terlihat pada area tampilan belum tentu sudah dibangun sehingga tidak langsung dapat ditemukan oleh fungsi pencarian pada widget test.

### 7. Perbaikan
Perbaikan dilakukan dengan menambahkan langkah scroll pada pengujian sebelum memeriksa keberadaan surat baru.

Contoh kode perbaikan:

```dart
await tester.drag(
  find.byType(ListView),
  const Offset(0, -1000),
);
await tester.pumpAndSettle();
```

Dengan langkah tersebut, daftar digulir sehingga item surat baru masuk ke area tampilan dan dapat ditemukan oleh pengujian.

### 8. Hasil Setelah Perbaikan
Pengujian otomatis dijalankan kembali menggunakan perintah:

```powershell
flutter test ..\tugas-13\test
```

Hasil:
- Jumlah pengujian: 5
- Berhasil: 5
- Gagal: 0
- Status: All tests passed!

### 9. Kesimpulan
Masalah berhasil diperbaiki dengan menyesuaikan langkah pada kode pengujian otomatis. Perbaikan ini bukan perubahan pada fitur aplikasi, melainkan penyesuaian pengujian agar sesuai dengan mekanisme `ListView.builder`.

## Catatan Pengujian Lainnya

Berdasarkan pengujian manual yang telah dilakukan, beberapa fitur aplikasi juga telah diperiksa, yaitu:

- Validasi judul maksimal 100 karakter berjalan sesuai harapan.
- Daftar surat kosong berhasil ditampilkan.
- Foto berukuran lebih dari 5 MB berhasil ditolak.
- Foto berukuran di bawah 5 MB berhasil disimpan.
- Foto berhasil ditampilkan pada halaman Detail Surat.
- Pembatalan pemilihan foto melalui File Explorer tidak menyebabkan aplikasi mengalami crash.

Tidak ditemukan bug pada fitur-fitur tersebut selama pengujian yang telah dilakukan.

Pengujian penolakan izin kamera masih belum dilakukan karena pengujian melalui Chrome langsung membuka File Explorer.