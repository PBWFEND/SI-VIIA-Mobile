# Tugas 9 — Implementasi Konsumsi REST API (RuangKita)

| | |
|:--|:--|
| **Nama** | Agil Putra |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |

## 1. Deskripsi
Tugas ini mengimplementasikan konsumsi REST API pada aplikasi RuangKita. Halaman `HalamanApi` mengambil daftar peminjaman menggunakan metode GET dan mengirim pengajuan baru menggunakan metode POST. Tiga kondisi UI ditangani: loading (spinner), sukses (ListView), dan error (pesan + tombol retry). Seluruh logika HTTP terpisah di dalam class `RuangKitaService`.

## 2. Refleksi (3 Kalimat)
Bagian yang paling sulit dipahami adalah asynchronous programming karena saya harus memastikan alur `Future`, `async/await`, dan `setState` bekerja tanpa membekukan antarmuka pengguna. Parsing JSON juga menuntut ketelitian saat memetakan key dari endpoint simulasi (`title`, `body`) ke nama variabel yang lebih bermakna di aplikasi. Penanganan error menjadi tantangan tersendiri karena saya harus membedakan pesan untuk `TimeoutException`, kegagalan koneksi, dan status code agar pengguna mendapat informasi yang tepat.

## 3. Deklarasi Penggunaan AI
Deklarasi Penggunaan AI: ChatGPT — membantu menyusun kerangka service layer, pemetaan field JSONPlaceholder ke model `Peminjaman`, pola tiga state UI, dan dokumentasi; penyesuaian ke domain RuangKita, pemilihan endpoint, serta pengujian manual diverifikasi oleh penulis.