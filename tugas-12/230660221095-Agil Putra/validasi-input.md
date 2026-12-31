# Validasi Input — RuangKita

| Input | Aturan client | Pemeriksaan server | Pesan error |
|:------|:--------------|:-------------------|:------------|
| Nama Peminjam | Wajib isi, min. 3 karakter | Panjang maksimal 100 karakter, sanitasi karakter aneh | "Nama wajib diisi" / "Nama minimal 3 karakter" |
| Nomor HP | Wajib isi, diawali '08', 10-13 digit | Format regex nomor Indonesia, cek duplikasi | "Nomor HP harus diawali 08" / "Panjang harus 10-13 digit" |
| Durasi Pinjam | Wajib isi, berupa angka, > 0 | Maksimal durasi 8 jam per hari | "Harus berupa angka" / "Durasi harus lebih dari 0" |
| Keperluan | (Opsional) | Sanitasi dari karakter berbahaya (XSS) | - |
| Foto Bukti | Ekstensi gambar, maks. 2MB | Cek MIME type, scan file berbahaya | "Format file tidak didukung" |