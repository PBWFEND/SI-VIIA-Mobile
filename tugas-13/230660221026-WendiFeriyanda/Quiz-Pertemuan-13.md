# Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 13 | **CPMK:** CPMK-4  
**Nama:** Wendi Feriyanda  
**NPM:** 230660221026  
**Kelas:** SI-VIIA  
**Project:** SI RAKUS (Sistem Rak Kampus)

---

## Soal 1 — Test Case

Test case adalah skenario pengujian yang dibuat untuk memastikan suatu fitur berjalan sesuai kebutuhan. Komponen utama test case meliputi:

| Komponen | Penjelasan | Contoh pada SI RAKUS |
|---|---|---|
| ID test case | Kode unik untuk membedakan pengujian | TC-01 |
| Skenario/tujuan | Fungsi yang ingin diperiksa | Menambahkan buku ke katalog |
| Kondisi awal (*precondition*) | Kondisi sebelum pengujian dilakukan | Halaman katalog SI RAKUS sudah dibuka |
| Data uji (*test data*) | Data yang digunakan saat pengujian | Judul, penulis, penerbit, tahun terbit, stok, dan kode barcode |
| Langkah uji (*steps*) | Urutan tindakan yang dilakukan | Isi form, lalu tekan tombol Simpan |
| *Expected result* | Hasil yang seharusnya terjadi | Data valid diterima dan buku ditambahkan satu kali |
| *Actual result* | Hasil yang benar-benar terjadi | Hasil yang terlihat setelah pengujian dijalankan |
| Status | Kesimpulan hasil pengujian | Lulus atau Gagal |

**Perbedaan expected result dan actual result:**

- **Expected result** adalah hasil yang diharapkan berdasarkan kebutuhan atau aturan fitur. Hasil ini ditentukan sebelum pengujian dijalankan.
- **Actual result** adalah hasil nyata yang muncul setelah langkah pengujian dilakukan.
- Apabila hasil aktual sesuai dengan hasil yang diharapkan, test case dinyatakan lulus. Jika berbeda, test case dinyatakan gagal dan perlu ditelusuri penyebabnya.

**Contoh pada SI RAKUS:**

- Skenario: pengguna menambahkan satu buku dengan data yang valid.
- Expected result: satu buku baru berhasil ditambahkan ke katalog.
- Actual result: misalnya, dua data buku yang sama justru muncul.
- Status: Gagal, karena hasil aktual tidak sesuai dengan hasil yang diharapkan.

---

## Soal 2 — Jenis Testing

Berikut perbedaan jenis pengujian dan penerapannya pada project SI RAKUS.

| Jenis testing | Penjelasan | Contoh pada SI RAKUS |
|---|---|---|
| **Static analysis** | Memeriksa kode tanpa menjalankan aplikasi, untuk menemukan masalah seperti kesalahan tipe, penggunaan kode yang tidak sesuai, atau aturan penulisan | Menjalankan `flutter analyze` untuk memeriksa kode SI RAKUS |
| **Unit test** | Menguji satu fungsi atau bagian logika secara terpisah | Menguji validator judul, tahun terbit, stok, atau kode barcode buku |
| **Widget test** | Menguji tampilan dan interaksi widget Flutter dalam lingkungan pengujian | Memastikan beranda menampilkan menu Katalog Buku, Integrasi Data, dan Pindai Barcode; atau memeriksa pesan validasi pada form |
| **Integration test** | Menguji beberapa bagian aplikasi yang bekerja bersama dalam satu alur | Menguji alur dari halaman katalog, pemanggilan service API, hingga hasil data ditampilkan. Pengujian pemindai sampai pencarian juga dapat menjadi bagian dari pengujian alur terintegrasi |
| **Manual functional test** | Pengujian yang dilakukan langsung oleh orang yang mengoperasikan aplikasi untuk memastikan fungsi sesuai kebutuhan | Membuka katalog, menambahkan buku, mencari berdasarkan barcode, mencoba pemindaian QR/barcode, dan membuka modul integrasi secara langsung |

Pada SI RAKUS, `flutter analyze` digunakan untuk pemeriksaan statis, sedangkan `flutter test` menjalankan pengujian otomatis. Pengujian manual tetap diperlukan, terutama untuk memeriksa kamera dan alur penggunaan aplikasi pada target yang digunakan.

