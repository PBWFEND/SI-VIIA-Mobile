# Refleksi — Tugas 13

Melalui pengerjaan tugas ini, saya memahami bahwa pengujian diperlukan untuk memeriksa apakah fitur aplikasi berjalan sesuai dengan hasil yang diharapkan. Pengujian dilakukan melalui Flutter Widget Test dan pengujian manual menggunakan Google Chrome. Saya menemukan kendala pada test TC-05 karena item surat yang baru ditambahkan belum terlihat pada `ListView.builder`. Kendala tersebut diperbaiki dengan menambahkan langkah scroll pada kode pengujian sebelum memeriksa keberadaan surat. Setelah perbaikan, seluruh lima widget test berhasil dijalankan.

Dari tugas ini, saya juga memahami pentingnya membandingkan hasil yang diharapkan dengan hasil aktual, menganalisis penyebab kegagalan, dan melakukan pengujian ulang setelah perbaikan. Namun, pengujian penolakan izin kamera masih belum dapat dilakukan karena keterbatasan lingkungan pengujian melalui Google Chrome.

## Deklarasi Penggunaan AI

Saya menggunakan ChatGPT sebagai alat bantu untuk memahami hasil pengujian, menyusun dokumentasi, dan menganalisis penyebab kegagalan TC-05. Perbaikan kode pengujian dan hasil akhirnya saya verifikasi kembali menggunakan perintah Flutter.