# Catatan Keputusan Data

| Keputusan | Pilihan Anda | Alasan (merujuk kebutuhan) |
|:----------|:-------------|:---------------------------|
| Field model | `id`, `namaRuang`, `namaPeminjam`, `tanggal`, `status` | Field ini diambil langsung dari form Tugas 6 (F-01) dan kebutuhan untuk memantau status (F-06). |
| Kunci data (`id`) | Menggunakan `DateTime.now().millisecondsSinceEpoch.toString()` | Memastikan setiap pengajuan baru memiliki ID unik yang tidak akan bentrok dengan data lain. |
| Operasi CRUD per kebutuhan | Create (F-01), Read (F-06), Update (F-06), Delete (F-01). | Create untuk mengajukan. Read untuk daftar. Update untuk status. Delete untuk membatalkan/menghapus pengajuan. |
| Keputusan persistensi | Tidak menggunakan `shared_preferences` (hanya in-memory). | Sesuai batas cakupan, data disimpan di dalam `List` state. Data akan hilang saat aplikasi ditutup. |