---

## Soal 3 — Widget Test

Widget test digunakan untuk memeriksa tampilan dan interaksi widget Flutter tanpa harus menjalankan aplikasi pada perangkat fisik. Beberapa fungsi yang digunakan adalah:

| Fungsi | Kegunaan | Contoh pada SI RAKUS |
|---|---|---|
| `pumpWidget` | Memasang dan membangun widget yang akan diuji | Menampilkan `SiRakusApp` dalam lingkungan test |
| `find` | Mencari widget berdasarkan teks, tipe, atau key | Mencari teks `Katalog Buku — Tugas 9` |
| `tap` | Menirukan tindakan mengetuk widget | Menekan tombol Simpan atau tombol menu |
| `pump` | Memproses frame berikutnya setelah perubahan state atau interaksi | Memperbarui tampilan setelah tombol ditekan dan pesan validasi muncul |
| `expect` | Membandingkan kondisi aktual dengan kondisi yang diharapkan | Memastikan teks menu atau pesan validasi tampil tepat satu kali |

Contoh sederhana untuk menguji beranda SI RAKUS:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:pab_p1_230660221026/main.dart';

void main() {
  testWidgets('Beranda SI RAKUS menampilkan menu utama', (tester) async {
    await tester.pumpWidget(const SiRakusApp());

    expect(find.text('Sistem Rak Kampus'), findsOneWidget);
    expect(find.text('Katalog Buku — Tugas 9'), findsOneWidget);
    expect(find.text('Integrasi Data — Tugas 10'), findsOneWidget);
    expect(find.text('Pindai Barcode — Tugas 11'), findsOneWidget);
  });
}
```

Pada contoh tersebut, `pumpWidget` menampilkan aplikasi, `find` mencari teks pada halaman, dan `expect` memeriksa apakah teks yang diharapkan benar-benar ditemukan. Fungsi `tap` dan `pump` digunakan saat test perlu melakukan interaksi dan memeriksa perubahan tampilan setelahnya.

---

## Soal 4 — Debugging

**Kasus pada SI RAKUS:** misalnya tombol Simpan pada form tambah buku ditekan dua kali dengan cepat sehingga dua request POST terkirim dan berpotensi membuat data buku ganda.

Langkah debugging berbasis bukti:

1. **Reproduksi masalah.** Buka form tambah buku, isi data yang valid, lalu tekan tombol Simpan dua kali dengan cepat. Catat apakah muncul dua data yang sama.
2. **Kumpulkan bukti.** Periksa jumlah data yang tampil, respons request, dan log proses penyimpanan. Jangan mencetak token atau informasi rahasia ke log.
3. **Buat hipotesis.** Salah satu dugaan penyebabnya adalah tombol Simpan tetap aktif ketika request pertama masih diproses sehingga fungsi POST dapat dipanggil kembali.
4. **Periksa kode terkait.** Telusuri fungsi penyimpanan, `onPressed`, dan state loading. Periksa apakah belum ada penanda bahwa proses penyimpanan sedang berlangsung.
5. **Buat test reproduksi.** Susun pengujian yang menekan tombol dua kali dan memeriksa bahwa hanya satu data yang dibuat. Test yang mereproduksi bug seharusnya menunjukkan kegagalan sebelum perbaikan.
6. **Perbaiki penyebabnya.** Gunakan state seperti `_sedangMenyimpan` untuk menonaktifkan tombol ketika request sedang berjalan. Pastikan state dikembalikan setelah proses selesai, termasuk ketika terjadi error.

   Contoh konsep implementasi:

   ```dart
   onPressed: _sedangMenyimpan
       ? null
       : () async {
           setState(() => _sedangMenyimpan = true);
           try {
             await simpanData();
           } finally {
             if (mounted) {
               setState(() => _sedangMenyimpan = false);
             }
           }
         },
   ```

7. **Verifikasi perbaikan.** Jalankan kembali test yang sebelumnya gagal dan ulangi skenario secara manual. Hasil yang diharapkan adalah satu kali penyimpanan menghasilkan satu data.
8. **Jalankan test regresi.** Periksa kembali fitur katalog, validasi form, pencarian barcode, dan modul lain yang berkaitan agar perbaikan tidak merusak fungsi yang sudah berjalan.

**Expected result setelah perbaikan:** meskipun pengguna menekan tombol Simpan dua kali dengan cepat, satu proses penyimpanan hanya menghasilkan satu data buku.

Catatan: kasus tombol Simpan ganda di atas merupakan skenario analisis untuk menjawab soal, bukan klaim bahwa bug tersebut pernah ditemukan pada pengujian SI RAKUS.

---

## Soal 5 — Regresi

Test yang sebelumnya sudah lulus perlu dijalankan kembali setelah perbaikan karena perubahan pada satu bagian kode dapat memengaruhi bagian lain. Kondisi ketika perbaikan justru menyebabkan fitur yang sebelumnya benar menjadi bermasalah disebut **regresi**. Pengujian regresi dilakukan untuk memastikan perbaikan tidak menimbulkan masalah baru.

**Contoh pada SI RAKUS:**

Misalnya, validasi pada form tambah buku diperbaiki agar judul wajib diisi dan tahun terbit hanya menerima rentang yang ditentukan. Perubahan tersebut perlu diuji kembali karena aturan validasi dapat memengaruhi proses penambahan buku yang datanya sebenarnya valid.

| Test yang dijalankan ulang | Expected result | Risiko jika tidak diuji ulang |
|---|---|---|
| Menambahkan buku dengan seluruh input valid | Buku berhasil ditambahkan satu kali | Validasi baru mungkin salah menolak data yang benar |
| Mengosongkan judul buku | Pesan bahwa judul wajib diisi muncul dan data tidak dikirim | Validasi judul mungkin tidak dijalankan |
| Mengisi tahun terbit di luar rentang | Input ditolak dengan pesan yang sesuai | Batas tahun mungkin tidak diterapkan dengan benar |
| Mencari buku menggunakan kode barcode | Buku dengan kode yang cocok ditemukan | Perubahan model atau service mungkin mengganggu pencarian barcode |
| Memindai barcode lalu membuka pencarian katalog | Kode hasil pemindaian diteruskan ke pencarian | Integrasi antara pemindai dan katalog mungkin rusak |

Pengalaman pengujian SI RAKUS pada Tugas 13 juga menunjukkan pentingnya kesesuaian antara test dan implementasi service. Test service awalnya gagal karena test membutuhkan constructor dengan parameter `client`, method `close()`, dan `clearCacheForTesting()`, sedangkan implementasi service yang digunakan belum menyediakan bagian tersebut. Setelah implementasi service disesuaikan, pengujian otomatis kembali dijalankan dan hasil yang dilaporkan adalah 19 test lulus. Pengujian regresi manual juga telah dikonfirmasi selesai.

---

## Soal 6 — Integritas Testing

Menghapus assertion atau mengubah expected result hanya agar test lulus merupakan praktik yang salah karena hasil test menjadi tidak lagi menggambarkan apakah aplikasi sudah memenuhi kebutuhan sebenarnya.

Alasannya:

1. **Memberikan hasil lulus yang palsu.** Test mungkin terlihat berhasil, padahal masalah pada aplikasi masih ada.
2. **Menghilangkan fungsi pemeriksaan.** Assertion digunakan untuk membandingkan hasil aktual dengan perilaku yang seharusnya. Jika assertion dihapus, test tidak lagi memeriksa bagian tersebut.
3. **Membuat bug sampai ke pengguna.** Masalah yang seharusnya ditemukan saat pengembangan dapat baru diketahui ketika aplikasi digunakan.
4. **Mengurangi kepercayaan pada hasil pengujian.** Hasil test tidak dapat dijadikan dasar yang dapat dipercaya jika aturan kelulusannya diubah hanya untuk menghindari kegagalan.
5. **Tidak menunjukkan proses perbaikan yang benar.** Tujuan testing adalah menemukan dan membantu memperbaiki masalah, bukan sekadar mendapatkan status lulus.

**Contoh pada SI RAKUS:**

Misalnya, test memeriksa bahwa setelah satu buku dikirim melalui proses POST, buku tersebut dapat ditemukan kembali melalui pencarian barcode. Jika test gagal karena cache pada `BukuApiService` tidak sesuai, tindakan yang benar adalah memeriksa dan memperbaiki implementasi service. Menghapus assertion pencarian barcode hanya agar test lulus tidak menyelesaikan masalah sebenarnya.