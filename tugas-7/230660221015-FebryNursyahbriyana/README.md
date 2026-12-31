# Tugas 7 — MVP Awal dengan Data Lokal (KampusFood)

| | |
|:--|:--|
| **Nama:** | Feby Nursyahbriyana | 
| **NIM:** | 230660221015  |

## 1. Deskripsi Tugas
Tugas ini mengimplementasikan fitur CRUD (Create, Read, Update, Delete) pada aplikasi KampusFood menggunakan StatefulWidget dan `setState`. Data pesanan yang diinput melalui form checkout akan disimpan ke dalam list memori, lalu ditampilkan di halaman riwayat. Pengguna dapat mengubah status pesanan (Update) dan menghapus riwayat pesanan (Delete) dengan konfirmasi.

## 2. Refleksi (3 Kalimat)
Bagian tersulit adalah memastikan referensi objek `Pesanan` yang ada di dalam `List` bisa diperbarui statusnya secara langsung tanpa merusak urutan index pada saat `setState` dipanggil. Saya juga harus teliti menggunakan `indexWhere` berdasarkan `id` unik agar fungsi hapus (`removeWhere`) tidak salah sasaran jika ada pesanan dengan nama yang sama. Proses ini menyadarkan saya bahwa manajemen *state* dan kunci data (`id`) sangat krusial untuk mencegah *bug* pada aplikasi berskala besar.

## 3. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: Gemini — membantu menyusun implementasi StatefulWidget untuk CRUD, struktur data `List`, dan logika konfirmasi `AlertDialog`; hasilnya diverifikasi oleh penulis.