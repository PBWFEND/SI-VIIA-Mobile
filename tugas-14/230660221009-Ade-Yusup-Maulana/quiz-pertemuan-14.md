# Jawaban Quiz Pertemuan 14
## Integrasi Project dan Penyempurnaan UI/UX

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 14  
**CPMK:** CPMK-5  
**Nama:** Ade Yusup Maulana

### Soal 1. Integrasi Fitur

Integrasi fitur memerlukan satu model data yang dipakai bersama agar seluruh halaman menggunakan struktur data dan aturan pengolahan yang konsisten. Dengan model yang sama, data pada satu halaman dapat digunakan kembali oleh halaman lain tanpa membuat struktur data baru.

Apabila setiap halaman memiliki model sendiri, beberapa risiko dapat muncul, seperti:
1. Terjadi perbedaan nama atau tipe atribut data.
2. Data harus dikonversi berulang kali ketika berpindah halaman.
3. Perubahan struktur data harus dilakukan pada banyak bagian aplikasi.
4. Risiko kesalahan dan ketidaksesuaian data menjadi lebih besar.

**Contoh penerapan:** Pada aplikasi Tugas 14, data barang sebaiknya menggunakan satu model `BarangApi` yang sama ketika diproses oleh service dan ditampilkan pada halaman. Dengan demikian, struktur data barang tetap konsisten.

### Soal 2. Sumber Data

Satu sumber data adalah pendekatan ketika pengambilan dan pengolahan data aplikasi dilakukan melalui satu pengelola data yang terpusat. Tujuannya agar setiap halaman tidak mengambil dan mengolah data secara terpisah.

Hubungan antara service, state halaman, dan widget adalah:
1. **Service:** Bertugas berkomunikasi dengan sumber data, misalnya mengambil data dari REST API menggunakan HTTP GET atau mengirim data menggunakan HTTP POST.
2. **State halaman:** Menyimpan kondisi dan hasil proses dari service, seperti data berhasil dimuat, sedang memuat, atau terjadi kesalahan.
3. **Widget:** Menampilkan informasi berdasarkan state halaman. Widget menyesuaikan tampilannya ketika state berubah.

**Contoh penerapan:** Pada Tugas 14, `ServiceApi` bertugas mengambil data dari JSONPlaceholder. Halaman menerima hasil dari service dan mengatur state, kemudian widget menampilkan daftar barang. Dengan pola ini, widget tidak perlu melakukan permintaan API secara langsung.

### Soal 3. Tata Letak Responsif

`LayoutBuilder` lebih tepat digunakan ketika tata letak perlu menyesuaikan ruang atau batas ukuran yang diberikan oleh widget induk. Sementara itu, `MediaQuery.sizeOf` lebih tepat digunakan ketika aplikasi membutuhkan informasi mengenai ukuran keseluruhan layar perangkat.

**Contoh kasus pada halaman daftar dan detail:**

Ketika lebar ruang yang tersedia kurang dari 700 piksel, tampilan dapat dibuat menjadi satu kolom, yaitu daftar berada di bagian atas dan detail ditampilkan di bawahnya.

Ketika lebar ruang mencapai 700 piksel atau lebih, tampilan dapat diubah menjadi dua kolom, yaitu daftar berada di sebelah kiri dan detail berada di sebelah kanan.

Dengan menggunakan `LayoutBuilder`, keputusan tata letak didasarkan pada ruang yang benar-benar tersedia bagi widget, bukan hanya ukuran layar perangkat.

### Soal 4. Keadaan Antarmuka

Keadaan memuat, keadaan kosong, dan keadaan gagal perlu dibedakan karena masing-masing menunjukkan kondisi aplikasi yang berbeda. Pembedaan ini membantu pengguna memahami apa yang sedang terjadi dan tindakan yang dapat dilakukan.

