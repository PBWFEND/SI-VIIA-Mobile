

# Tugas 13 - Test Case dan Bug Fixes



## Identitas Mahasiswa



- **Nama:** Dede Dian Permana

- **NIM:** 230660221010

- **Kelas:** SI-VIIA

- **Mata Kuliah:** Pemrograman Aplikasi Bergerak

- **Project:** SiRuang Kampus



## 1. Deskripsi Project



Tugas 13 berfokus pada pengujian aplikasi dan perbaikan bug pada project SiRuang Kampus. Pengujian dilakukan terhadap validator input peminjaman, halaman File Picker, dan tampilan utama aplikasi.



## 2. Struktur Pengumpulan



```text

tugas-13/

└── 230660221010-DedeDianPermana/

    ├── test-case.md

    ├── bug-report.md
    ├── jawaban-quiz-pertemuan-13.md

    ├── test/

    │   ├── widget_test.dart

    │   ├── validasi_input_test.dart

    │   └── halaman_file_picker_test.dart

    ├── README.md

    └── refleksi.md

```



## 3. Pengujian



Pengujian otomatis menggunakan Flutter Test dengan tiga file:



- `widget_test.dart`

- `validasi_input_test.dart`

- `halaman_file_picker_test.dart`



Jumlah keseluruhan pengujian adalah 20 test dan semuanya berhasil dijalankan.



## 4. Bug yang Diperbaiki



Bug yang ditemukan adalah dokumen lama tetap ditampilkan ketika pengguna gagal memilih dokumen baru.



Perbaikan dilakukan pada penanganan error halaman File Picker dengan menghapus informasi dokumen lama ketika pemilihan gagal.



Pengujian regresi dilakukan melalui TC-17. TC-18 juga memastikan bahwa dokumen lama tetap ditampilkan ketika pengguna hanya membatalkan pemilihan.



## 5. Cara Menjalankan Pengujian



Pengujian dijalankan dari project utama SiRuang Kampus yang memiliki `pubspec.yaml` dan dependency Flutter.



Perintah untuk menjalankan seluruh pengujian:



```powershell

flutter test

```



Perintah untuk memeriksa kode:



```powershell

flutter analyze

```



## 6. Hasil Pengujian



| Pemeriksaan | Hasil |

|---|---|

| Pengujian validator | 12 lulus |

| Pengujian widget File Picker | 7 lulus |

| Pengujian widget utama | 1 lulus |

| Total pengujian | 20 lulus |

| Flutter Analyze | No issues found! |



## 7. Keterbatasan Pengujian



Pengujian File Picker menggunakan service tiruan (mock sederhana) sehingga tidak membuka File Explorer sungguhan. Pengujian pemilihan file melalui Chrome sebelumnya juga dilakukan secara manual.



Pengujian ini belum mencakup seluruh kemungkinan perangkat dan sistem operasi Android maupun iOS.



## 8. Pernyataan Penggunaan AI



Pengerjaan Tugas 13 dibantu ChatGPT untuk menganalisis bug, menyusun test case, membantu perbaikan kode, dan menyusun dokumentasi. Kode dan pengujian tetap diperiksa serta dijalankan menggunakan Flutter Analyze dan Flutter Test.






