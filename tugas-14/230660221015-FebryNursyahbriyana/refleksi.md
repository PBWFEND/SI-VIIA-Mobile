# Refleksi Tugas 14

1. **Bagian tersulit** adalah menyatukan model data dari Tugas 9 (API) dengan form dari Tugas 12. Saya harus memastikan ketika tombol ditekan dan API berhasil, daftar pesanan di halaman yang sama langsung ter-*refresh* secara otomatis tanpa harus me-restart aplikasi.
2. **Penyempurnaan UI/UX** yang paling mencolok adalah penggunaan `LayoutBuilder`, yang membuat aplikasi terasa seperti aplikasi web profesional saat dibuka di laptop (2 kolom), namun tetap nyaman digunakan di layar HP (1 kolom).
3. **Hal yang masih perlu diperbaiki** adalah penanganan *state management* tingkat lanjut. Saat ini, *state* masih dikelola secara lokal menggunakan `setState`, yang mana akan sangat kompleks jika aplikasi KampusFood nantinya memiliki 10+ halaman.