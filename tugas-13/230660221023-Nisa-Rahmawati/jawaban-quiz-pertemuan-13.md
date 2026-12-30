# Jawaban Quiz Pertemuan 13 — Testing, Debugging, dan Perbaikan

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak (Pertemuan 13 — CPMK-4)

---

### Soal 1 — Test Case

**Komponen utama dalam sebuah *test case* meliputi:**
1. **ID Test Case (`ID`):** Kode unik untuk mengidentifikasi skenario pengujian (misalnya `TC-01`).
2. **Skenario / Judul Pengujian:** Ringkasan fitur atau kondisi yang diuji.
3. **Kondisi Awal (*Precondition*):** Keadaan awal aplikasi atau data sebelum langkah pengujian dimulai.
4. **Langkah Pengujian (*Test Steps*):** Urutan tindakan konkret dan data masukan yang dijalankan.
5. **Expected Result:** Hasil yang seharusnya terjadi sesuai spesifikasi aturan bisnis.
6. **Actual Result:** Hasil nyata yang ditunjukkan aplikasi saat pengujian dijalankan.
7. **Status:** Penilaian kelulusan pengujian (`Pass` jika *actual result* sesuai *expected result*, atau `Fail` jika menyimpang).

**Perbedaan *Expected Result* dan *Actual Result*:**
- ***Expected Result*** adalah keluaran ideal yang dirancang berdasarkan spesifikasi kebutuhan sistem sebelum pengujian dijalankan (bersifat acuan/standar).
- ***Actual Result*** adalah perilaku atau keluaran nyata yang diamati dari sistem ketika skenario pengujian benar-benar dieksekusi.

---

### Soal 2 — Jenis Testing

1. **Static Analysis (`flutter analyze`):** Pemeriksaan kode sumber secara otomatis tanpa menjalankan aplikasi untuk mendeteksi kesalahan sintaks, ketidaksesuaian tipe data, variabel tidak terpakai, serta pelanggaran aturan *linter*.
2. **Unit Test (`flutter test`):** Pengujian terisolasi terhadap fungsi, method, atau kelas logika terkecil (seperti menguji method `PerpustakaanValidator.validasiNim()` atau `BerkasPerangkatService`) tanpa melibatkan antarmuka grafis.
3. **Widget Test (`testWidgets`):** Pengujian komponen antarmuka (UI) Flutter secara individual atau per halaman di lingkungan simulasi memori untuk memastikan widget ter-render dengan benar dan merespons interaksi pengguna seperti `tap` atau input teks.
4. **Integration Test (`integration_test`):** Pengujian menyeluruh lintas beberapa halaman dan layanan (misalnya alur dari daftar peminjaman, membuka detail transaksi, hingga unggah berkas) pada emulator atau perangkat nyata untuk memverifikasi kerja sama antar-modul.
5. **Manual Functional Test:** Pengujian yang dilakukan langsung oleh penguji manusia dengan mengoperasikan aplikasi pada browser atau perangkat fisik guna mengevaluasi alur fungsional, responsivitas tata letak, dan kenyamanan pengguna.

---

### Soal 3 — Widget Test

Dalam paket `flutter_test`, kelima fungsi tersebut berperan dalam siklus pengaturan, interaksi, dan verifikasi UI:
1. **`pumpWidget(Widget widget)`:** Membangun (*render*) pohon widget yang akan diuji ke dalam lingkungan pengujian virtual Flutter.
2. **`find`:** Objek pencari (*finder*) untuk menemukan elemen tertentu di dalam pohon widget berdasarkan teks (`find.text`), ikon (`find.byIcon`), tipe widget (`find.byType`), atau `Key`.
3. **`tap(Finder finder)`:** Mensimulasikan sentuhan atau klik pengguna pada pusat koordinat widget yang ditemukan oleh `find` (seperti menekan tombol Simpan).
4. **`pump([Duration? duration])`:** Memicu pembuatan ulang *frame* UI setelah terjadi perubahan *state* atau interaksi (atau `pumpAndSettle()` untuk menunggu seluruh animasi selesai).
5. **`expect(actual, matcher)`:** Melakukan asersi (*assertion*) dengan membandingkan hasil aktual pada UI terhadap kondisi yang diharapkan (misalnya `expect(find.text('NIM wajib diisi.'), findsOneWidget)`).

---

### Soal 4 — Debugging

Langkah debugging berbasis bukti untuk menemukan penyebab tombol **Simpan** menghasilkan dua data ketika ditekan dua kali secara cepat (*double tap*):
1. **Reproduksi Masalah secara Konsisten:** Jalankan aplikasi dalam mode debug pada formulir pengajuan perpustakaan, isi seluruh input valid, lalu klik tombol **Simpan** dua kali berturut-turut dalam jeda waktu singkat (< 500 ms) dan amati hasil datanya.
2. **Kumpulkan Bukti dari Log & Network Inspector:** Tambahkan penanda waktu atau pasang *breakpoint* di dalam handler `onPressed` tombol Simpan serta periksa tab *Network* di Flutter DevTools untuk memastikan apakah dua permintaan `POST` terkirim secara bersamaan.
3. **Analisis *State* Tombol Saat Proses Berjalan:** Periksa apakah ada variabel penanda status proses (seperti `bool _sedangMenyimpan`) yang menonaktifkan tombol (`onPressed: _sedangMenyimpan ? null : _simpanData`) selama proses asynchronous berlangsung.
4. **Terapkan Perbaikan & Verifikasi Bukti:** Tambahkan penguncian *state* (`_sedangMenyimpan = true` sebelum proses simpan dan `false` pada blok `finally`), lalu ulangi langkah reproduksi dan buat widget test untuk membuktikan hanya satu data yang tersimpan meskipun tombol ditekan dua kali.

---

### Soal 5 — Regresi

**Mengapa test yang sudah lulus perlu dijalankan kembali setelah perbaikan bug (*regression testing*)?**
Perbaikan pada satu bagian kode sering kali memengaruhi fungsi lain yang saling bergantung atau berbagi logika yang sama. Menjalankan kembali seluruh pengujian yang sudah lulus memastikan bahwa perbaikan bug baru tidak menimbulkan kerusakan baru (*side effect*) pada fitur lama yang sebelumnya sudah berjalan normal.

**Contoh pada Form Pengajuan Perpustakaan:**
Ketika memperbaiki `BUG-01` pada `PerpustakaanValidator` agar menerima ekstensi file huruf kapital atau berspasi (`" PDF "`) dan NIM dengan spasi pemisah (`"2306 6022 1023"`), pengembang mengubah logika pembersihan string di dalam validator. Seluruh test case sebelumnya (`TC-01` hingga `TC-07`, termasuk penolakan file `.exe`, file kosong, dan NIM kurang dari 12 digit) wajib dijalankan kembali melalui `flutter test` untuk memastikan aturan keamanan lama tetap menolak input berbahaya.

---

### Soal 6 — Integritas Testing

Menghapus *assertion* (`expect`) atau mengubah *expected result* sekadar agar status pengujian menjadi hijau (`Pass`) adalah praktik yang keliru karena **menyembunyikan cacat (*bug*) nyata di dalam sistem, bukan memperbaikinya**. *Expected result* merepresentasikan aturan bisnis dan jaminan keamanan aplikasi; jika diubah mengikuti keluaran program yang salah, rangkaian pengujian kehilangan fungsinya sebagai alat verifikasi kualitas dan berisiko meloloskan kerusakan serius ke tangan pengguna akhir.