# Quiz Pertemuan 14 — Integrasi Project dan Penyempurnaan UI/UX

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 14  
**CPMK:** CPMK-5

---

## Soal 1 — Integrasi Fitur

Integrasi fitur memerlukan satu model data yang dipakai bersama agar seluruh halaman menggunakan struktur data dan format informasi yang konsisten.

Apabila setiap halaman memiliki model sendiri, dapat terjadi perbedaan nama atribut, tipe data, dan format informasi. Hal tersebut berisiko menyebabkan data tidak sinkron, kesalahan saat pertukaran data, serta proses pemeliharaan aplikasi menjadi lebih sulit.

**Contoh penerapan:**

Pada aplikasi SI-FASKAM, model `Pengaduan` digunakan untuk menyimpan informasi pengaduan seperti ID, kategori, lokasi, deskripsi, status, dan foto. Model tersebut dapat digunakan pada halaman utama, formulir, dan halaman detail sehingga informasi yang ditampilkan tetap konsisten.

## Soal 2 — Sumber Data

Satu sumber data atau *single source of truth* adalah konsep penggunaan satu sumber utama sebagai acuan data aplikasi sehingga setiap halaman mendapatkan informasi yang konsisten.

Hubungan antara service, state halaman, dan widget adalah:

1. **Service:** Bertugas mengambil, mengirim, atau mengolah data, misalnya dari REST API.
2. **State halaman:** Menyimpan dan mengelola kondisi data yang digunakan oleh halaman.
3. **Widget:** Menampilkan data berdasarkan state yang tersedia dan diperbarui ketika terjadi perubahan.

**Contoh penerapan:**

Pada SI-FASKAM, service integrasi mengambil data pengguna dan postingan dari JSONPlaceholder. Data tersebut diolah menjadi model ringkas, kemudian ditampilkan melalui widget pada halaman integrasi.

Dengan pembagian tersebut, proses pengambilan data dan tampilan antarmuka menjadi lebih terstruktur.

## Soal 3 — Tata Letak Responsif

`LayoutBuilder` lebih tepat digunakan ketika ukuran ruang yang tersedia untuk sebuah widget perlu diketahui, sedangkan `MediaQuery.sizeOf` lebih tepat digunakan ketika membutuhkan ukuran keseluruhan layar perangkat.

**Contoh penerapan:**

Pada halaman daftar dan detail aplikasi:

- `LayoutBuilder` dapat digunakan untuk mengubah susunan daftar dan detail menjadi dua kolom ketika ruang yang tersedia cukup lebar.
- `MediaQuery.sizeOf` dapat digunakan untuk menyesuaikan ukuran atau tata letak berdasarkan ukuran layar perangkat secara keseluruhan.

Dengan demikian, tampilan aplikasi dapat menyesuaikan ruang yang tersedia dan tetap nyaman digunakan pada berbagai ukuran perangkat.

## Soal 4 — Keadaan Antarmuka

Keadaan kosong, gagal, dan memuat perlu dibedakan karena masing-masing menunjukkan kondisi aplikasi yang berbeda.

1. **Loading:** Ditampilkan ketika aplikasi sedang mengambil atau memproses data.
2. **Empty:** Ditampilkan ketika proses berhasil, tetapi tidak terdapat data yang dapat ditampilkan.
3. **Error:** Ditampilkan ketika proses gagal, misalnya karena koneksi internet bermasalah atau server tidak dapat diakses.

Apabila ketiganya menggunakan pesan yang sama, pengguna akan kesulitan memahami kondisi aplikasi dan tidak mengetahui tindakan yang perlu dilakukan.

**Contoh penerapan:**

Pada halaman integrasi SI-FASKAM, aplikasi menampilkan indikator loading ketika mengambil data API, pesan kondisi kosong ketika tidak ada data, dan pesan kesalahan beserta tombol coba lagi ketika permintaan gagal.

## Soal 5 — Aksesibilitas

Tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile adalah:

1. **Ukuran area sentuh**
   - Target praktis minimal 48 × 48 dp untuk komponen interaktif.
   - Diterapkan pada tombol, ikon, dan menu agar mudah disentuh pengguna.

2. **Kontras warna**
   - Menggunakan kombinasi warna teks dan latar belakang yang memiliki kontras memadai.
   - Untuk teks normal, target rasio kontras WCAG adalah minimal 4,5:1.
   - Diterapkan agar informasi tetap mudah dibaca.

3. **Label pada ikon**
   - Memberikan label atau petunjuk yang jelas pada elemen interaktif.
   - Dapat menggunakan `tooltip`, `Semantics`, atau `semanticLabel`.
   - Diterapkan agar fungsi ikon dapat dipahami, termasuk oleh pengguna pembaca layar.

Pemeriksaan tersebut membantu meningkatkan kemudahan penggunaan aplikasi bagi berbagai pengguna.

## Soal 6 — Candidate Release

Candidate Release adalah versi aplikasi yang sudah mendekati versi final dan disiapkan untuk menjalani pengujian sebelum dirilis secara resmi.

Komponen catatan rilis Candidate Release meliputi:

1. Nama dan versi aplikasi.
2. Tanggal pembuatan rilis.
3. Fitur utama yang tersedia.
4. Perbaikan dan perubahan yang dilakukan.
5. Teknologi dan versi framework yang digunakan.
6. Target platform dan hasil build.
7. Daftar pengujian yang telah dilakukan.
8. Keterbatasan aplikasi dan catatan masalah yang masih ditemukan.

Versi bertanda `rc` (*Release Candidate*) perlu dicatat dan diuji oleh pihak lain untuk memastikan aplikasi berjalan dengan baik pada perangkat dan kondisi penggunaan yang berbeda.

Pengujian oleh pihak lain juga membantu menemukan kesalahan yang mungkin belum ditemukan oleh pengembang. Jika tidak ditemukan masalah yang menghalangi rilis, versi tersebut dapat dilanjutkan menjadi versi final.

**Contoh penamaan versi:** `1.0.0-rc.1`.

---

## Kesimpulan

Integrasi project dan penyempurnaan UI/UX bertujuan menghasilkan aplikasi yang memiliki struktur data konsisten, pengelolaan state yang baik, tampilan responsif, aksesibilitas yang memadai, serta proses pengujian sebelum aplikasi dirilis. Seluruh aspek tersebut penting untuk meningkatkan kualitas dan keandalan aplikasi Flutter.