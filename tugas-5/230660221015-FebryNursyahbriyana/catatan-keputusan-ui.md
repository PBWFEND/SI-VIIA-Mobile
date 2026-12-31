# Catatan Keputusan UI/UX

| Keputusan | Pilihan | Alasan (merujuk kebutuhan/persona/prinsip) |
|:----------|:--------|:-------------------------------------------|
| Warna benih (Seed Color) | `Colors.orange` | Warna oranye diasosiasikan dengan makanan, membangkitkan selera makan, dan memberikan kesan hangat serta ramah untuk mahasiswa. |
| Bentuk status | `Chip` / `Container` berwarna | Menggunakan warna hijau untuk "Buka" dan merah untuk "Tutup" agar mahasiswa (Persona 1) bisa langsung memindai toko mana yang aktif tanpa harus membaca teks. |
| Posisi aksi utama | `FloatingActionButton.extended` di kanan bawah | Memenuhi prinsip *target sentuh* minimal 48x48dp. Aksi utama (filter/pencarian) diletakkan di jempol kanan bawah agar mudah dijangkau. |
| Hierarki teks | Judul tebal (Bold), sub-judul redup (Grey) | Memenuhi prinsip *hierarki visual*. Nama toko harus langsung terlihat menonjol dibandingkan kategori/jam buka. |
| Ikon Keranjang | Ikon `shopping_cart` di pojok kanan atas AppBar | Memenuhi prinsip *konsistensi* dan memberikan akses cepat bagi mahasiswa (Persona 1) untuk melihat pesanan yang belum di-checkout (F-03). |
| Opsi Pengambilan | Radio Button (Take Away / Diantar) di Detail Toko | Memenuhi kebutuhan F-04. Mahasiswa dengan waktu istirahat singkat bisa memilih "Take Away", sedangkan yang sedang di kelas bisa memilih "Diantar". |