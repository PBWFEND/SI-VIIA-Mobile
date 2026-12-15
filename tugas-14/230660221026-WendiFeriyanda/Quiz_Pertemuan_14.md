# QUIZ PERTEMUAN 14
## Integrasi Project dan Penyempurnaan UI/UX

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Pertemuan:** 14  
**CPMK:** CPMK-5  

**Nama:** Wendi Feriyanda  
**NPM:** 230660221026  
**Kelas:** SI-VIIA  

---

### Soal 1 — Integrasi Fitur

**Mengapa perlu satu model data bersama?**

Satu model data bersama diperlukan supaya seluruh fitur dalam aplikasi menggunakan struktur data yang sama. Misalnya, aplikasi memiliki model `Buku` yang terdiri dari beberapa atribut seperti ID, judul, penulis, dan status buku. Model tersebut dapat digunakan oleh halaman katalog, detail buku, maupun peminjaman.

Dengan menggunakan satu model data, informasi yang ditampilkan di setiap halaman menjadi lebih konsisten. Selain itu, ketika ada perubahan struktur data, developer cukup melakukan perubahan pada satu model saja tanpa harus memperbarui banyak model yang berbeda.

**Apa risiko jika setiap halaman memiliki model data sendiri?**

Jika setiap halaman memiliki model data sendiri, ada beberapa risiko yang bisa terjadi, yaitu:

1. **Data tidak konsisten**, karena setiap halaman mungkin menggunakan nama atau tipe atribut yang berbeda.
2. **Kode menjadi berulang**, karena proses parsing, validasi, dan pengolahan data harus dibuat berkali-kali.
3. **Sulit melakukan perubahan**, karena ketika ada atribut baru, semua model harus diperbarui satu per satu.
4. **Sulit mengintegrasikan fitur**, karena data dari satu halaman mungkin perlu dikonversi terlebih dahulu sebelum digunakan halaman lain.
5. **Pengujian menjadi lebih sulit**, karena setiap model membutuhkan pengujian tersendiri.

Jadi, penggunaan satu model data bersama dapat membuat aplikasi lebih terstruktur, konsisten, dan mudah dikembangkan.

---

### Soal 2 — Sumber Data

**Apa yang dimaksud dengan satu sumber data (Single Source of Truth)?**

Single Source of Truth adalah konsep ketika data utama aplikasi dikelola melalui satu sumber yang menjadi acuan bagi seluruh halaman. Dengan begitu, setiap halaman menggunakan data yang sama dan tidak memiliki salinan data sendiri yang berpotensi berbeda.

Contohnya, data buku dikelola melalui satu service. Ketika pengguna menambahkan buku, halaman lain dapat mengambil data terbaru dari service tersebut sehingga informasi yang ditampilkan tetap konsisten.

**Apa hubungan antara service, state halaman, dan widget?**

Ketiganya memiliki peran yang berbeda tetapi saling berhubungan:

1. **Service** bertugas mengambil, menyimpan, dan mengolah data, misalnya dari API, database, atau penyimpanan lokal.
2. **State halaman** bertugas mengelola data yang akan ditampilkan, termasuk kondisi loading, error, dan hasil data. State juga mengatur pembaruan tampilan menggunakan `setState`.
3. **Widget** merupakan bagian tampilan yang menampilkan data dari state dan menerima tindakan pengguna, seperti menekan tombol atau mengisi formulir.

Alur kerjanya dimulai ketika pengguna melakukan tindakan melalui widget. Kemudian state halaman memanggil service untuk memproses data. Setelah service memberikan hasil, state diperbarui sehingga widget menampilkan informasi terbaru.

Dengan pembagian tugas tersebut, kode aplikasi menjadi lebih terorganisir dan setiap bagian memiliki tanggung jawab yang jelas.

---

### Soal 3 — Tata Letak Responsif

**Apa perbedaan MediaQuery.sizeOf(context) dan LayoutBuilder?**

Perbedaan keduanya terletak pada ukuran yang digunakan sebagai dasar untuk menentukan tata letak.

