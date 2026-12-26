# Bug Report Tugas 13 — SI-FASKAM

## BUG-001 — Kesalahan Pembacaan Lokasi dan Deskripsi dari JSON

**Status:** Fixed  
**Prioritas:** Medium  
**Komponen:** `lib/service-api.dart`

### 1. Skenario Reproduksi
1. Buat objek pengaduan dengan data:
   - Kategori: Fasilitas Kelas
   - Lokasi: Ruang Kelas 1
   - Deskripsi: Proyektor tidak dapat digunakan
   - Status: Menunggu
2. Ubah objek menjadi JSON menggunakan `toJson()`.
3. Baca kembali JSON menggunakan `Pengaduan.fromJson()`.
4. Periksa nilai lokasi dan deskripsi.

### 2. Hasil yang Diharapkan
Lokasi dan deskripsi yang dibaca kembali harus sama dengan data awal.

### 3. Hasil Aktual Sebelum Perbaikan
- Lokasi terbaca sebagai `1`, karena mengambil nilai dari `userId`.
- Deskripsi tidak dipisahkan dengan benar dari teks lokasi karena membaca seluruh isi `body`.

### 4. Dugaan Penyebab
Method `toJson()` menyimpan lokasi dan deskripsi dalam satu field `body`, tetapi method `fromJson()` membaca lokasi dari field `userId`. Akibatnya, struktur pembacaan tidak sesuai dengan struktur penyimpanan data.

### 5. Perbaikan
Method `fromJson()` diperbaiki dengan:
- Membaca isi `body`.
- Memisahkan bagian lokasi dan deskripsi berdasarkan teks `Deskripsi:`.
- Mengambil lokasi dari bagian `Lokasi:`.
- Menghapus spasi berlebih pada deskripsi menggunakan `trim()`.

### 6. Regression Test
Pengujian dibuat pada `test/service_api_test.dart` dengan nama:

`BUG01 - Lokasi dan deskripsi harus tetap sama setelah konversi JSON`

Hasil sebelum perbaikan: Gagal.

Hasil setelah perbaikan: Berhasil.

### 7. Kesimpulan
Bug berhasil diperbaiki dan regression test membuktikan bahwa lokasi serta deskripsi dapat dibaca kembali sesuai data awal.
