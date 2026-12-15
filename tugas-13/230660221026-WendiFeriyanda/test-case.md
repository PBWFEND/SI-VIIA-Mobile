# Test Case — Tugas 13 SI RAKUS

**Project:** SI RAKUS (Sistem Rak Kampus)  
**Package:** `pab_p1_230660221026`  
**Target:** Flutter Web / Chrome; kamera mengikuti dukungan dan permission browser/perangkat.

## Ringkasan Hasil

- `flutter pub get`: berhasil.
- `flutter test`: **19 test lulus** (`+19: All tests passed!`).
- `flutter analyze`: tidak ada error; terdapat dua pesan `info` penamaan file untuk `halaman-api.dart` dan `service-api.dart`.
- Pengujian manual/regresi: mahasiswa mengonfirmasi seluruh skenario di bawah sudah dijalankan dan hasilnya sesuai.

## Daftar Test Case

| ID | Skenario | Kondisi awal | Langkah | Expected result | Actual result | Status |
|:--|:--|:--|:--|:--|:--|:--:|
| TC-01 | Beranda menampilkan tiga modul | Aplikasi dapat dijalankan | Buka beranda SI RAKUS | Menu Katalog Tugas 9, Integrasi Tugas 10, dan Pemindai Tugas 11 tampil | Ketiga modul tampil; widget test beranda juga lulus | Lulus |
| TC-02 | Katalog buku dimuat | Browser terhubung internet | Buka Katalog Buku | Data buku dari API simulasi tampil atau pesan error yang aman ditampilkan jika jaringan gagal | Katalog berhasil dimuat pada pengujian manual | Lulus |
| TC-03 | Menambahkan buku melalui POST | Form tambah buku terbuka | Isi data valid lalu kirim | Response POST diterima dan data buku tampil di sesi aplikasi | Buku berhasil dikirim dan hasilnya tersedia pada katalog | Lulus |
| TC-04 | Validasi input tidak sesuai | Form tambah buku terbuka | Coba judul/penulis kosong, tahun salah, stok negatif/desimal, atau barcode berkarakter terlarang | Validator menolak input dan menampilkan pesan yang sesuai | Kondisi input tidak valid ditolak; test validator otomatis termasuk dalam 19 test yang lulus | Lulus |
| TC-05 | Mencari buku dengan barcode | Data buku memiliki `kodeBarcode` | Masukkan kode pada pencarian katalog | Buku dengan kode yang sama ditemukan | Buku yang sesuai ditemukan saat pengujian manual | Lulus |
| TC-06 | Hasil POST tetap tersedia setelah katalog dibuka ulang | Buku berhasil mendapat ID server dari POST | Buat service/katalog baru; GET simulasi tidak mengembalikan data POST | Buku hasil POST tetap dapat ditemukan selama sesi aplikasi | Test cache POST lulus; hasil POST tetap tersedia sesuai skenario simulasi | Lulus |
| TC-07 | Cache tidak menggandakan ID hasil GET | Buku yang sama ada pada cache POST dan response GET | Muat katalog dan hitung item dengan ID tersebut | ID yang sama hanya muncul satu kali | Test pencegahan duplikasi ID lulus | Lulus |
| TC-08 | Memindai barcode lalu mencari buku | Kamera diizinkan dan barcode uji tersedia di katalog | Scan barcode, pilih gunakan untuk pencarian | Kode diteruskan ke katalog dan buku yang cocok ditemukan | Pemindaian dan pencarian berhasil pada uji regresi manual | Lulus |
| TC-09 | Permission kamera ditolak | Permission kamera belum diberikan | Buka pemindai dan tolak izin | Pesan izin ditolak dan opsi pemulihan tampil | Aplikasi menampilkan penanganan izin ditolak yang sesuai | Lulus |
| TC-10 | Integrasi data Tugas 10 | Browser terhubung internet | Buka modul Integrasi Data | Data pengguna dan aktivitas simulasi ditampilkan | Modul integrasi berhasil ditampilkan pada uji regresi manual | Lulus |

## Pemetaan Test Otomatis

| Berkas | Cakupan | Hasil |
|:--|:--|:--:|
| `test/validasi_buku_test.dart` | Validasi teks, panjang karakter, tahun, stok, dan barcode | Lulus |
| `test/widget_test.dart` | Tampilan menu beranda SI RAKUS | Lulus |
| `test/data_buku_service_test.dart` | Parsing model, payload POST, status stok, retensi cache, dan duplikasi ID | Lulus |
| **Keseluruhan** | **19 test** | **19 lulus** |

## Catatan Analyzer

Perintah `flutter analyze` selesai tanpa error. Dua pesan yang tersisa merupakan `info` tentang gaya penamaan file:

- `lib/halaman-api.dart` disarankan menjadi `halaman_api.dart`.
- `lib/service-api.dart` disarankan menjadi `service_api.dart`.

Nama file belum diubah agar import yang sudah ada tidak perlu disesuaikan pada pengumpulan ini.

## Catatan Bukti

Hasil otomatis dibuktikan oleh output terminal `flutter test` dan `flutter analyze`. Hasil manual dicatat berdasarkan pengujian yang telah dilakukan mahasiswa dan dikonfirmasi berhasil. Screenshot terpisah tidak diwajibkan pada kerangka tugas yang diberikan; apabila dosen meminta bukti visual, lampirkan screenshot hasil aktual dari perangkat sendiri.
