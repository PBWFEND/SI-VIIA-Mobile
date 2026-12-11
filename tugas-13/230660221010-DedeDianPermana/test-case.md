

# Test Case - SiRuang Kampus



**Mata Kuliah:** Pemrograman Aplikasi Bergerak  

**Tugas:** 13 - Test Case dan Bug Fixes  

**Nama:** Dede Dian Permana  

**NIM:** 230660221010  

**Kelas:** SI-VIIA  



## 1. Daftar Test Case



Pengujian dilakukan menggunakan Flutter Test pada project SiRuang Kampus. Seluruh test case berikut telah dijalankan melalui perintah `flutter test`.



| ID | Skenario | Kondisi awal | Langkah | Expected result | Actual result | Status |

|---|---|---|---|---|---|---|

| TC-01 | Input wajib kosong | Validator tersedia. | Berikan nilai kosong dan spasi pada validator wajib. | Input ditolak dengan pesan wajib diisi. | Pesan wajib diisi muncul. | Lulus |

| TC-02 | Nama ruangan terlalu pendek | Validator nama ruangan tersedia. | Masukkan nama satu karakter. | Nama ditolak karena kurang dari 2 karakter. | Pesan minimal 2 karakter muncul. | Lulus |

| TC-03 | Nama ruangan terlalu panjang | Validator nama ruangan tersedia. | Masukkan nama 51 karakter. | Nama ditolak karena melebihi 50 karakter. | Pesan maksimal 50 karakter muncul. | Lulus |

| TC-04 | Kategori tidak memenuhi batas minimum | Validator kategori tersedia. | Masukkan kategori dua karakter, lalu kategori valid. | Kategori pendek ditolak dan kategori valid diterima. | Hasil validasi sesuai aturan. | Lulus |

| TC-05 | Tanggal kalender tidak valid | Validator tanggal tersedia. | Uji `10-11-2026` dan `31-02-2026`. | Tanggal valid diterima dan tanggal tidak valid ditolak. | Tanggal valid diterima dan tanggal tidak valid ditolak. | Lulus |

| TC-06 | Tanggal menggunakan nama bulan | Validator tanggal tersedia. | Masukkan `10 November 2026`. | Tanggal diterima. | Tanggal diterima. | Lulus |

| TC-07 | Format tanggal salah | Validator tanggal tersedia. | Masukkan `2026/11/10`. | Format tanggal ditolak. | Validasi mengembalikan pesan kesalahan. | Lulus |

| TC-08 | Rentang waktu valid | Validator waktu tersedia. | Masukkan `09.00 - 11.00`. | Rentang waktu diterima. | Rentang waktu diterima. | Lulus |

| TC-09 | Waktu selesai lebih awal | Validator waktu tersedia. | Masukkan `15.00 - 13.00`. | Rentang waktu ditolak. | Pesan waktu selesai harus setelah waktu mulai muncul. | Lulus |

| TC-10 | Format waktu salah | Validator waktu tersedia. | Masukkan `09:00 sampai 11:00`. | Format waktu ditolak. | Validasi mengembalikan pesan kesalahan. | Lulus |

| TC-11 | Tujuan terlalu pendek | Validator tujuan tersedia. | Masukkan `Tes`, kemudian tujuan valid. | Tujuan pendek ditolak dan tujuan valid diterima. | Hasil validasi sesuai aturan. | Lulus |

| TC-12 | Tujuan terlalu panjang | Validator tujuan tersedia. | Masukkan tujuan 201 karakter. | Tujuan ditolak karena melebihi 200 karakter. | Pesan maksimal 200 karakter muncul. | Lulus |

| TC-13 | Tampilan awal File Picker | Halaman File Picker dibuka dengan service tiruan. | Tampilkan halaman tanpa memilih dokumen. | Judul, status awal, dan tombol pilih dokumen terlihat. | Semua komponen tampil. | Lulus |

| TC-14 | Memilih dokumen valid | Service tiruan mengembalikan dokumen PDF 900 KB. | Tekan tombol Pilih Dokumen. | Nama, ukuran, dan status berhasil dipilih ditampilkan. | Informasi dokumen tampil dengan benar. | Lulus |

| TC-15 | Pemilihan dokumen dibatalkan | Service tiruan mengembalikan null. | Tekan tombol Pilih Dokumen. | Pesan pembatalan muncul tanpa error. | Pesan pembatalan tampil. | Lulus |

| TC-16 | Penanganan pesan error | Service tiruan menghasilkan exception. | Jalankan pemilihan dokumen yang gagal. | Pesan error tampil tanpa awalan Exception. | Pesan error bersih dan tombol Coba Lagi tampil. | Lulus |

| TC-17 | Dokumen lama setelah pemilihan gagal | Dokumen lama sudah berhasil ditampilkan. | Pilih dokumen baru yang menghasilkan error. | Dokumen lama dihapus dan pesan error ditampilkan. | Dokumen lama hilang dan pesan error tampil. | Lulus |

| TC-18 | Pembatalan setelah memilih dokumen | Dokumen lama sudah berhasil dipilih. | Batalkan pemilihan dokumen berikutnya. | Dokumen lama tetap ditampilkan. | Dokumen lama tetap tampil dan status pembatalan muncul. | Lulus |

| TC-19 | Tombol coba lagi | Pemilihan pertama menghasilkan error dan pemilihan kedua berhasil. | Tekan tombol Coba Lagi. | Dokumen baru berhasil dipilih. | Dokumen baru tampil dan pesan error hilang. | Lulus |

| TC-20 | Aplikasi utama ditampilkan | Widget SiRuangApp tersedia. | Jalankan pengujian dengan `pumpWidget`. | Widget utama SiRuangApp berhasil dibuat. | Widget ditemukan sesuai harapan. | Lulus |



## 2. Ringkasan Hasil Pengujian



| Jenis Pengujian | Jumlah | Hasil |

|---|---:|---|

| Validator input | 12 | Lulus |

| Widget File Picker | 7 | Lulus |

| Widget aplikasi utama | 1 | Lulus |

| **Total** | **20** | **Semua lulus** |



## 3. Perintah Pengujian



Pengujian dilakukan menggunakan perintah:



1. `flutter test test/validasi_input_test.dart`

2. `flutter test test/halaman_file_picker_test.dart`

3. `flutter test`



Hasil pengujian keseluruhan:



**20 tests passed.**



## 4. Kesimpulan



Berdasarkan hasil pengujian, validasi input dan fitur File Picker SiRuang Kampus berjalan sesuai skenario yang telah ditentukan. Pengujian regresi juga memastikan bahwa bug tampilan dokumen lama setelah pemilihan dokumen gagal telah diperbaiki.




