
# Pemetaan Kebutuhan Sistem

## 1. Pendahuluan

Pemetaan kebutuhan dilakukan untuk mengetahui hubungan antara kebutuhan aplikasi dengan fitur yang telah diimplementasikan pada project Tugas 10, yaitu aplikasi integrasi data dan proses bisnis menggunakan Flutter dan REST API.

Pemetaan ini mengacu pada dokumentasi project dan pemeriksaan kode program yang telah dibuat.

## 2. Pemetaan Kebutuhan dan Implementasi

| No. | Kebutuhan | Implementasi | Status |
|---|---|---|---|
| 1 | Mengambil data pengguna dari API | Endpoint `/users` melalui IntegrasiService | Selesai |
| 2 | Mengambil data pengajuan dari API | Endpoint `/posts` melalui IntegrasiService | Selesai |
| 3 | Menggabungkan data pengguna dan pengajuan | Pencocokan berdasarkan `userId` | Selesai |
| 4 | Menampilkan data hasil integrasi | HalamanIntegrasi dalam bentuk kartu | Selesai |
| 5 | Menampilkan indikator loading | CircularProgressIndicator | Selesai |
| 6 | Menangani kesalahan pengambilan data | Tampilan pesan error dan tombol Coba Lagi | Selesai pada kode |
| 7 | Menampilkan informasi ketika data kosong | Pemeriksaan daftarData.isEmpty | Selesai pada kode |
| 8 | Memuat ulang data | Tombol refresh dan RefreshIndicator | Selesai pada kode |
| 9 | Melakukan pengujian model data | File test/model_test.dart | Selesai |

## 3. Arsitektur Aplikasi

Arsitektur aplikasi menggunakan pemisahan antara tampilan, layanan pengambilan data, dan model data.

```text
              main.dart
                  |
                  v
          HalamanIntegrasi
                  |
                  v
           IntegrasiService
             /         \
            v           v
       API Users     API Posts
            |           |
            v           v
      DataPengguna  DataPengajuan
            |           |
            +-----+-----+
                  |
                  v
       Penggabungan berdasarkan
                userId
                  |
                  v
          Data Terintegrasi
                  |
                  v
           Tampilan Aplikasi
```

## 4. Keputusan Teknis

### A. Penggunaan REST API JSONPlaceholder

**Kebutuhan:**

Aplikasi membutuhkan sumber data pengguna dan data pengajuan untuk menampilkan hasil integrasi.

**Keputusan:**

Menggunakan REST API JSONPlaceholder dengan endpoint `/users` dan `/posts`.

**Alasan:**

JSONPlaceholder menyediakan data simulasi yang dapat digunakan untuk mempelajari proses pengambilan data dari REST API.

**Konsekuensi:**

Data yang ditampilkan merupakan data simulasi dan bukan data pengajuan dari layanan sebenarnya.

### B. Penggunaan Future.wait

**Kebutuhan:**

Aplikasi membutuhkan data pengguna dan data pengajuan untuk ditampilkan secara bersamaan.

**Keputusan:**

Menggunakan `Future.wait` untuk menjalankan dua proses pengambilan data API secara bersamaan.

**Alasan:**

Kedua permintaan data dapat dijalankan tanpa harus menunggu permintaan lainnya selesai terlebih dahulu.

**Konsekuensi:**

Proses penggabungan data menunggu kedua permintaan berhasil diselesaikan. Jika salah satu permintaan gagal, proses pengambilan data akan masuk ke penanganan error.

### C. Pemisahan Model, Service, dan Tampilan

**Kebutuhan:**

Kode program perlu disusun agar pengolahan data dan tampilan aplikasi memiliki tanggung jawab masing-masing.

**Keputusan:**

Memisahkan kode ke dalam folder `models`, `services`, dan `screens`.

**Alasan:**

Pemisahan tersebut membuat struktur kode lebih terorganisasi dan memudahkan pemeliharaan.

**Konsekuensi:**

Setiap bagian aplikasi memiliki file tersendiri sehingga pengembangan dapat dilakukan dengan lebih terstruktur.

## 5. Kesimpulan

Berdasarkan hasil pemetaan, kebutuhan utama aplikasi integrasi data telah diimplementasikan. Aplikasi mampu mengambil data pengguna dan pengajuan, menggabungkan data berdasarkan userId, serta menampilkan hasilnya melalui antarmuka Flutter.

Beberapa kondisi seperti error dan data kosong telah tersedia pada kode program, tetapi masih memerlukan pengujian langsung untuk memastikan perilakunya.
