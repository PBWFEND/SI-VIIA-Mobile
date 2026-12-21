# Tugas 7 — MVP Awal dengan Data Lokal

| | |
|:--|:--|
| **Aplikasi** | Absensi Pekerja DAMRI |
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Absensi pekerja di lingkungan Perum DAMRI (sama dengan Tugas 1–6) |

## Deskripsi Singkat

Tugas ini mengubah prototype menjadi MVP awal dengan data yang dibuat dan dikelola pengguna. Entitas utamanya adalah **Kehadiran** (satu catatan absen per hari kerja), dengan CRUD lengkap pada `List` di dalam `State`: **Create** absen masuk dari form (F-02), **Read** riwayat dengan `ListView.builder` (F-06), **Update** absen pulang (F-03) dan status kirim (F-05) melalui penggantian objek berdasarkan `id`, serta **Delete** absen yang belum terkirim dengan konfirmasi `AlertDialog`. Setiap aksi yang mengubah data dibungkus `setState`. Data masih di memori; keputusan persistensi dicatat pada catatan keputusan.

## Berkas

| Berkas | Isi |
|:-------|:----|
| [`model-data.md`](model-data.md) | Daftar entitas, field, tipe, kebutuhan, sumber nilai, dan keterkaitan dengan CRUD |
| [`crud-lokal.dart`](crud-lokal.dart) | Kode: model `Kehadiran`, layar daftar `StatefulWidget`, form, dan CRUD |
| [`screenshot-daftar.png`](screenshot-daftar.png) | Daftar berisi data hasil tambah (Create dan Read) |
| [`screenshot-hapus.png`](screenshot-hapus.png) | Dialog konfirmasi hapus (Delete) |
| [`catatan-keputusan-data.md`](catatan-keputusan-data.md) | Keputusan field, kunci data, CRUD, dan persistensi beserta alasannya |

## Screenshot

**Daftar berisi data hasil tambah:**

![Screenshot daftar](screenshot-daftar.png)

**Konfirmasi hapus:**

![Screenshot hapus](screenshot-hapus.png)

## Cara Menjalankan

```bash
# salin crud-lokal.dart ke lib/main.dart pada project Flutter, lalu:
flutter run -d chrome
```

Alternatif: tempel isi `crud-lokal.dart` ke [DartPad](https://dartpad.dev/?template=app) lalu tekan **Run**. Kode tidak memakai package tambahan.

## Refleksi

Bagian yang paling sulit dijaga konsistensinya adalah aturan hapus, karena kebutuhan Tugas 4 tidak menyebut penghapusan sedangkan CRUD menuntutnya sehingga saya harus menurunkannya dari F-05. Saya membatasi hapus hanya untuk absen berstatus menunggu kirim agar catatan yang sudah terkirim tidak dapat dihilangkan pekerja, dan batasan itu harus tertulis sama di model data, kode, dan catatan keputusan. Karena itu setiap perubahan aturan pada kode saya ikuti dengan pembaruan kedua dokumen tersebut.

---

