# Refleksi

1. Hasil pengujian paling penting adalah seluruh 45 test otomatis lulus serta `flutter analyze` tanpa issue, karena ini memastikan integrasi alur daftar–form–bukti pekerjaan tidak merusak fitur tugas sebelumnya.
2. Batasan yang masih perlu diperbaiki adalah belum adanya pengujian pada emulator/perangkat Android dan belum ada screenshot GUI sebagai bukti manual, selain keterbatasan aplikasi yang masih memakai API simulasi serta data state sementara.
3. Tindakan utama sebelum UAS adalah menjalankan dan mendokumentasikan uji pada target Android (atau target final yang dipilih), melengkapi bukti screenshot alur utama, dan menambah test kecil untuk filter status.

## Deklarasi Penggunaan AI

Saya menggunakan AI coding assistant untuk membantu merangkum struktur dokumen Tugas 15 dan menyusun draft catatan pengujian berdasarkan hasil verifikasi yang benar-benar dijalankan. Saya memeriksa kesesuaian isi dengan project aktual, menjalankan `flutter analyze`, `flutter test`, dan `flutter build web`, serta mencantumkan batasan pengujian yang belum dilakukan (terutama pengujian Android).
