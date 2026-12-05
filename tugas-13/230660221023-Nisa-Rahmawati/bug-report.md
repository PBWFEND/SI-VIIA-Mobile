# Laporan Bug dan Perbaikan — Sistem Informasi Perpustakaan Kampus

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA

| Bagian | Isi |
|:-------|:----|
| **ID bug** | `BUG-01` |
| **Skenario reproduksi** | 1. Buka halaman pengajuan berkas perpustakaan.<br>2. Masukkan NIM dengan spasi pemisah bacaan seperti `"2306 6022 1023"`, atau pilih dokumen hasil pemindaian (*scanner*) yang memiliki ekstensi huruf besar atau spasi di ujung seperti `"  Surat_Bebas_Pustaka.PDF  "` (`ekstensi: " PDF "`).<br>3. Jalankan proses validasi formulir dan lampiran berkas. |
| **Expected result** | Sistem menormalisasi spasi pemisah pada NIM serta membersihkan spasi dan huruf kapital pada ekstensi file sehingga dokumen `.PDF` dan NIM 12 digit yang sah diterima valid. |
| **Actual result** | Sebelum perbaikan, validator menolak kedua input tersebut dengan pesan `"Format NIM tidak valid..."` dan `"Format file .pdf  tidak didukung..."` meskipun datanya sah. |
| **Dugaan penyebab** | Pada `PerpustakaanValidator` versi sebelumnya (`tugas-12`), pengecekan `ekstensiDiizinkan.contains(extBersih)` hanya melakukan `.toLowerCase()` tanpa `.trim()` dan tidak memiliki mekanisme *fallback* pengambilan ekstensi dari `namaFile` ketika properti `ekstensi` kosong/berspasi. Selain itu, `validasiNim` hanya memanggil `.trim()` di ujung teks tanpa menghapus spasi di tengah digit NIM. |
| **Perbaikan** | Memperbarui `lib/validators/perpustakaan_validator.dart` dan `lib/services/berkas_perangkat_service.dart` dengan:<br>1. Menambahkan `.replaceAll(' ', '')` sebelum pengecekan pola `^\d{12}$` pada `validasiNim()`.<br>2. Menambahkan `.trim().toLowerCase().replaceAll('.', '')` pada parameter `ekstensi` serta ekstraksi cadangan dari `namaFile.split('.').last` pada `validasiBerkasLampiran()`. |
| **Test regresi** | Menambahkan test case otomatis **`TC-08 (Regresi BUG-01)`** pada `test/perpustakaan_regression_test.dart` dan menjalankannya dengan perintah `flutter test`. Seluruh 8 skenario pengujian dinyatakan **PASS (All tests passed)** dan `flutter analyze` melaporkan **No issues found!**. |