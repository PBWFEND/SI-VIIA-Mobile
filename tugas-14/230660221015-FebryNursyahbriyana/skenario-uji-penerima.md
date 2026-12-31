# Skenario Uji Penerima

*(Catatan: Pengujian dilakukan pada target Web / Chrome karena Android SDK belum tersedia).*

| Langkah | Tindakan | Hasil yang diharapkan | Hasil aktual | Status |
|:--------|:---------|:----------------------|:-------------|:------:|
| 1 | Buka aplikasi di Chrome | Halaman awal tampil, indikator loading muncul, lalu daftar pesanan muncul. | Sesuai harapan | Lulus |
| 2 | Kecilkan jendela browser (lebar < 720px) | Tampilan berubah menjadi 1 kolom (List di atas, Form di bawah). | Sesuai harapan | Lulus |
| 3 | Besarkan jendela browser (lebar > 720px) | Tampilan berubah menjadi 2 kolom (List kiri, Form kanan). | Sesuai harapan | Lulus |
| 4 | Kosongkan form, klik "Kirim Pesanan" | Muncul pesan error "Mitra wajib diisi" dan "Item wajib diisi". | Sesuai harapan | Lulus |
| 5 | Isi form dengan benar, klik "Kirim" | Tombol berubah menjadi ikon loading (mencegah klik ganda). | Sesuai harapan | Lulus |
| 6 | Tunggu proses selesai | Daftar pesanan bertambah dan muncul SnackBar "Pesanan berhasil ditambahkan!". | Sesuai harapan | Lulus |