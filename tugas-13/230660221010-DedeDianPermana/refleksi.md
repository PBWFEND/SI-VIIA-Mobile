# Refleksi Tugas 13 - Test Case dan Bug Fixes



Pengujian pada project SiRuang Kampus membantu memastikan bahwa validasi input dan fitur File Picker berjalan sesuai dengan skenario yang diharapkan.



Bug yang ditemukan adalah dokumen lama masih ditampilkan ketika pemilihan dokumen baru gagal karena informasi dokumen sebelumnya belum dibersihkan dari state aplikasi.



Perbaikan dilakukan dengan menghapus data dokumen lama ketika terjadi kegagalan, menambahkan pengujian otomatis menggunakan service tiruan, dan menjalankan pengujian regresi untuk memastikan bug tidak muncul kembali.


