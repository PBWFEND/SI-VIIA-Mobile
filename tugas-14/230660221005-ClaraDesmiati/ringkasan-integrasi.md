# Ringkasan Integrasi Project SIAngkut

## 1. Deskripsi Integrasi

SIAngkut merupakan aplikasi informasi layanan pengangkutan sampah di wilayah Tanggulun, Cimalaka. Pada tahap integrasi, aplikasi menggabungkan fitur halaman utama, jadwal pengangkutan, detail jadwal, dan form laporan pengangkutan dalam satu alur penggunaan.

Integrasi dilakukan agar pengguna dapat melihat informasi layanan, membuka detail jadwal, kemudian membuat laporan apabila terdapat kendala dalam pengangkutan sampah.

## 2. Ringkasan Alur Integrasi

| Nama Alur | Halaman Terlibat | Model Data | Status | Fitur Terintegrasi | Batasan |
|---|---|---|---|---|---|
| Melihat informasi layanan | Halaman Utama | Data jadwal | Sudah tersedia | Ringkasan layanan dan informasi iuran | Data masih statis |
| Melihat jadwal pengangkutan | Halaman Utama | Data jadwal | Sudah tersedia | Daftar jadwal dan status pengangkutan | Belum menggunakan database |
| Melihat detail jadwal | Halaman Utama dan Detail Jadwal | Map jadwal | Sudah tersedia | Navigasi dari daftar jadwal ke halaman detail | Belum menggunakan ID unik |
| Membuat laporan | Halaman Detail dan Form Laporan | Data input laporan | Sudah tersedia | Form nama, alamat, keterangan, dan foto | Laporan belum tersimpan secara permanen |
| Validasi laporan | Form Laporan dan ValidasiInput | Data input laporan | Sudah tersedia | Pemeriksaan input kosong dan batas karakter | Validasi masih dilakukan secara lokal |
| Memilih foto bukti | Form Laporan dan FotoService | XFile dan Uint8List | Sudah tersedia | Memilih foto dari galeri dan menampilkan pratinjau | Bergantung pada izin dan dukungan perangkat |

## 3. Diagram Alur Integrasi

```text
        HALAMAN UTAMA
              |
       Melihat Informasi
              |
      Jadwal Pengangkutan
              |
        Pilih Jadwal
              |
       DETAIL JADWAL
              |
      Laporkan Pengangkutan
              |
        FORM LAPORAN
              |
     Isi Data dan Pilih Foto
              |
       Validasi Input
              |
       Kirim Laporan
```

## 4. Data yang Diteruskan Antarhalaman

Data jadwal diteruskan dari halaman utama menuju halaman detail menggunakan parameter `data` bertipe `Map<String, String>`.

Pada implementasi saat ini, data yang diteruskan meliputi hari, wilayah, keterangan jadwal, dan status pengangkutan. Navigasi detail belum menggunakan `id` unik karena data jadwal masih disimpan dalam bentuk daftar statis.

Form laporan menggunakan data nama pelapor, alamat, keterangan, dan foto bukti. Data tersebut masih dikelola di dalam halaman form dan belum disimpan ke penyimpanan permanen.

## 5. Kesimpulan

Fitur utama SIAngkut telah terhubung melalui navigasi dari halaman utama menuju detail jadwal dan form laporan. Validasi input serta pemilihan foto telah menggunakan service terpisah agar pengelolaan kode lebih terstruktur. Pengembangan berikutnya adalah menggunakan model data bersama dengan ID unik serta penyimpanan laporan agar integrasi aplikasi menjadi lebih lengkap.