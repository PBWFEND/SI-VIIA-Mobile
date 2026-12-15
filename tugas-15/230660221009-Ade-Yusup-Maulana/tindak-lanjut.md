
# Tindak Lanjut Pengembangan dan Pengujian

## 1. Pendahuluan

Dokumen ini berisi daftar temuan selama proses pemeriksaan dan pengujian aplikasi integrasi data. Setiap temuan digunakan sebagai dasar untuk menentukan tindakan perbaikan atau pengembangan selanjutnya.

## 2. Daftar Temuan dan Tindak Lanjut

| No. | Temuan | Bukti atau Keterangan | Prioritas | Tindakan Selanjutnya | Status |
|---|---|---|---|---|---|
| 1 | Folder pengujian otomatis belum tersedia pada pemeriksaan awal | Perintah `flutter test` menghasilkan pesan Test directory "test" not found | Tinggi | Membuat folder `test` dan file `model_test.dart` | Selesai |
| 2 | Pengujian model data perlu dilakukan | Terdapat dua model, yaitu DataPengguna dan DataPengajuan | Tinggi | Membuat empat skenario pengujian model | Selesai |
| 3 | Kondisi error belum diuji secara langsung | Kode telah menyediakan tampilan error dan tombol Coba Lagi | Sedang | Melakukan pengujian ketika API tidak dapat diakses | Belum dilakukan |
| 4 | Kondisi data kosong belum diuji secara langsung | Kode telah menyediakan tampilan ketika daftarData kosong | Sedang | Menguji respons API dengan data kosong | Belum dilakukan |
| 5 | Pengujian pada perangkat Android belum dilakukan | Pengujian yang terdokumentasi menggunakan Google Chrome | Sedang | Menjalankan aplikasi pada emulator atau perangkat Android | Belum dilakukan |
| 6 | Data aplikasi menggunakan API simulasi | Menggunakan JSONPlaceholder | Rendah | Mempertahankan keterangan bahwa data merupakan simulasi | Dicatat |

## 3. Rencana Perbaikan

### A. Pengujian Fungsional

Melakukan pengujian tambahan terhadap kondisi error, data kosong, dan fitur tarik untuk memuat ulang agar seluruh kondisi tampilan dapat diperiksa secara langsung.

### B. Pengujian Perangkat

Melakukan pengujian pada perangkat Android untuk memastikan aplikasi dapat dijalankan pada platform selain browser.

### C. Evaluasi API

Memastikan penggunaan API JSONPlaceholder tetap dijelaskan sebagai simulasi data untuk kebutuhan pembelajaran.

## 4. Kesimpulan

Berdasarkan hasil pemeriksaan, pengujian otomatis model data telah berhasil dilakukan dan pemeriksaan kode tidak menemukan masalah. Beberapa pengujian fungsional tambahan masih perlu dilakukan agar dokumentasi dan hasil pengujian aplikasi semakin lengkap.
