# Jawaban Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 11  
**CPMK:** CPMK-3  
**Nama:** Amelia Oktaviani  
**NIM:** 230660221127  
**Kelas:** SI-VIIA

### Soal 1 — Pemilihan Fitur

Pemilihan fitur perangkat harus disesuaikan dengan kebutuhan pengguna dan proses bisnis aplikasi. Fitur yang dipilih sebaiknya benar-benar membantu pengguna menyelesaikan aktivitasnya, bukan hanya menambahkan fitur tanpa tujuan yang jelas.

Contohnya pada aplikasi Penjualan Warung yang saya kembangkan, saya memilih fitur pemilihan foto produk menggunakan package `image_picker`.

Alasan pemilihan fitur tersebut adalah karena pengguna warung perlu mengenali barang yang dikelola dengan lebih mudah. Dengan adanya foto produk, pengguna tidak hanya melihat nama, kategori, harga, dan stok barang, tetapi juga dapat melihat gambar barang tersebut.

Fitur ini mendukung proses pengelolaan inventaris karena membantu membedakan produk yang memiliki nama atau kategori serupa.

### Soal 2 — Permission

Permission atau izin diperlukan karena beberapa fitur perangkat membutuhkan akses terhadap sumber daya perangkat, seperti kamera, lokasi, mikrofon, dan galeri foto. Izin tersebut bertujuan agar pengguna mengetahui dan memiliki kendali atas akses aplikasi terhadap perangkatnya.

Pada fitur pemilihan gambar, aplikasi perlu memperhatikan beberapa kondisi:

1. **Permission diberikan atau akses tersedia:** aplikasi dapat melanjutkan proses pemilihan gambar.
2. **Permission ditolak:** aplikasi harus memberikan informasi bahwa akses tidak dapat dilakukan dan tidak memaksakan proses pemilihan gambar.
3. **Permission tidak tersedia:** aplikasi perlu menangani kondisi tersebut dengan menampilkan pesan yang sesuai atau menyediakan alternatif apabila memungkinkan.

Pada project Penjualan Warung, saya menggunakan package `image_picker` untuk membuka pemilih gambar. Penanganan kesalahan pada proses tersebut dilakukan melalui `try-catch` di dalam `FotoProdukService`, sehingga apabila terjadi kesalahan, aplikasi dapat menangkapnya dan memberikan informasi kegagalan.

### Soal 3 — Pembatalan Pemilihan

`XFile?` merupakan tipe data yang digunakan untuk menampung hasil pemilihan file. Tanda `?` menunjukkan bahwa nilai tersebut dapat berisi objek `XFile` atau `null`.

Apabila `XFile?` bernilai `null`, artinya pengguna membatalkan proses pemilihan gambar atau tidak memilih gambar apa pun.

Pada project Penjualan Warung, kondisi tersebut ditangani dengan pemeriksaan nilai `null` sebelum gambar dibaca.

Contoh kode:

```dart
final XFile? foto = await _picker.pickImage(
  source: ImageSource.gallery,
  maxWidth: 1600,
  imageQuality: 80,
);

if (foto == null) {
  return null;
}

return await foto.readAsBytes();
```

Dengan pemeriksaan tersebut, aplikasi tidak akan mencoba membaca gambar yang tidak dipilih. Jika pengguna membatalkan pemilihan foto, aplikasi dapat melanjutkan tanpa mengganti foto yang sudah ada ketika sedang mengedit barang.

### Soal 4 — Service Layer

Service layer merupakan bagian aplikasi yang bertanggung jawab menangani proses atau logika tertentu agar tidak seluruh proses ditulis langsung di dalam widget.

Pada project Penjualan Warung, saya membuat `FotoProdukService` di dalam folder `lib/services/`. Service tersebut bertugas memanggil `ImagePicker`, menerima hasil pemilihan gambar, memeriksa apakah gambar dipilih, dan membaca gambar menjadi data byte menggunakan `readAsBytes()`.

Pemanggilan package sebaiknya dipisahkan dari widget karena beberapa alasan:

1. **Memisahkan tanggung jawab:** widget berfokus pada tampilan dan interaksi pengguna, sedangkan service menangani proses pemilihan foto.
2. **Memudahkan pemeliharaan:** apabila proses pemilihan gambar perlu diubah, perubahan dapat dilakukan pada service tanpa mengubah seluruh tampilan aplikasi.
3. **Mengurangi pengulangan kode:** proses pemilihan gambar dapat digunakan kembali pada bagian aplikasi yang membutuhkan fitur tersebut.
4. **Memudahkan pengujian:** logika service dapat diperiksa secara terpisah dari tampilan aplikasi.

Dengan pemisahan tersebut, struktur kode menjadi lebih terorganisasi dan mudah dikembangkan.

### Soal 5 — State Fitur Perangkat

State merupakan kondisi yang menunjukkan proses atau keadaan fitur ketika sedang digunakan. Pada fitur pemilihan foto, beberapa state minimal yang perlu diperhatikan adalah:

1. **Idle:** aplikasi belum menjalankan proses pemilihan foto.
2. **Loading:** aplikasi sedang membuka pemilih gambar atau memproses gambar yang dipilih.
3. **Success:** pengguna berhasil memilih gambar dan aplikasi menerima data gambar.
4. **Cancelled:** pengguna membatalkan pemilihan gambar.
5. **Error atau permission denied:** terjadi kesalahan atau akses yang diperlukan tidak diizinkan.

Perlakuan aplikasi terhadap setiap kondisi berbeda:

- **Berhasil:** aplikasi membaca gambar menggunakan `readAsBytes()`, menyimpan hasilnya dalam bentuk `Uint8List`, kemudian menampilkan gambar menggunakan `Image.memory()`.
- **Dibatalkan:** aplikasi tidak perlu memproses gambar karena tidak ada file yang dipilih. Foto sebelumnya tetap dipertahankan apabila pengguna sedang mengedit barang.
- **Permission ditolak:** aplikasi harus menghentikan proses pemilihan gambar dan memberikan informasi kepada pengguna bahwa akses tidak dapat dilakukan.
- **Error:** aplikasi perlu menangani kesalahan agar proses tidak menyebabkan aplikasi berhenti secara tiba-tiba.

Pada project yang saya kembangkan, kondisi pembatalan ditangani dengan pemeriksaan `foto == null`, sedangkan kesalahan proses pemilihan gambar ditangani menggunakan `try-catch` pada `FotoProdukService`.

### Kesimpulan

Melalui pengembangan aplikasi Penjualan Warung, saya memahami bahwa fitur perangkat harus dipilih berdasarkan kebutuhan pengguna. Pemilihan foto produk merupakan salah satu fitur yang mendukung proses pengelolaan barang.

Saya juga memahami pentingnya menangani hasil pemilihan gambar, kondisi pembatalan, kesalahan, serta memisahkan proses perangkat ke dalam service layer agar kode aplikasi lebih terstruktur dan mudah dipelihara.