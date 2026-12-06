# REFLEKSI TUGAS 11
## Integrasi Fitur Perangkat pada Aplikasi SI-FASKAM

### 1. Pengalaman Pengerjaan

Pada Tugas 11 ini, saya menambahkan fitur perangkat berupa kamera dan galeri pada aplikasi SI-FASKAM. Fitur ini digunakan untuk membantu mahasiswa melampirkan foto sebagai bukti ketika membuat pengaduan fasilitas kampus.

Dalam pengerjaannya, saya menggunakan package `image_picker` untuk mengakses kamera dan memilih gambar dari galeri. Foto yang dipilih kemudian ditampilkan dalam bentuk pratinjau pada formulir pengaduan, halaman konfirmasi, dan halaman detail pengaduan.

### 2. Hal yang Dipelajari

Dari pengerjaan tugas ini, saya mempelajari cara mengintegrasikan fitur perangkat ke dalam aplikasi Flutter. Saya juga memahami penggunaan proses asynchronous dengan `async` dan `await`, pengolahan data gambar menggunakan `Uint8List`, serta penanganan kondisi ketika pengguna membatalkan pemilihan foto atau terjadi kesalahan.

Selain itu, saya belajar bahwa penggunaan fitur perangkat perlu memperhatikan izin akses dan kemampuan masing-masing platform.

### 3. Kendala yang Dihadapi

Kendala yang perlu diperhatikan dalam pengembangan fitur ini adalah perbedaan cara kerja kamera dan galeri pada setiap platform. Selain itu, aplikasi juga harus mampu menangani pembatalan pemilihan foto dan kesalahan akses perangkat agar tidak mengganggu proses pengaduan.

### 4. Pengembangan Selanjutnya

Untuk pengembangan selanjutnya, saya ingin menambahkan fitur penyimpanan foto secara permanen dan menghubungkannya dengan database atau server. Dengan begitu, foto bukti pengaduan tidak hanya tersimpan sementara di memori aplikasi, tetapi juga dapat diakses kembali ketika aplikasi dibuka.

### 5. Kesimpulan

Melalui tugas ini, saya memahami bahwa integrasi fitur perangkat dapat meningkatkan fungsi dan kemudahan penggunaan aplikasi. Penambahan kamera dan galeri pada SI-FASKAM membuat mahasiswa lebih mudah memberikan bukti visual ketika melaporkan kerusakan fasilitas kampus.

### 6. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, saya menggunakan ChatGPT sebagai alat bantu untuk memahami materi, menyusun kode program, memperbaiki kesalahan, dan menyusun dokumentasi. Saya tetap mempelajari serta menyesuaikan kode dengan kebutuhan aplikasi SI-FASKAM.