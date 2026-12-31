# Catatan Keputusan Navigasi

| Keputusan | Pilihan | Alasan (merujuk IA/kebutuhan) |
|:----------|:--------|:------------------------------|
| Nama route | `/`, `/detail`, `/form` | Menggunakan nama yang singkat dan deskriptif sesuai dengan alur Information Architecture (IA) di Tugas 5. |
| Data antarlayar | Objek `Mitra` dikirim dari Beranda ke Detail, lalu ke Form. | Memenuhi F-03. Detail dan Form membutuhkan nama toko untuk ditampilkan, sehingga data harus dikirim agar layar tidak perlu melakukan *hardcode*. |
| Validator tiap field | Field "Nama Pemesan" wajib diisi (`trim().isEmpty`). | Memenuhi F-04. Nama pemesan sangat krusial untuk proses identifikasi pesanan oleh Mitra Pedagang. Field catatan dibiarkan opsional. |
| Feedback tiap aksi | `SnackBar` muncul setelah validasi sukses. | Memberikan kepastian kepada pengguna bahwa pesanan telah berhasil dikirim (simulasi), sehingga mereka tidak menekan tombol berulang kali. |