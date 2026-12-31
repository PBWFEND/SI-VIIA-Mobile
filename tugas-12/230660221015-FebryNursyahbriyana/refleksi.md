# Refleksi Tugas 12

1. **Risiko keamanan paling penting** pada project KampusFood adalah potensi injeksi data atau *spamming* pesanan palsu jika form tidak divalidasi dengan ketat sebelum dikirim ke server.
2. **Mitigasi yang dipilih** adalah dengan menerapkan validasi berlapis pada sisi *client* menggunakan `TextFormField` dan `validator`, seperti pengecekan panjang karakter, awalan nomor HP, dan batas nominal pembayaran.
3. **Hal yang masih perlu diperbaiki** adalah penerapan HTTPS yang ketat pada *backend* nyata serta penggunaan `flutter_secure_storage` untuk menyimpan token JWT saat fitur login benar-benar diimplementasikan pada aplikasi.