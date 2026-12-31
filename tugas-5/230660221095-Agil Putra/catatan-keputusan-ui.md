# Catatan Keputusan UI/UX

| Keputusan | Pilihan Anda | Alasan (merujuk kebutuhan/persona/prinsip) |
|:----------|:-------------|:--------------------------------------------|
| Warna benih (Seed Color) | Hijau (`Colors.green`) | Warna hijau melambangkan ketenangan dan identik dengan lingkungan kampus, cocok untuk aplikasi bernama RuangKita. |
| Bentuk status | Label berwarna (Container dengan border) | Memenuhi prinsip hierarki dan keterbacaan. Status "Disetujui" (hijau), "Ditolak" (merah), "Menunggu" (oranye) mudah dibedakan oleh mahasiswa (Persona 1) tanpa harus membaca teks panjang. |
| Posisi aksi utama | `FloatingActionButton.extended` di kanan bawah | Memenuhi prinsip target sentuh. FAB memiliki ukuran besar dan posisi yang mudah dijangkau jempol saat menggunakan ponsel (Persona 1). |
| Hierarki teks | Nama Ruangan (Tebal), Tanggal/Jam (Reguler), Status (Kecil & Berwarna) | Memudahkan pemindaian cepat (scanning). Mahasiswa bisa langsung melihat ruangan apa yang dipinjam, lalu melihat statusnya. |