1. **Keadaan memuat (loading):** Ditampilkan ketika aplikasi sedang mengambil atau memproses data. Contohnya menggunakan indikator `CircularProgressIndicator`.
2. **Keadaan kosong (empty):** Ditampilkan ketika proses berhasil, tetapi tidak ada data yang tersedia. Contohnya pesan "Belum ada data barang".
3. **Keadaan gagal (error):** Ditampilkan ketika proses pengambilan data mengalami kesalahan. Contohnya pesan "Gagal memuat data" disertai tombol untuk mencoba kembali.

Apabila ketiganya menggunakan pesan yang sama, pengguna akan kesulitan mengetahui apakah aplikasi masih memproses data, memang tidak memiliki data, atau mengalami gangguan. Akibatnya, pengguna dapat salah memahami kondisi aplikasi dan tidak mengetahui tindakan yang tepat.

### Soal 5. Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile adalah:

1. **Ukuran area sentuh**
   - Target praktis: Minimal 48 × 48 dp untuk elemen interaktif pada Android.
   - Penerapan: Mengatur ukuran tombol, ikon, dan menu agar mudah disentuh serta tidak terlalu berdekatan.

2. **Kontras warna**
   - Target praktis: Rasio kontras minimal 4,5:1 untuk teks normal terhadap latar belakang.
   - Penerapan: Menggunakan kombinasi warna teks dan latar belakang yang memiliki perbedaan kontras cukup jelas agar mudah dibaca.

3. **Label dan pembaca layar**
   - Target praktis: Setiap elemen interaktif harus memiliki nama atau deskripsi yang dapat dikenali pembaca layar.
   - Penerapan: Menggunakan `Semantics` atau `tooltip` pada ikon dan tombol, sehingga pengguna teknologi pembaca layar dapat memahami fungsi elemen tersebut.

Pemeriksaan ini bertujuan agar aplikasi dapat digunakan dengan lebih mudah oleh berbagai pengguna, termasuk pengguna yang memiliki keterbatasan penglihatan atau kesulitan dalam menggunakan layar sentuh.

### Soal 6. Candidate Release

Candidate release (RC) merupakan versi aplikasi yang dianggap sudah mendekati versi final dan siap menjalani pengujian akhir sebelum dirilis secara resmi.

Komponen catatan rilis candidate release meliputi:

1. **Informasi versi:** Nomor versi aplikasi, misalnya `1.0.0-rc.1`.
2. **Tanggal rilis:** Tanggal pembuatan candidate release.
3. **Fitur yang tersedia:** Daftar fitur yang sudah diterapkan.
4. **Perbaikan dan perubahan:** Informasi mengenai perbaikan bug dan penyempurnaan aplikasi.
5. **Hasil pengujian:** Hasil analisis kode, pengujian fitur, dan pengujian build.
6. **Informasi build:** Platform pengujian, versi Flutter, serta lokasi atau nama file hasil build.
7. **Batasan yang diketahui:** Fitur atau kondisi yang masih memiliki keterbatasan.

Versi bertanda `rc` perlu dicatat dan diuji oleh pihak lain karena pengujian oleh pengembang saja belum tentu menemukan seluruh kesalahan. Pengujian oleh pihak lain dapat memberikan sudut pandang berbeda, menemukan bug yang terlewat, serta memastikan aplikasi berjalan dengan baik pada kondisi penggunaan yang berbeda.

**Contoh penerapan:** Pada Tugas 14, aplikasi dibuat dalam versi `1.0.0-rc.1`. Sebelum dinyatakan final, aplikasi perlu diuji kembali oleh pengguna atau penguji lain untuk memastikan navigasi, integrasi API, validasi formulir, dan tampilan responsif berjalan sesuai kebutuhan.

---

**Kesimpulan**

Integrasi project dan penyempurnaan UI/UX diperlukan agar aplikasi memiliki struktur data yang konsisten, pengelolaan sumber data yang teratur, tampilan responsif, serta pengalaman penggunaan yang mudah dipahami dan diakses.

