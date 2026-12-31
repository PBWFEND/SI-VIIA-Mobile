# Laporan Project Akhir — KampusFood

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA |
| **Versi** | 1.0.0 |

## 1. Judul
**KampusFood: Aplikasi Pemesanan Makanan Multi-Vendor untuk Kantin Kampus**

## 2. Pendahuluan
Project ini ditujukan bagi mahasiswa dan dosen yang kesulitan memesan makanan dari banyak pedagang kantin kampus tanpa harus mengantre atau menebak ketersediaan. Aplikasi membantu pengguna melihat daftar pesanan/mitra, mengajukan pesanan baru, serta memantau status pesanan melalui antarmuka mobile yang responsif.

## 3. Metodologi

### 3.1 Kebutuhan
Kebutuhan dirumuskan pada Tugas 4 (dokumen kebutuhan). Ringkasan kebutuhan utama:
- Melihat daftar pesanan/mitra (**Must have**)
- Mengajukan pesanan baru (**Must have**)
- Validasi input sebelum kirim (**Must have**)
- Penanganan error koneksi (**Should have**)
- Tata letak responsif (**Could have**)

Sumber kebutuhan: analisis masalah dan persona pengguna (mahasiswa dan petugas kantin) pada Tugas 1 dan Tugas 4.

### 3.2 Rancangan dan Keputusan Teknis
- **Kebutuhan:** Data pesanan perlu dilihat banyak pengguna.  
  **Keputusan:** Menggunakan REST API (`GET`/`POST`) lewat package `http`.  
  **Alasan:** Data lokal perangkat tidak bisa diakses pengguna lain.  
  **Konsekuensi:** Aplikasi bergantung pada koneksi internet dan memerlukan penanganan loading/error/timeout.

- **Kebutuhan:** Mencegah data tidak valid terkirim ke server.  
  **Keputusan:** Memakai `Form` + `GlobalKey<FormState>` dan validator pada tiap `TextFormField`.  
  **Alasan:** Memberi umpan balik cepat ke pengguna.  
  **Konsekuensi:** Aturan validasi harus konsisten dengan backend (validasi server tetap wajib).

- **Kebutuhan:** Tampilan nyaman di layar lebar dan sempit.  
  **Keputusan:** Memakai `LayoutBuilder` dengan ambang 720px.  
  **Alasan:** Menentukan tata letak berdasarkan ruang yang tersedia, bukan jenis perangkat.  
  **Konsekuensi:** Perlu diuji pada beberapa ukuran jendela (lihat TC-04).

### 3.3 Implementasi
Komponen utama yang dibuat:
- `service-api.dart` — model `Pesanan`, `PesananBaru`, dan `KampusFoodService` (GET/POST, timeout, error handling).
- `halaman-utama.dart` — halaman Integrated dengan `ListView.builder`, `Form`, `LayoutBuilder`.
- `main.dart` — titik masuk yang mengarah ke `HalamanUtama`.
- File pendukung dari tugas sebelumnya (`crud-lokal.dart`, `halaman-fitur.dart`, `halaman-validasi.dart`, `form-interaksi.dart`) tersedia di folder `lib/` namun tidak dipanggil oleh `main.dart` final.

## 4. Hasil

### Pemetaan Kebutuhan ke Implementasi

| ID kebutuhan | Kebutuhan | Fitur atau halaman | Status | Bukti |
|:-------------|:----------|:------------------|:-------|:------|
| F-01 | Melihat daftar pesanan/mitra | Halaman utama (`ListView.builder`) | Selesai | `tc01-daftar.png` |
| F-02 | Mengajukan pesanan baru | Form "Tambah Pesanan" + tombol Kirim | Selesai | `tc02-validasi.png`, `tc03-sukses.png` |
| F-03 | Validasi input | `TextFormField` validator | Selesai | `tc02-validasi.png` |
| F-04 | Penanganan error koneksi | Pesan error + tombol "Coba Lagi" | Selesai | `tc05-error.png` |
| F-05 | Tata letak responsif | `LayoutBuilder` 2 kolom ↔ 1 kolom | Selesai | `tc04-responsif.png` |
| F-06 | CRUD lokal (Tugas 7) | `crud-lokal.dart` | Belum diaktifkan di `main.dart` | — |
| F-07 | Lampiran foto (Tugas 11) | `halaman-fitur.dart` | Belum diaktifkan di `main.dart` | — |
| F-08 | Validasi HP & Durasi (Tugas 12) | `halaman-validasi.dart` | Belum diaktifkan di `main.dart` | — |

