\# Ringkasan Integrasi Project SI-FASKAM



\## 1. Deskripsi Project



SI-FASKAM (Sistem Informasi Pengaduan Fasilitas Kampus) merupakan aplikasi berbasis Flutter yang digunakan untuk membantu pengguna menyampaikan dan mengelola pengaduan terkait fasilitas kampus.



Aplikasi ini menyediakan fitur pencatatan pengaduan, pencarian data, pengambilan foto, pengelolaan status, serta integrasi data dari REST API.



\## 2. Fitur yang Terintegrasi



| No. | Fitur | Keterangan |

|---|---|---|

| 1 | Pengelolaan pengaduan | Menambahkan, melihat, mengubah, dan menghapus data pengaduan. |

| 2 | Pencarian pengaduan | Mencari pengaduan berdasarkan kategori, lokasi, deskripsi, dan status. |

| 3 | Pengambilan foto | Mengambil foto melalui kamera atau memilih gambar dari galeri. |

| 4 | Detail pengaduan | Menampilkan informasi lengkap pengaduan yang dipilih. |

| 5 | Pengelolaan status | Menggunakan status Menunggu, Diproses, dan Selesai. |

| 6 | Integrasi REST API | Mengambil dan menggabungkan data pengguna dan postingan dari JSONPlaceholder. |



\## 3. Alur Integrasi Aplikasi



Alur utama pengelolaan pengaduan:



1\. Pengguna membuka halaman utama SI-FASKAM.

2\. Pengguna melihat daftar pengaduan yang tersedia.

3\. Pengguna dapat mencari pengaduan berdasarkan informasi yang tersedia.

4\. Pengguna menambahkan pengaduan melalui formulir.

5\. Pengguna mengisi kategori, lokasi, dan deskripsi pengaduan.

6\. Pengguna dapat mengambil foto melalui kamera atau memilih foto dari galeri.

7\. Data ditampilkan pada halaman konfirmasi.

8\. Setelah dikonfirmasi, data pengaduan disimpan ke daftar aplikasi.

9\. Pengguna dapat membuka detail, mengubah, menghapus, atau mengubah status pengaduan.



Alur integrasi REST API:



1\. Pengguna membuka halaman integrasi.

2\. Aplikasi memanggil service integrasi.

3\. Aplikasi mengambil data pengguna dan postingan dari JSONPlaceholder.

4\. Kedua permintaan dijalankan menggunakan Future.wait.

5\. Data pengguna dan postingan digabungkan berdasarkan userId.

6\. Hasil penggabungan ditampilkan dalam bentuk daftar data ringkas.



\## 4. Model dan Status Data



Model `Pengaduan` digunakan untuk menyimpan informasi pengaduan, yaitu:



\- id

\- kategori

\- lokasi

\- deskripsi

\- status

\- fotoBytes



Model `DataPengajuanRingkas` digunakan untuk menampilkan hasil integrasi REST API, yaitu:



\- id

\- userId

\- namaPengguna

\- email

\- judul

\- deskripsi

\- status



Status pengaduan yang digunakan:



| Status | Keterangan |

|---|---|

| Menunggu | Pengaduan belum diproses. |

| Diproses | Pengaduan sedang ditangani. |

| Selesai | Pengaduan telah diselesaikan. |



\## 5. Penanganan Kondisi Aplikasi



Aplikasi menyediakan beberapa penanganan kondisi, antara lain:



\- Menampilkan indikator loading ketika data integrasi sedang dimuat.

\- Menampilkan pesan kesalahan apabila pengambilan data API gagal.

\- Menyediakan tombol untuk mencoba mengambil data kembali.

\- Menampilkan kondisi kosong apabila tidak terdapat data.

\- Menangani pembatalan dan kesalahan ketika pengguna mengambil foto.



\## 6. Teknologi yang Digunakan



| Teknologi | Kegunaan |

|---|---|

| Flutter | Pengembangan antarmuka aplikasi. |

| Dart | Bahasa pemrograman aplikasi. |

| Material 3 | Komponen dan desain antarmuka. |

| HTTP | Mengirim permintaan ke REST API. |

| Image Picker | Mengambil foto dari kamera atau galeri. |

| JSONPlaceholder | Sumber data REST API untuk integrasi. |



\## 7. Keterbatasan Aplikasi



1\. Data pengaduan utama masih disimpan sementara di memori aplikasi.

2\. Data pengaduan utama belum menggunakan database permanen.

3\. Data integrasi berasal dari layanan JSONPlaceholder dan bukan data pengaduan kampus yang sebenarnya.

4\. Data yang ditampilkan dari REST API digunakan untuk kebutuhan demonstrasi integrasi.

5\. Data pengaduan yang tersimpan di memori dapat kembali ke kondisi awal ketika aplikasi dimulai ulang.



\## 8. Kesimpulan



Integrasi project SI-FASKAM menggabungkan fitur pengelolaan pengaduan, pengambilan foto, pencarian, pengelolaan status, halaman detail, dan pengambilan data dari REST API. Integrasi ini membuat alur aplikasi lebih lengkap untuk mendukung demonstrasi sistem informasi pengaduan fasilitas kampus.

