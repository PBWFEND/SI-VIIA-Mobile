# Tugas 3 — Halaman Aplikasi Sederhana

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Domain** | Kantin Kampus (KampusFood) |

## 1. Deskripsi Halaman

Halaman ini merupakan halaman utama (Dashboard) aplikasi **KampusFood** yang dirancang dengan konsep *multi-vendor* (mirip GoFood). Halaman ini berfungsi sebagai pusat informasi bagi mahasiswa untuk melihat ringkasan aktivitas belanja mereka dan mencari pedagang makanan di sekitar kampus. Antarmuka dibangun menggunakan `Scaffold` dengan `AppBar` berjudul "KampusFood" dan `body` yang tersusun dari `Column` agar elemen tersusun dari atas ke bawah. Di bagian atas terdapat `Row` yang berisi tiga kotak ringkasan (Keranjang, Pesanan Diproses, dan Riwayat), lalu diikuti oleh daftar mitra pedagang yang ditampilkan menggunakan `ListView.builder` yang dibungkus `Expanded` agar dapat digulir dengan lancar.

## 2. Data yang Ditampilkan

Aplikasi ini menampilkan 3 kotak ringkasan status dan daftar mitra pedagang (data statis) sebagai berikut:

**Ringkasan Status:**
1. **Keranjang**: Menampilkan 2 Item (belum di-checkout).
2. **Diproses**: Menampilkan 1 Pesanan (sedang disiapkan).
3. **Selesai**: Menampilkan 5 Riwayat pesanan.

**Daftar Mitra Pedagang (Minimal 4 entri):**
1. **Warteg Bu Budi** (Kategori: Makanan Berat, Status: Buka)
2. **Ayam Geprek Mas Joko** (Kategori: Makanan Berat, Status: Buka)
3. **Kopi Senja & Snack** (Kategori: Minuman & Jajanan, Status: Buka)
4. **Bakso Urat Pak Kumis** (Kategori: Makanan Berat, Status: Tutup)
5. **Es Teh Indonesia** (Kategori: Minuman, Status: Buka)

## 3. Widget yang Digunakan

Dalam membangun halaman ini, digunakan minimal 3 layout dan beberapa widget pendukung:
*   **`MaterialApp`**: Sebagai root aplikasi yang mengatur tema (warna dasar oranye).
*   **`Scaffold`**: Menyediakan struktur dasar halaman (AppBar dan Body).
*   **`AppBar`**: Menampilkan judul aplikasi "KampusFood" dan ikon pencarian.
*   **`Column`**: Layout vertikal untuk menyusun sapaan, kotak ringkasan, dan daftar mitra.
*   **`Padding`**: Memberikan jarak (spasi) di sekeliling teks dan kotak agar tidak menempel di layar.
*   **`Row`**: Layout horizontal untuk menyusun tiga kotak ringkasan status secara berdampingan.
*   **`Expanded`**: Memastikan kotak ringkasan di dalam `Row` terbagi rata, dan membungkus `ListView` agar tidak terjadi error *RenderFlex overflow*.
*   **`ListView.builder`**: Menampilkan daftar mitra pedagang secara dinamis dan dapat digulir (scrollable).
*   **`Card` & `ListTile`**: Membuat setiap baris mitra pedagang terlihat rapi seperti kartu, lengkap dengan avatar, teks judul, sub-judul, dan status.
*   **`Container`**: Digunakan untuk membuat kotak status "Buka/Tutup" dengan warna kustom (hijau/merah).

## 4. Refleksi (3 Kalimat)

Widget layout yang paling sulit saya rangkai adalah saat menyusun tiga kotak ringkasan di dalam `Row`, karena saya harus memastikan ukurannya proporsional dan tidak meluap (overflow) di layar kecil. Saya harus menggunakan `Expanded` dan mengatur `padding` dengan cermat agar tampilannya tetap rapi. Selain itu, penggunaan `ListView` yang dibungkus dengan `Expanded` di dalam `Column` juga menantang, namun hal ini berhasil saya atasi agar daftar mitra bisa digulir dengan lancar.