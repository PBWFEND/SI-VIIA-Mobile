# Validasi Input — KampusFood

| Input | Aturan client | Pemeriksaan server | Pesan error |
|:------|:--------------|:-------------------|:------------|
| Nama Pemesan | Wajib isi, min. 3 karakter | Panjang maksimal 100 karakter, tidak boleh karakter aneh | "Nama wajib diisi" / "Nama minimal 3 karakter" |
| Nomor HP | Wajib isi, diawali '08', 10-13 digit | Format regex nomor Indonesia, cek duplikasi | "Nomor HP harus diawali 08" / "Panjang harus 10-13 digit" |
| Nominal Pembayaran | Wajib isi, berupa angka, > 0 | Nominal harus sama dengan total harga keranjang | "Harus berupa angka" / "Nominal harus lebih dari 0" |
| Catatan Tambahan | Maksimal 100 karakter | Sanitasi dari karakter berbahaya (XSS) | "Catatan maksimal 100 karakter" |
| Foto Bukti | Ekstensi gambar, maks. 2MB | Cek MIME type, scan file berbahaya | "Format file tidak didukung" |