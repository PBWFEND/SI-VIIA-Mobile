# Tindak Lanjut — KampusFood

| No. | Temuan dan bukti | Prioritas | Tindakan perbaikan | Status |
|:---:|:-----------------|:---------|:------------------|:------:|
| 1 | Data masih dari API simulasi JSONPlaceholder (`tc01-daftar.png`) | Tinggi | Menyiapkan kontrak API backend KampusFood nyata dan mengganti `_baseUrl` | Belum |
| 2 | Beberapa fitur (CRUD lokal Tugas 7, lampiran foto Tugas 11, validasi HP Tugas 12, cegah double submit Tugas 13) belum aktif pada `main.dart` yang diuji | Tinggi | Menyatukan semua fitur ke satu alur `main.dart` (menu/navigasi) | Belum |
| 3 | Pengujian emulator Android/perangkat fisik belum menyeluruh | Sedang | Menjalankan alur utama di emulator `Medium_Phone_API_37.0` dan mencatat hasilnya | Proses |
| 4 | Data lokal belum persisten (in-memory) | Sedang | Menambahkan persistensi (`shared_preferences` / database lokal) | Belum |
| 5 | Autentikasi/token belum diimplementasikan | Sedang | Menambahkan alur login dan penyimpanan token aman | Belum |
| 6 | Peringatan `deprecated_member_use` (`groupValue`, `onChanged`, `value`) di file Tugas 7/12 | Rendah | Migrasi ke API pengganti (mis. `RadioGroup`, `initialValue`) | Belum |
| 7 | Nama file kebab-case (`halaman-api.dart`, dll.) memicu info lint | Rendah | Biarkan (mengikuti ketentuan nama file panduan) atau ubah jika tidak mengganggu | Belum |