### Implementasi Fitur
- **Daftar pesanan** — halaman utama membaca `GET /posts` dan menampilkan kartu berisi nama mitra, item, dan status.
- **Form pemesanan** — field *Nama Mitra* dan *Item Pesanan* dengan validator; tombol **Kirim Pesanan** memanggil `POST /posts`.
- **Penanganan error** — pesan error dari `ClientException`/timeout ditampilkan di layar beserta tombol **Coba Lagi**.
- **Responsif** — `LayoutBuilder` menampilkan 2 kolom saat lebar ≥ 720px dan 1 kolom saat di bawahnya.

### Hasil Pengujian

| ID test | Skenario | Hasil yang diharapkan | Hasil aktual | Status | Bukti |
|:--------|:---------|:---------------------|:-------------|:------:|:------|
| TC-01 | Buka aplikasi dengan internet aktif | Daftar pesanan tampil dari API | Daftar tampil dengan status "Menunggu" | Lulus | `tc01-daftar.png` |
| TC-02 | Kosongkan form lalu klik Kirim Pesanan | Pesan "Mitra wajib diisi" & "Item wajib diisi" tampil | Pesan tampil, data tidak dikirim | Lulus | `tc02-validasi.png` |
| TC-03 | Isi form valid lalu klik Kirim Pesanan | SnackBar "Pesanan berhasil ditambahkan!" tampil, daftar bertambah | SnackBar tampil, daftar diperbarui | Lulus | `tc03-sukses.png` |
| TC-04 | Perkecil jendela Chrome (< 720px) | Layout berubah 1 kolom | Layout 1 kolom, tanpa overflow | Lulus | `tc04-responsif.png` |
| TC-05 | Ubah `_baseUrl` menjadi URL salah, jalankan ulang | Pesan error + tombol "Coba Lagi" tampil | Pesan error & tombol tampil | Lulus | `tc05-error.png` |

Pemeriksaan project:
- `flutter pub get` → berhasil (`Got dependencies!`)
- `flutter analyze` → 0 error, 16 info gaya penulisan/API deprecated (tidak menghambat)
- `flutter test` → `All tests passed!` (4 test)
- `flutter build apk --release` → berhasil, APK `build/app/outputs/flutter-apk/app-release.apk` (47,7 MB)

## 5. Pembahasan
Pada TC-01 sampai TC-05, hasil aktual **sesuai** dengan harapan: daftar tampil, validasi bekerja, pengiriman berhasil, layout responsif, dan penanganan error tampil dengan tombol pemulihan. Pemeriksaan `flutter analyze` tidak menemukan error yang menghambat; peringatan yang muncul hanya soal gaya penamaan file dan API deprecated di Flutter 3.47.

Kendala yang dihadapi selama pengembangan:
- Instalasi Android SDK/NDK di Windows sempat gagal karena `sdkmanager` memecah argumen `ndk;28.2.13676358` tanpa tanda kutip; diatasi dengan `android.exe sdk install ndk/28.2.13676358`.
- Model `Pesanan` yang berubah antar tugas menyebabkan error `namaMenu`/`pelangganId` di file lama Tugas 10; diatasi dengan menghapus file yang tidak dipakai.

Tindak lanjut sebelum rilis nyata:
- Menyiapkan backend KampusFood nyata dan mengganti `_baseUrl`.
- Menyatukan fitur CRUD lokal, lampiran foto, validasi HP, dan pencegahan double submit ke satu alur `main.dart`.
- Menambahkan persistensi (`shared_preferences` / database lokal).
- Menguji alur utama pada emulator Android/perangkat fisik.

## 6. Kesimpulan

**Ketercapaian CPMK-5.** Project KampusFood telah menghasilkan aplikasi mobile fungsional dengan alur utama: melihat daftar, mengisi form tervalidasi, mengirim pesanan ke REST API, menangani error koneksi, dan tampil responsif. Bukti pengujian (`tc01`–`tc05`), hasil `flutter analyze`/`flutter test`, serta build APK yang berhasil (47,7 MB) menunjukkan solusi dapat dijalankan dan dipertanggungjawabkan melalui berkas yang dikumpulkan.

**Batasan.** Data masih dari API simulasi, persistensi belum permanen, beberapa fitur dari tugas sebelumnya belum aktif di `main.dart` final, dan pengujian emulator Android belum menyeluruh.

**Refleksi dan kontribusi individu.** Kontribusi saya mencakup perancangan alur, implementasi form/validasi, integrasi REST API, perbaikan bug double submit, penataan layout responsif, hingga penyusunan dokumentasi dan bukti pengujian. Dari hasil pengujian, saya mengetahui bahwa integrasi data dan penanganan error adalah bagian paling menentukan kualitas aplikasi. Pengembangan berikutnya yang perlu diprioritaskan adalah menyatukan semua fitur ke satu alur dan mengganti API simulasi dengan backend nyata.

## Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka laporan, dokumentasi, dan skenario pengujian; seluruh pengujian, tangkapan layar, serta verifikasi kode dilakukan oleh penulis.