- `MediaQuery.sizeOf(context)` digunakan untuk mendapatkan ukuran keseluruhan layar perangkat, seperti lebar dan tinggi layar.
- `LayoutBuilder` digunakan untuk mengetahui ukuran ruang yang tersedia bagi widget berdasarkan batasan dari parent atau widget induknya.

**Kapan LayoutBuilder lebih tepat digunakan?**

LayoutBuilder lebih tepat digunakan ketika tata letak harus menyesuaikan ruang yang benar-benar tersedia untuk sebuah widget. Hal ini berguna ketika widget ditempatkan di dalam panel, kolom, dialog, atau tampilan layar terbagi.

Contohnya, ketika membuat halaman daftar buku dan detail buku. Jika lebar ruang kurang dari 600 piksel, aplikasi dapat menampilkan satu panel saja dan halaman detail dibuka secara terpisah. Namun, jika lebar ruang mencapai 600 piksel atau lebih, daftar dan detail buku dapat ditampilkan berdampingan.

Contoh penerapannya:

```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth >= 600) {
      return Row(
        children: [
          Expanded(
            flex: 2,
            child: DaftarBuku(),
          ),
          Expanded(
            flex: 3,
            child: DetailBuku(),
          ),
        ],
      );
    }

    return DaftarBuku();
  },
)
```

Dengan demikian, LayoutBuilder membuat tampilan lebih fleksibel karena menyesuaikan ukuran ruang yang tersedia, bukan hanya ukuran layar secara keseluruhan.

---

### Soal 4 — Keadaan Antarmuka

**Mengapa kondisi loading, empty, dan error harus dibedakan?**

Ketiga kondisi tersebut harus dibedakan karena memiliki arti dan penyebab yang berbeda.

1. **Loading** adalah kondisi ketika aplikasi sedang mengambil data dan belum menerima hasilnya. Tampilan yang sesuai adalah indikator loading atau animasi proses.
2. **Empty** adalah kondisi ketika pengambilan data berhasil, tetapi memang belum ada data yang tersedia. Contohnya, aplikasi menampilkan pesan "Belum ada buku" dan memberikan petunjuk untuk menambahkan buku.
3. **Error** adalah kondisi ketika aplikasi gagal mengambil data, misalnya karena jaringan internet terputus atau server bermasalah. Tampilan yang sesuai adalah pesan kesalahan dan tombol untuk mencoba kembali.

**Apa akibatnya jika ketiga kondisi tersebut menggunakan pesan yang sama?**

Jika semuanya menggunakan pesan "Tidak ada data", pengguna akan kesulitan memahami kondisi aplikasi yang sebenarnya. Ketika data masih dimuat, pengguna bisa mengira datanya kosong. Ketika terjadi error, pengguna mungkin menganggap datanya hilang, padahal hanya ada masalah koneksi.

Selain itu, pengguna tidak mengetahui tindakan yang harus dilakukan. Developer juga akan lebih sulit menemukan masalah karena kondisi error tidak ditampilkan dengan jelas.

Oleh karena itu, loading, empty, dan error harus memiliki tampilan serta pesan yang berbeda agar aplikasi lebih mudah dipahami dan digunakan.

---

### Soal 5 — Aksesibilitas

**Sebutkan tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile!**

Menurut saya, ada tiga pemeriksaan dasar yang perlu diperhatikan ketika mengembangkan aplikasi mobile.

**1. Ukuran area sentuh**

Tombol dan ikon yang dapat ditekan sebaiknya memiliki ukuran area sentuh minimal sekitar 48 x 48 dp. Tujuannya agar pengguna lebih mudah menekan tombol tanpa kesulitan.

Dalam Flutter, hal ini dapat diterapkan menggunakan `IconButton`, `ElevatedButton`, atau `ConstrainedBox` dengan ukuran minimum 48 dp.

**2. Kontras warna teks**

