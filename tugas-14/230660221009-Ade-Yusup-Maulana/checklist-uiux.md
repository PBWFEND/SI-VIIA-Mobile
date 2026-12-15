# Checklist UI/UX

**Nama:** Ade Yusup Maulana  
**NIM:** 230660221009  
**Kelas:** SI-VIIA  
**Project:** Aplikasi Flutter Penjualan Warung

## Checklist Pemeriksaan UI/UX

| No. | Pemeriksaan | Sebelum | Sesudah | Bukti |
|:---:|:--|:--|:--|:--|
| 1 | Warna dan tipografi menggunakan tema aplikasi | Tampilan belum diseragamkan dalam satu tema aplikasi | Menggunakan tema Material 3 pada aplikasi | Screenshot dashboard |
| 2 | Hierarki judul, informasi, dan aksi jelas | Informasi dan navigasi belum terintegrasi dalam satu halaman utama | Dashboard dan navigasi bawah memudahkan pengguna berpindah halaman | Screenshot dashboard |
| 3 | Tata letak pada lebar 400 piksel | Belum diuji pada ukuran viewport tersebut | Tampilan telah diuji dan terlihat rapi pada lebar 400 piksel | Screenshot 09 |
| 4 | Tata letak pada lebar 900 piksel | Belum diuji pada ukuran viewport tersebut | Tampilan telah diuji dan terlihat rapi pada lebar 900 piksel | Screenshot 10 |
| 5 | Keadaan memuat, kosong, dan gagal dibedakan | Belum tersedia dalam tampilan terintegrasi | Kode menyediakan tampilan loading, kosong, dan error. Pengujian setiap keadaan belum seluruhnya didokumentasikan | Implementasi kode dan bukti yang tersedia |
| 6 | Target sentuh minimal 48 x 48 piksel | Belum diukur | Belum diverifikasi melalui pengukuran ukuran komponen | Perlu pemeriksaan ukuran tombol dan ikon |
| 7 | Label ikon dan kontras teks diperiksa | Belum diperiksa secara khusus | Belum diverifikasi melalui pemeriksaan aksesibilitas | Perlu pemeriksaan label dan kontras |

## Catatan Perbaikan

| No. | Masalah | Perbaikan | Alasan teknis |
|:---:|:--|:--|:--|
| 1 | Navigasi antarhalaman belum terintegrasi dalam satu halaman utama | Menggunakan NavigationBar dan IndexedStack | Memudahkan perpindahan halaman tanpa harus membuka aplikasi secara terpisah |
| 2 | Informasi utama aplikasi belum tersaji dalam dashboard | Menambahkan kartu Data Pengajuan, Data Barang, dan Integrasi API | Mempermudah pengguna memahami fitur utama aplikasi |
| 3 | Pengguna membutuhkan informasi ketika proses API berlangsung atau mengalami kegagalan | Menambahkan tampilan loading, error, dan kosong serta tombol coba lagi | Memberikan umpan balik yang jelas ketika aplikasi mengambil data |
| 4 | Tampilan perlu menyesuaikan ukuran layar | Menggunakan LayoutBuilder untuk mengatur susunan kartu dashboard berdasarkan lebar layar | Membantu menjaga tata letak pada ukuran layar berbeda |

## Cara Pengujian Ukuran

- Lebar 400 piksel: menggunakan mode Responsive pada Chrome dengan lebar 400 piksel dan tinggi 800 piksel.
- Lebar 900 piksel: menggunakan mode Responsive pada Chrome dengan lebar 900 piksel dan tinggi 800 piksel.
- Memeriksa apakah terjadi overflow, teks terpotong, tombol sulit ditekan, atau susunan komponen tidak wajar.
- Hasil pengujian pada kedua ukuran layar terlihat rapi.

## Catatan

Pemeriksaan target sentuh minimal 48 x 48 piksel, label ikon, dan kontras teks belum diverifikasi secara khusus. Kondisi loading, kosong, dan error telah tersedia dalam kode, tetapi belum seluruhnya diuji secara terpisah. Status pemeriksaan tersebut tidak dinyatakan berhasil sebelum pengujian dilakukan.