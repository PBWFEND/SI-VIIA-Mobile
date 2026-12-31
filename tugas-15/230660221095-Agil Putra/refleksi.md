# Refleksi Tugas 15

1. **Skenario paling menentukan** yang diuji adalah alur utama, yaitu menampilkan daftar peminjaman, memeriksa isian, mengirim pengajuan, dan menangani gangguan koneksi, karena keempatnya membentuk inti layanan peminjaman ruangan pada RuangKita. Bukti `tc01` sampai `tc05` memperlihatkan alur itu dapat dijalankan pada peramban Chrome.
2. **Keterbatasan yang masih tersisa** mencakup ketergantungan pada layanan JSONPlaceholder, belum tersambungnya sejumlah fitur lama ke alur utama, serta data yang hanya tersimpan di memori sehingga hilang ketika aplikasi ditutup.
3. **Rencana tindak lanjut menjelang UAS** adalah menyatukan seluruh fitur ke dalam satu alur aplikasi, menambahkan uji otomatis sederhana, merapikan catatan `flutter analyze`, dan mencoba kembali alur utama di emulator Android agar bukti pengujian bertambah lengkap.

## Pernyataan Penggunaan AI
ChatGPT dipakai sebagai alat bantu menyusun kerangka laporan dan daftar skenario pengujian. Pengujian, tangkapan layar, serta pemeriksaan terhadap kode dilakukan sendiri oleh penulis.