# Hasil Pengujian Validator — SI RAKUS

## 1. Lingkungan pengujian

- Project: `pab_p1_230660221026`
- Framework: Flutter
- Target uji manual: Chrome
- Lokasi perintah: root project (folder yang berisi `pubspec.yaml`)

## 2. Perintah dan hasil aktual

| Perintah | Hasil aktual | Keterangan |
|:---------|:-------------|:-----------|
| `flutter pub get` | **Berhasil** | Dependency berhasil di-resolve dan dipasang. Notifikasi versi package yang lebih baru bukan kegagalan perintah. |
| `flutter test` | **Lulus — 13 pengujian** | Output terminal: `00:15 +13: All tests passed!` |
| `flutter analyze` | **Tidak ada error; 2 info** | Analyzer memberi informasi gaya nama file pada `halaman-api.dart` dan `service-api.dart`. Tidak ada error atau warning yang dilaporkan. |
| `flutter run -d chrome` dan uji manual | **Berhasil menurut konfirmasi mahasiswa** | Form diuji dengan input tidak valid dan valid; modul katalog, integrasi, dan pemindai diperiksa dan dinyatakan berjalan sesuai harapan. |

## 3. Kasus pengujian manual

Hasil di bawah dicatat berdasarkan konfirmasi mahasiswa bahwa seluruh percobaan manual yang diarahkan telah berhasil sesuai hasil yang diharapkan. Folder screenshot khusus Tugas 12 tidak diwajibkan oleh panduan.

| No. | Input / tindakan uji | Hasil yang diharapkan | Hasil aktual |
|:---:|:--------------------|:---------------------|:-------------|
| 1 | Judul dikosongkan | Form menolak pengiriman dan menampilkan pesan wajib isi | **Lulus** |
| 2 | Judul hanya 1 karakter | Form menolak input di bawah batas minimal | **Lulus** |
| 3 | Tahun diisi `20xx` | Form menolak format bukan bilangan bulat | **Lulus** |
| 4 | Tahun diisi `999` atau `2101` | Form menolak nilai di luar rentang 1000–2100 | **Lulus** |
| 5 | Stok diisi `-1`, `1.5`, atau `10000` | Form menolak nilai negatif, desimal, atau di atas batas | **Lulus** |
| 6 | Barcode diisi `KODE#001` | Form menolak karakter yang tidak diizinkan | **Lulus** |
| 7 | Semua field wajib benar dan barcode kosong | Form menerima data; barcode bersifat opsional | **Lulus** |
| 8 | Barcode diisi `DEMO-RAKUS-BOOK-001` | Form menerima kode demo | **Lulus** |
| 9 | Modul katalog Tugas 9 dibuka | Katalog dapat digunakan | **Lulus** |
| 10 | Modul integrasi Tugas 10 dibuka | Data integrasi dapat ditampilkan | **Lulus** |
| 11 | Pemindai barcode Tugas 11 dibuka dan diuji | Kamera/pemindaian berjalan sesuai izin perangkat | **Lulus** |

## 4. Pengujian otomatis

- File validator: `test/validasi_buku_test.dart`.
- File pengujian widget: `test/widget_test.dart`.
- Hasil gabungan dari `flutter test`: **13 pengujian lulus**.

## 5. Catatan analyzer

Dua pesan `info` yang masih muncul berkaitan dengan penamaan:

- `lib/halaman-api.dart`
- `lib/service-api.dart`

Analyzer menyarankan format `lower_case_with_underscores`, yaitu `halaman_api.dart` dan `service_api.dart`. Keduanya bukan error kompilasi. Penggantian nama memerlukan penyesuaian seluruh import terkait, sehingga tidak diubah pada tahap ini agar tidak mengganggu modul yang telah berjalan.

## 6. Keterbatasan bukti

Tidak dibuat folder `bukti-pengujian/` terpisah karena tidak diwajibkan dalam panduan. Hasil otomatis dicatat dari output terminal yang dibagikan mahasiswa, sedangkan hasil manual dicatat berdasarkan konfirmasi mahasiswa. Bukti permission ditolak yang berasal dari Tugas 11 tetap disimpan pada `bukti-tugas-11/`.
