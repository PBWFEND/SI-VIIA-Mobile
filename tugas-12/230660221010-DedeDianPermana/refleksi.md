Risiko keamanan paling penting pada project adalah data input dan dokumen yang belum diverifikasi oleh server karena aplikasi masih mengandalkan validasi di sisi client.

Mitigasi yang dipilih adalah menerapkan validator pada formulir peminjaman, membatasi dokumen ke format PDF, DOC, dan DOCX dengan ukuran maksimal 5 MB, serta menampilkan pesan error umum kepada pengguna.

Hal yang masih perlu diperbaiki adalah menyediakan backend dengan validasi server, autentikasi dan pengelolaan token, penyimpanan data permanen, serta pemeriksaan dokumen di server.
