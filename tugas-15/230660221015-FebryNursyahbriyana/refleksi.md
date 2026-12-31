# Refleksi Tugas 15

1. **Hasil pengujian paling penting** adalah verifikasi alur utama (menampilkan daftar pesanan, validasi form, mengirim pesanan, dan penanganan error koneksi) karena itulah inti proses pemesanan KampusFood. Dengan bukti screenshot `tc01`–`tc05`, alur tersebut terbukti berjalan di target Chrome dan hasil build APK juga berhasil dibuat (47,7 MB).
2. **Batasan yang masih perlu diperbaiki** adalah ketergantungan pada API simulasi, belum aktifnya beberapa fitur (CRUD lokal, lampiran foto, validasi HP, pencegah double submit) pada layar yang diuji, serta data lokal yang masih in-memory sehingga hilang saat aplikasi ditutup.
3. **Tindakan utama sebelum UAS** adalah menyatukan fitur-fitur ke dalam satu alur `main.dart`, merapikan `flutter analyze` agar tidak ada peringatan yang mengganggu, serta menguji ulang alur utama pada emulator Android agar bukti pengujian lebih lengkap.

## Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka dokumentasi, pemetaan kebutuhan, dan skenario pengujian; seluruh pengujian, tangkapan layar, serta verifikasi kode dilakukan oleh penulis.