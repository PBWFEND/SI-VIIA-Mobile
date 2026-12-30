# Skenario Uji Penerima — PresenGo (`1.0.0-rc.1`)

| Langkah | Tindakan | Hasil yang Diharapkan | Hasil Aktual | Status |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Buka aplikasi PresenGo | Halaman daftar tampil tanpa error dengan `AppBar` dan tombol `Ajukan` | Menunggu eksekusi aktual penguji | Belum diuji |
| 2 | Periksa daftar dan filter status | Data awal tampil atau pesan kosong muncul bila tidak ada data yang cocok | Menunggu eksekusi aktual penguji | Belum diuji |
| 3 | Buka detail salah satu item berdasarkan `id` | Halaman detail menampilkan judul, `id`, pemohon, ruang, tanggal, dan status yang sama | Menunggu eksekusi aktual penguji | Belum diuji |
| 4 | Ubah status pengajuan lalu kembali ke daftar | Status pada daftar ikut berubah sesuai status terbaru tanpa memuat ulang penuh | Menunggu eksekusi aktual penguji | Belum diuji |
| 5 | Tekan `Ajukan`, isi form valid, lalu simpan | Item baru muncul di daftar dan pesan konfirmasi tampil setelah proses selesai | Menunggu eksekusi aktual penguji | Belum diuji |
| 6 | Ubah lebar jendela/tampilan antara sempit (`400 px`) dan lebar (`>= 720 px`) | Tata letak menyesuaikan tanpa overflow dan tombol tetap nyaman ditekan | Menunggu eksekusi aktual penguji | Belum diuji |