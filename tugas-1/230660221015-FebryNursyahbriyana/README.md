# Tugas 1 — Identifikasi Kebutuhan Aplikasi Bergerak

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Domain** | Kantin Kampus (KampusFood - Multi-Vendor Food Ordering) |

## 1. Deskripsi Sistem

Sistem yang akan dibangun adalah **KampusFood**, sebuah aplikasi mobile multi-vendor (mirip GoFood/ShopeeFood) yang menghubungkan mahasiswa dengan berbagai pedagang atau mitra makanan di sekitar kampus. Pengguna utamanya adalah mahasiswa/dosen yang ingin memesan makanan, dan pengguna lainnya adalah Mitra Pedagang (pemilik toko/warteg) serta Admin. Masalah nyata saat ini adalah mahasiswa sering membuang waktu untuk berkeliling mencari makan, antrean panjang di jam istirahat, dan pedagang kesulitan mengelola pesanan yang masuk secara bersamaan. Solusi ini cocok berbentuk aplikasi mobile karena pemesanan makanan biasanya dilakukan dalam **sesi penggunaan singkat** (mahasiswa hanya butuh beberapa klik untuk memesan di sela-sela jam kuliah) dan mengandalkan **interaksi sentuh** pada layar kecil agar mereka bisa memesan dengan cepat dari mana saja di area kampus. 

## 2. Diagram Arsitektur

Berikut adalah diagram arsitektur sistem yang menggambarkan alur komunikasi antara aplikasi mobile, backend, dan database:

![Diagram arsitektur](diagram.png)

File sumber diagram lengkap dapat dilihat pada file [`diagram.mmd`](diagram.mmd). Alur komunikasinya: aplikasi mengirim HTTP Request ke backend, backend meng-query atau mengubah data di database, database mengembalikan hasilnya ke backend, lalu backend mengirim HTTP Response ke aplikasi.

## 3. Tabel Kebutuhan

Adapun kebutuhan fungsional aplikasi mobile KampusFood yang berhasil diidentifikasi dapat dilihat pada tabel di bawah ini:

| No. | Permintaan | Pengguna | Karakteristik Mobile yang Terkait | Fitur Aplikasi | Materi Pemenuh |
|:---:|:-----------|:---------|:----------------------------------|:---------------|:---------------|
| 1 | Melihat daftar mitra pedagang/toko makanan di sekitar kampus | Mahasiswa/dosen | **Layar kecil dan variatif**: informasi toko harus ringkas dan mudah dipindai | Halaman daftar mitra (list view dengan kartu), search bar | Minggu 2–3 (UI/UX), Minggu 5–6 (data lokal) |
| 2 | Melihat daftar menu spesifik dari toko yang dipilih | Mahasiswa/dosen | **Sesi penggunaan singkat**: alur lihat menu harus cepat | Halaman detail toko, daftar menu, indikator stok | Minggu 2–3 (UI/UX), Minggu 7–9 (REST API) |
| 3 | Memasukkan menu ke keranjang (belum checkout) dan melihat total | Mahasiswa/dosen | **Interaksi sentuh**: tombol tambah/kurang dan keranjang mudah dijangkau | Fitur keranjang belanja (Cart), validasi jumlah pesanan | Minggu 4 (navigasi), Minggu 10 (validasi) |
| 4 | Melakukan checkout pesanan dan memilih metode (ambil sendiri/diantar) | Mahasiswa/dosen | **Konteks bergerak**: pesanan bisa dibuat dari mana saja | Form checkout, integrasi REST API submit pesanan | Minggu 7–9 (REST API), Minggu 10 (validasi) |
| 5 | Melacak status pesanan (Disiapkan / Siap Diambil / Selesai) dan riwayat | Mahasiswa/dosen | **Sesi singkat** dan **konteks bergerak**: tidak perlu bolak-balik ke toko | Halaman pelacakan status, notifikasi lokal/push, halaman riwayat | Minggu 11 (fitur perangkat: notifikasi) |
| 6 | Menyimpan data keranjang dan riwayat saat koneksi terbatas | Mahasiswa/dosen | **Konektivitas terbatas**: data tidak hilang saat sinyal lemah | Penyimpanan lokal (cache/local storage) | Minggu 5–6 (data lokal) |
| 7 | Memperbarui status pesanan dan mengelola stok menu oleh toko | Mitra Pedagang | **Interaksi sentuh dan sesi singkat**: update status harus cepat | Dashboard Mitra (di luar aplikasi mahasiswa) | **Di luar lingkup (backend SI)** — dilakukan melalui panel backend |

Catatan lingkup: baris 1–6 dikerjakan pada aplikasi mobile, sedangkan baris 7 menjadi tugas backend SI; aplikasi mobile hanya menampilkan hasilnya.

## 4. Bukti Environment Siap

Sebagai bukti bahwa environment pengembangan telah siap, berikut adalah tautan lampiran gambar yang diperlukan:

| Bukti | File |
|:------|:-----|
| `flutter doctor -v` sebelum perbaikan | [`flutter-doctor/sebelum.png`](flutter-doctor/sebelum.png) |
| `flutter doctor -v` sesudah perbaikan | [`flutter-doctor/sesudah.png`](flutter-doctor/sesudah.png) |
| Aplikasi berjalan (target web Chrome) | [`aplikasi.png`](aplikasi.png) |

## 5. Refleksi

Fitur perangkat yang paling relevan untuk aplikasi KampusFood adalah notifikasi. Notifikasi sangat dibutuhkan karena mahasiswa sering memesan makanan di sela-sela jam kuliah yang singkat dan perlu tahu secara *real-time* jika pesanan mereka sudah siap diambil. Dengan notifikasi, mahasiswa tidak perlu terus-menerus membuka aplikasi atau menunggu di depan toko, sehingga waktu mereka lebih efisien.