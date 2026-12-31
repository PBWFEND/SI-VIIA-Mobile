# Catatan Keputusan Navigasi

| Keputusan | Pilihan Anda | Alasan (merujuk IA/kebutuhan) |
|:----------|:-------------|:------------------------------|
| Nama route | `/`, `/form`, `/detail` | Nama route dibuat singkat, deskriptif, dan mudah diingat agar konsisten antara diagram dan kode. |
| Data antarlayar | Mengirim objek `Map<String, dynamic>` (data ruangan) ke halaman detail. | Memenuhi F-06. Detail hanya bersifat *read-only* untuk menampilkan informasi ruangan yang dipilih tanpa mengubah datanya. |
| Validator tiap field | Nama Peminjam: wajib isi. Keperluan: wajib isi & min. 5 karakter. | Memastikan data yang dikirim ke backend (F-02) valid dan tidak membuang kuota server untuk data sampah. |
| Feedback tiap aksi | `SnackBar` setelah klik "Kirim Pengajuan". | Memberikan kepastian kepada mahasiswa bahwa data telah diproses, mencegah klik ganda (double submit). |