Warna teks dan latar belakang harus memiliki perbedaan yang cukup jelas agar informasi mudah dibaca. Untuk teks biasa, rasio kontras yang disarankan minimal 4,5 : 1.

Contohnya, menggunakan teks berwarna gelap di atas latar belakang terang agar tulisan tidak sulit dilihat.

**3. Label untuk pembaca layar**

Tombol, ikon, dan gambar yang memiliki fungsi penting sebaiknya diberikan label yang dapat dikenali oleh pembaca layar seperti TalkBack.

Dalam Flutter, hal tersebut dapat diterapkan menggunakan `tooltip`, `Semantics(label: ...)`, atau `semanticLabel` pada komponen yang sesuai.

Selain ketiga pemeriksaan tersebut, aplikasi juga sebaiknya diuji dengan ukuran font sistem yang diperbesar agar tulisan tidak terpotong atau keluar dari area tampilan.

---

### Soal 6 — Candidate Release

**Apa saja komponen yang perlu dicatat dalam Candidate Release?**

Dalam Candidate Release, terdapat beberapa informasi yang perlu dicatat agar versi aplikasi dapat diperiksa dan diuji dengan jelas, yaitu:

1. **Nomor versi**, untuk mengetahui versi aplikasi yang sedang diuji.
2. **Tanggal rilis**, untuk mengetahui kapan versi tersebut dibuat.
3. **Daftar fitur**, berisi fitur yang sudah tersedia di dalam aplikasi.
4. **Perbaikan bug**, berisi masalah yang sudah diperbaiki.
5. **Known issues**, yaitu masalah yang masih ditemukan dan belum diperbaiki.
6. **Perubahan dari versi sebelumnya**, untuk menjelaskan pembaruan yang dilakukan.
7. **Lingkungan pengujian**, seperti perangkat, versi Android, dan versi Flutter yang digunakan.
8. **Hasil pengujian**, untuk mengetahui fitur yang berhasil atau masih mengalami masalah.
9. **Cara instalasi**, berisi petunjuk memasang dan menjalankan aplikasi.
10. **Penguji atau penanggung jawab**, untuk mengetahui pihak yang melakukan pengujian.
11. **Keputusan rilis**, untuk menentukan apakah aplikasi sudah layak dilanjutkan ke versi final atau masih membutuhkan perbaikan.

**Mengapa versi RC perlu dicatat dan diuji oleh pihak lain?**

Versi RC atau Release Candidate merupakan versi kandidat final yang dianggap sudah siap, tetapi masih perlu melalui pengujian sebelum dinyatakan sebagai versi final.

Versi RC perlu dicatat agar proses pengembangan dapat dilacak dengan jelas. Jika ditemukan kesalahan, developer dapat mengetahui versi mana yang mengalami masalah dan melakukan perbaikan pada versi berikutnya.

Pengujian oleh pihak lain juga diperlukan karena developer terkadang sudah terbiasa dengan alur aplikasi sehingga tidak menyadari beberapa kekurangan. Pengguna atau penguji lain dapat mencoba aplikasi dari sudut pandang yang berbeda dan menemukan masalah yang sebelumnya tidak terpikirkan.

Dengan adanya pengujian dari pihak lain, aplikasi dapat diperiksa secara lebih objektif sebelum dinyatakan siap digunakan.

Contoh alur Candidate Release:

```text
Fitur selesai
     |
Versi 1.0.0-rc.1
     |
Pengujian
     |
Ditemukan bug?
   /       \
 Ya         Tidak
 |            |
Perbaikan    Versi final
 |            |
1.0.0-rc.2   1.0.0
 |
Pengujian ulang
```

---

## Kesimpulan

Integrasi project dan penyempurnaan UI/UX diperlukan agar aplikasi tidak hanya memiliki fitur yang berjalan, tetapi juga memiliki struktur data yang konsisten, tampilan yang responsif, serta mudah digunakan. Selain itu, pengujian dan pencatatan versi rilis membantu memastikan aplikasi sudah diperiksa sebelum digunakan oleh pengguna.