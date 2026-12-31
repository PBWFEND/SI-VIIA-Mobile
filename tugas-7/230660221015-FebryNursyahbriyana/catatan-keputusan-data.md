# Catatan Keputusan Data

| Keputusan | Pilihan | Alasan (merujuk kebutuhan) |
|:----------|:--------|:---------------------------|
| Field model | `id`, `namaPemesan`, `totalHarga`, `metode`, `status` | Mewakili entitas pesanan utuh. `nama` & `metode` untuk identifikasi (F-04), `status` untuk pelacakan (F-05). |
| Kunci data (`id`) | Timestamp (milidetik saat ini) | Dijamin unik setiap detiknya. Mencegah bentrok jika ada dua pesanan dengan nama yang sama persis. |
| Operasi CRUD per kebutuhan | Create dari Form, Read di Riwayat, Update Status, Delete Hapus | Memenuhi seluruh siklus hidup pesanan (F-04, F-05). Pengguna bisa membatalkan pesanan (Delete). |
| Keputusan persistensi | *In-memory* (menggunakan `List`) | Sesuai batasan tugas. Data hanya bertahan saat aplikasi berjalan. Jika butuh permanen, akan diimplementasikan `shared_preferences` di tugas mendatang. |