# Tugas 7 — MVP Awal dengan Data Lokal (RuangKita)

| | |
|:--|:--|
| **Nama** | Agil Putra |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita (Peminjaman Ruang/Laboratorium Kampus) |

## 1. Deskripsi Tugas
Tugas ini mengimplementasikan fitur CRUD (Create, Read, Update, Delete) pada aplikasi RuangKita menggunakan StatefulWidget dan `setState`. Data peminjaman yang diinput melalui form akan disimpan ke dalam list memori, lalu ditampilkan di halaman daftar. Pengguna dapat mengubah status peminjaman (Update) dan menghapus riwayat peminjaman (Delete) dengan konfirmasi.

## 2. Refleksi (3 Kalimat)
Bagian tersulit adalah memastikan referensi objek `DataPeminjaman` yang ada di dalam `List` bisa diperbarui statusnya secara langsung tanpa merusak urutan index pada saat `setState` dipanggil. Saya juga harus teliti menggunakan `removeWhere` atau posisi index yang tepat agar fungsi hapus tidak salah sasaran jika ada data dengan nama ruang yang sama. Proses ini menyadarkan saya bahwa manajemen *state* dan kunci data (`id`) sangat krusial untuk mencegah *bug* pada aplikasi berskala besar.

## 3. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun implementasi StatefulWidget untuk CRUD, struktur data `List`, dan logika konfirmasi `AlertDialog`; hasilnya diverifikasi oleh penulis.