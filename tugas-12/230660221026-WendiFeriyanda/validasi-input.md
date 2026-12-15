# Validasi Input — SI RAKUS

Validasi client diterapkan pada form simulasi tambah buku di `lib/halaman-api.dart` menggunakan fungsi pada `lib/validators/validasi_buku.dart`.

| Input | Aturan client | Pemeriksaan server | Pesan error |
|:------|:--------------|:-------------------|:------------|
| Judul buku | Wajib diisi, 2–120 karakter setelah `trim()` | API simulasi memeriksa request dan response HTTP, tetapi tidak menyediakan aturan domain SI RAKUS yang dapat diverifikasi. Backend perpustakaan nyata harus memeriksa ulang panjang dan field wajib. | `Judul buku wajib diisi.`, `Judul buku minimal 2 karakter.`, atau `Judul buku maksimal 120 karakter.` |
| Penulis | Wajib diisi, 2–80 karakter | Belum ada pemeriksaan domain di server simulasi; perlu validasi ulang di backend nyata. | `Penulis wajib diisi.` atau pesan batas panjang. |
| Penerbit | Wajib diisi, 2–80 karakter | Belum ada pemeriksaan domain di server simulasi; perlu validasi ulang di backend nyata. | `Penerbit wajib diisi.` atau pesan batas panjang. |
| Tahun terbit | Wajib berupa bilangan bulat dalam rentang 1000–2100 | API simulasi tidak menjamin rentang tahun; backend nyata harus memeriksa tipe dan rentang kembali. | `Tahun terbit harus berupa bilangan bulat.` atau `Masukkan tahun antara 1000–2100.` |
| Kategori | Wajib diisi, 2–40 karakter | Belum ada daftar kategori resmi di backend simulasi; backend nyata harus memeriksa daftar kategori yang diizinkan. | `Kategori wajib diisi.` atau pesan batas panjang. |
| Ringkasan | Wajib diisi, 10–500 karakter | API simulasi tidak menegakkan batas panjang domain; backend nyata perlu memeriksa kembali. | `Ringkasan wajib diisi.` atau pesan batas panjang. |
| Jumlah stok | Wajib berupa bilangan bulat 0–9999; angka negatif dan desimal ditolak | API simulasi tidak menjamin aturan stok; backend nyata harus memeriksa tipe dan rentang kembali. | `Stok harus berupa bilangan bulat.` atau `Stok harus berada pada rentang 0–9999.` |
| Kode barcode / ISBN | Opsional. Jika diisi, 3–40 karakter dan hanya huruf, angka, serta tanda hubung | API simulasi tidak memeriksa keunikan barcode. Backend nyata harus memeriksa format sesuai standar yang dipakai dan memastikan barcode tidak duplikat. | `Kode barcode harus berisi 3–40 karakter.` atau pesan karakter yang diizinkan. |

## Perbedaan validasi client dan server

Validasi client mencegah input yang jelas salah sebelum request dikirim dan memberi pesan langsung kepada pengguna. Namun, endpoint `https://api.restful-api.dev/objects` adalah API simulasi publik. Project ini hanya memeriksa status HTTP serta bentuk response; tidak ada bukti bahwa endpoint tersebut menjalankan aturan bisnis katalog buku seperti validasi stok, kategori, atau keunikan barcode.

Karena itu, kolom pemeriksaan server di atas menjelaskan pemeriksaan yang harus tersedia pada backend perpustakaan nyata, bukan mengklaim bahwa API simulasi sudah melakukannya. Jika SI RAKUS kelak menggunakan backend sendiri, seluruh aturan domain harus diterapkan kembali pada backend.

## Tiga kelompok validator yang dapat diuji

1. **Teks wajib dan batas panjang** — `ValidasiBuku.teksWajib()` untuk judul, penulis, penerbit, kategori, dan ringkasan.
2. **Bilangan bulat dan rentang** — `ValidasiBuku.tahunTerbit()` dan `ValidasiBuku.jumlahStok()`.
3. **Pola kode** — `ValidasiBuku.kodeBarcode()` untuk kode opsional yang hanya mengizinkan huruf, angka, dan tanda hubung.

Test otomatis disediakan pada `test/validasi_buku_test.dart`. Jalankan `flutter test` untuk memeriksa kasus valid dan tidak valid.
