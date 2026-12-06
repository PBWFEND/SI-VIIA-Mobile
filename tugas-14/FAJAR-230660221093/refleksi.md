# Refleksi Tugas 14

1. Pada tugas ini saya belajar bahwa integrasi bukan hanya menggabungkan halaman, tetapi menyamakan model data, status, dan alur perubahan state agar data tetap konsisten. Saya menghubungkan form pengajuan ke daftar dan memastikan status pesanan yang ditandai selesai langsung berubah di daftar.
2. Bagian yang paling perlu diperhatikan adalah menjaga kompatibilitas dengan fitur/tugas sebelumnya. Saya memperbaiki struktur kode setelah perubahan integrasi dan memastikan seluruh test lama tetap lulus (`flutter test`, 45 test).
3. Saya juga belajar pentingnya menulis batasan pengujian dengan jujur: build web, analyze, dan test berhasil dijalankan, tetapi emulator/perangkat Android tidak tersedia pada sesi ini sehingga build APK Android tidak saya klaim sudah diuji.

## Deklarasi Penggunaan AI

Saya menggunakan AI coding assistant untuk membantu merapikan integrasi alur, memperbaiki UI/UX (filter, FAB, form responsif), dan menyusun dokumen Tugas 14. Saya meninjau hasilnya dengan membaca perubahan kode, menjalankan `flutter analyze`, `flutter test`, dan `flutter build web`, serta mencatat batasan yang belum diuji.
