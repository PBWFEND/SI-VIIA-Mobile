# Refleksi — Tugas 13 SI RAKUS

1. Risiko bug yang paling penting pada project SI RAKUS adalah data buku yang baru dikirim melalui POST tidak muncul lagi ketika halaman katalog dibuka dari alur pemindaian barcode.
2. Perbaikan yang dipilih adalah menyimpan response POST pada cache sesi di service, menggabungkannya dengan hasil GET berdasarkan ID server, dan menambahkan test regresi menggunakan `MockClient`.
3. Hal yang masih perlu diperbaiki adalah penyimpanan data yang permanen melalui backend yang sesuai, karena cache saat ini hanya bertahan selama aplikasi berjalan.

**Deklarasi AI:** ChatGPT digunakan sebagai alat bantu untuk menyusun test case, dokumentasi bug, serta rancangan test regresi. Kode dan hasil pengujian harus diperiksa dan diverifikasi kembali oleh penulis pada project lokal.
