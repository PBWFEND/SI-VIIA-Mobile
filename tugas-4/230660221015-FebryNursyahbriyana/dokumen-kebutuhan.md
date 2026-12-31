# Dokumen Kebutuhan dan User Flow — KampusFood

## 1. Deskripsi Aplikasi
KampusFood adalah aplikasi mobile multi-vendor yang dirancang untuk menghubungkan mahasiswa dengan berbagai mitra pedagang makanan di sekitar kampus. Masalah utama yang dihadapi mahasiswa saat ini adalah waktu istirahat yang terbatas namun harus berebut antrean panjang atau berkeliling jauh untuk mencari makan. Solusi berbentuk aplikasi mobile ini dipilih karena mahasiswa dapat memesan makanan secara *real-time* langsung dari ponsel mereka di sela-sela jam kuliah, memanfaatkan interaksi sentuh layar kecil untuk proses pemesanan yang cepat, dan memantau status pesanan tanpa harus berdiri menunggu di depan toko.

## 2. User Persona

### Persona 1 — Rian — Mahasiswa
| Komponen | Isi |
|:---------|:----|
| Nama dan peran | Rian — Mahasiswa Pengguna KampusFood |
| Tujuan | Memesan makanan dengan cepat agar tidak terlambat masuk kelas berikutnya. |
| Kendala | Waktu istirahat hanya 30 menit, antrean di kantin/warung sering sangat panjang, dan tidak mengetahui stok menu yang tersisa. |
| Perangkat dan konteks | Ponsel Android, digunakan di area kampus saat jam istirahat atau sela-sela perkuliahan. |
| Frekuensi penggunaan | 3–5 kali per minggu (saat jam makan siang). |

### Persona 2 — Bu Budi — Mitra Pedagang
| Komponen | Isi |
|:---------|:----|
| Nama dan peran | Bu Budi — Pemilik Warteg Mitra KampusFood |
| Tujuan | Mengelola pesanan masuk dan memperbarui status agar pelanggan tidak menunggu terlalu lama. |
| Kendala | Pesanan masuk secara bersamaan saat jam sibuk dan pencatatan pesanan manual sering tertukar atau terlewat. |
| Perangkat dan konteks | Tablet/Ponsel yang diletakkan di meja kasir warung. |
| Frekuensi penggunaan | Setiap hari kerja selama jam operasional warung (pagi hingga sore). |

## 3. Kebutuhan Fungsional

| ID | Rumusan Kebutuhan | Terkait Persona |
|:---|:------------------|:----------------|
| F-01 | Mahasiswa dapat melihat daftar mitra pedagang beserta status buka/tutupnya. | Persona 1 |
| F-02 | Mahasiswa dapat mencari nama menu atau nama toko menggunakan kolom pencarian. | Persona 1 |
| F-03 | Mahasiswa dapat menambahkan menu yang dipilih ke dalam keranjang pesanan. | Persona 1 |
| F-04 | Mahasiswa dapat melakukan checkout pesanan dengan memilih metode pengambilan (ambil sendiri/diantar). | Persona 1 |
| F-05 | Mahasiswa dapat melacak status pesanan (Disiapkan / Siap Diambil / Selesai). | Persona 1 |
| F-06 | Mitra pedagang dapat memperbarui status pesanan masuk (dari Disiapkan menjadi Siap Diambil). | Persona 2 |
| F-07 | Mitra pedagang dapat mengubah ketersediaan menu (Tersedia / Habis). | Persona 2 |

## 4. Kebutuhan Nonfungsional

| ID | Kategori | Rumusan | Kriteria Terukur |
|:---|:---------|:--------|:-----------------|
| NF-01 | Kinerja | Aplikasi menampilkan daftar mitra pedagang dengan cepat. | Daftar mitra tampil kurang dari 3 detik pada jaringan 4G. |
| NF-02 | Kegunaan | Alur pemesanan makanan oleh mahasiswa tidak boleh berbelit. | Proses dari memilih menu hingga checkout selesai maksimal dalam 5 langkah. |

## 5. Prioritas Fitur (MoSCoW)

| Prioritas | ID Kebutuhan | Alasan |
|:----------|:-------------|:-------|
| Must have | F-01, F-02, F-03, F-04, F-05 | Sangat krusial karena merupakan alur utama (core) yang dibutuhkan mahasiswa untuk bisa memesan makanan hingga menerimanya. |
| Should have | F-06 | Penting untuk mitra pedagang, namun jika belum ada, status pesanan bisa di-update manual sementara oleh admin. |
| Could have | - | - |
| Won't have (saat ini) | F-07 | Manajemen stok oleh mitra akan ditangani sepenuhnya melalui Dashboard Backend SI (di luar lingkup aplikasi mobile mahasiswa). |

## 6. Pemetaan Kebutuhan ke Antarmuka

| ID Kebutuhan | Rumusan (ringkas) | Prioritas | Halaman yang Memenuhi | Widget yang Direncanakan (P3) |
|:-------------|:------------------|:----------|:----------------------------|:------------------------------|
| F-01 | Melihat daftar mitra pedagang | Must | Halaman Beranda (Utama) | `Scaffold` + `ListView.builder` + `Card` |
| F-02 | Mencari nama menu/toko | Must | Halaman Beranda (Atas) | `TextField` (Search Bar) + `Row` |
| F-03 | Menambahkan menu ke keranjang | Must | Halaman Detail Toko | `Column` + `ElevatedButton` (Tambah) |
| F-04 | Checkout pesanan | Must | Halaman Keranjang / Checkout | `Form` + `Column` + `TextField` (Catatan) |
| F-05 | Melacak status pesanan | Must | Halaman Status Pesanan | `Column` + `ListView` + `Text` berwarna |
| F-06 | Update status pesanan (Mitra) | Should | (Halaman Mitra di luar UI Mahasiswa) | *Backend/Panel Mitra* |

## 7. User Flow (Alur Utama: Mahasiswa Memesan Makanan)

```mermaid
flowchart TD
    S(["Mulai: Mahasiswa membuka aplikasi"]) --> A["Halaman Beranda: Daftar Mitra"]
    A --> B["Pilih Toko Mitra"]
    B --> C["Halaman Detail Toko: Pilih Menu"]
    C --> D["Halaman Keranjang: Cek Pesanan"]
    D --> E["Halaman Checkout: Isi Data"]
    E --> F{"Data Checkout Valid?"}
    F -- "Tidak (Kosong)" --> G["Tampilkan Pesan Error"]
    G --> E
    F -- "Ya" --> H["Kirim Pesanan ke Backend"]
    H --> I{"Pesanan Berhasil?"}
    I -- "Tidak (Koneksi Putus)" --> J["Tampilkan Opsi Coba Lagi"]
    J --> H
    I -- "Ya" --> K["Halaman Status: Pesanan Disiapkan"]
    K --> T(["Tujuan Tercapai: Pesanan Masuk ke Mitra"])