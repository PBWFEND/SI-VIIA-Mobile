# Refleksi Tugas 12 — SI RAKUS

1. Risiko keamanan paling penting pada project adalah data buku yang tidak sesuai aturan dapat dikirim melalui form, sementara API simulasi yang digunakan belum menyediakan pemeriksaan aturan bisnis katalog di sisi server.
2. Mitigasi yang dipilih adalah menambahkan validator client untuk field wajib, batas panjang, tahun, stok, dan pola barcode, menggunakan endpoint HTTPS, membatasi permission kamera pada fitur pemindai, serta menampilkan pesan error yang tidak memuat informasi rahasia.
3. Hal yang masih perlu diperbaiki adalah menambahkan validasi server-side dan kontrol akses ketika project memakai backend perpustakaan nyata, serta menerapkan secure storage dan penghapusan token saat logout apabila autentikasi ditambahkan.
