# Refleksi Integrasi Project dan Candidate Release — Tugas 14

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA

1. **Integrasi Lintas Halaman dan Model Bersama:** Menggabungkan modul pengambilan data API, halaman detail berdasarkan `id`, serta formulir unggah berkas ke dalam satu alur (`DetailPeminjamanModel`) menunjukkan pentingnya satu model data bersama agar pembaruan status di halaman pengajuan langsung tercermin di halaman detail maupun daftar utama.
2. **Penyempurnaan UI/UX dan Responsivitas:** Pengujian pada dua ukuran lebar layar (`400 px` dan `900 px`) menggunakan `LayoutBuilder` serta penerapan target sentuh minimal `48 px` membuat aplikasi nyaman digunakan baik pada layar sempit maupun layar lebar tanpa risiko *overflow*.
3. **Kesiapan Candidate Release:** Melalui proses `flutter analyze`, `flutter test`, dan pengujian alur penerima secara terstruktur, versi `1.0.0-rc.1` siap diuji pihak lain sambil mencatat batasan bahwa penyimpanan permanen ke backend produksi dan build APK Android masih menjadi tahap lanjutan.