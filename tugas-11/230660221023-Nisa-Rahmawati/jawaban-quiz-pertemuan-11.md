# Jawaban Quiz Pertemuan 11 — Integrasi Fitur Perangkat pada Flutter

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA

### 1. Mengapa pemanggilan package fitur perangkat sebaiknya dipisahkan ke dalam kelas *Service* dan tidak ditulis langsung di dalam *Widget*?
Pemisahan ke dalam kelas *Service* (`BerkasPerangkatService`) menjaga prinsip *separation of concerns* sehingga widget hanya bertanggung jawab merender tampilan (*UI state*), sementara logika akses platform, konversi data mentah ke model, dan penanganan pengecualian (*exception*) terpusat di service. Hal ini memudahkan pengujian (*unit testing*), perawatan kode, serta penggantian package perangkat di masa depan tanpa merombak kode antarmuka.

### 2. Bagaimana cara membedakan kondisi pengguna membatalkan aksi dengan kondisi terjadinya error pada fitur perangkat?
Pembatalan aksi oleh pengguna adalah alur normal sehingga method *asynchronous* pada service mengembalikan nilai `null` (misalnya `Future<BerkasPerpustakaanModel?>` saat `FilePickerResult == null`), yang ditangani widget dengan mempertahankan state sebelumnya tanpa pesan error. Sebaliknya, kegagalan sistem atau penolakan izin ditangani dengan melempar *exception* khusus (`PermissionBerkasException` atau `Exception`) agar widget menampilkan kartu peringatan beserta tombol **Coba Kembali**.

### 3. Apa peran permission pada integrasi fitur perangkat dan apa yang harus dilakukan aplikasi jika permission ditolak?
Permission berfungsi melindungi privasi dan keamanan data perangkat pengguna dengan meminta persetujuan eksplisit sebelum aplikasi mengakses penyimpanan, kamera, atau lokasi. Jika permission ditolak, aplikasi tidak boleh *crash* atau terus memaksa dialog izin berulang kali, melainkan wajib menampilkan penjelasan yang informatif mengenai alasan fitur membutuhkan izin tersebut serta menyediakan tombol **Coba Kembali** atau arahan menuju pengaturan perangkat.

### 4. Mengapa pada target Flutter Web pembacaan berkas menggunakan `bytes` (`withData: true`) alih-alih `path`?
Karena browser menjalankan aplikasi web di dalam lingkungan terisolasi (*sandbox*) yang menyembunyikan jalur direktori sistem file lokal pengguna demi keamanan, sehingga properti `path` bernilai `null` atau melempar error. Mengaktifkan `withData: true` memungkinkan aplikasi membaca isi berkas langsung ke memori dalam bentuk `Uint8List` (`bytes`).