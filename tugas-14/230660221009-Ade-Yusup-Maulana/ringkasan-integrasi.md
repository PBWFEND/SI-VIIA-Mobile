# Ringkasan Integrasi Project

**Nama:** Ade Yusup Maulana  
**NIM:** 230660221009  
**Kelas:** SI-VIIA  
**Project:** Aplikasi Flutter Penjualan Warung

## 1. Ringkasan Alur Utama

| Bagian | Isi |
|---|---|
| Nama alur | Integrasi halaman Dashboard, Data Pengajuan, dan Data Barang dalam satu aplikasi Flutter. |
| Halaman yang terlibat | `HalamanUtama`, `HalamanDashboard`, `HalamanIntegrasi`, dan `HalamanApi`. |
| Model data yang dipakai | `BarangApi` dengan field `id`, `userId`, `nama`, dan `deskripsi`. |
| Status yang dipakai | `halamanAktif`, `sedangMemuat`, `sedangMengirim`, dan `pesanError`. |
| Fitur yang terintegrasi | Dashboard, integrasi data pengajuan, serta pengambilan dan penambahan data barang melalui REST API. |
| Batasan yang masih ada | API JSONPlaceholder digunakan sebagai layanan simulasi sehingga data POST tidak disimpan secara permanen. |

## 2. Diagram Alur

```mermaid
flowchart TD
    A[MyApp] --> B[HalamanUtama]
    B --> C[NavigationBar]
    C --> D[Dashboard]
    C --> E[Data Pengajuan]
    C --> F[Data Barang]
    F --> G[HalamanApi]
    G --> H[ServiceApi]
    H --> I[JSONPlaceholder REST API]
    I --> J[Model BarangApi]
    J --> K[daftarBarang]
    K --> L[setState]
    L --> M[Tampilan Data Barang]
    M --> N[Form Tambah Barang]
    N --> H
```

## 3. Kontrak Data

| Komponen | Nama Aktual | Keterangan |
|---|---|---|
| Model | `BarangApi` | Menampung data barang dari REST API. |
| Identitas data | `id` | Digunakan sebagai identitas setiap data barang. |
| Field model | `userId`, `nama`, `deskripsi` | Menyimpan informasi pengguna, nama, dan deskripsi barang. |
| Service | `ServiceApi` | Mengelola komunikasi HTTP dengan REST API. |
| File service | `lib/service_api.dart` | Berisi model dan fungsi GET serta POST. |
| Penyimpanan | REST API JSONPlaceholder dan state lokal | Data GET berasal dari API, sedangkan hasil POST ditambahkan ke daftar lokal aplikasi. |
| State halaman | `daftarBarang` | Menyimpan daftar objek `BarangApi` yang ditampilkan. |
| Status halaman | `sedangMemuat`, `sedangMengirim`, `pesanError` | Mengatur kondisi loading, pengiriman, dan kesalahan. |

## 4. Hasil Pemeriksaan Integrasi

| Pemeriksaan | Hasil Aktual | Bukti |
|---|---|---|
| Alur utama berjalan dari awal sampai akhir | Berhasil | Screenshot Dashboard dan navigasi aplikasi. |
| Model data digunakan pada halaman barang | Berhasil | Implementasi `BarangApi` pada `service_api.dart` dan `halaman_api.dart`. |
| Identitas data tersedia | Berhasil | Field `id` ditampilkan pada kartu barang. |
| Perubahan data terlihat pada daftar | Berhasil | Data hasil POST muncul pada daftar dengan ID 101 selama aplikasi berjalan. |
| Keadaan memuat, kosong, dan gagal ditangani | Tersedia dalam kode | Fungsi `tampilanLoading()`, `tampilanKosong()`, dan `tampilanError()`. |
| Navigasi antarhalaman | Berhasil | Pengujian Dashboard, Pengajuan, dan Barang pada emulator. |
| Validasi form | Berhasil | Form menolak penyimpanan ketika nama dan deskripsi kosong. |
| Pengujian otomatis | Berhasil | `flutter analyze` menghasilkan No issues found dan `flutter test` berhasil menjalankan 2 pengujian. |
| Build aplikasi Android | Berhasil | APK release berhasil dibuat dan dipasang pada emulator. |
| Pengujian responsivitas | Berhasil | Pemeriksaan tampilan pada lebar 400 px dan 900 px telah dilakukan. |

## 5. Batasan

1. REST API yang digunakan adalah JSONPlaceholder sebagai layanan simulasi.
2. Penambahan data menggunakan metode POST dan menghasilkan respons simulasi, bukan penyimpanan permanen.
3. Data hasil POST dengan ID 101 hanya ditambahkan ke daftar lokal aplikasi selama aplikasi berjalan. Setelah aplikasi dibuka ulang, data tersebut tidak tersedia lagi.
4. Fitur pengelolaan data barang masih terbatas pada pengambilan dan penambahan data.
5. Pengujian dilakukan menggunakan emulator Android dan belum membuktikan kompatibilitas pada seluruh perangkat fisik.
6. Data pengajuan dan data barang menggunakan halaman serta mekanisme integrasi yang berbeda.

## 6. Kesimpulan

Integrasi project berhasil dilakukan dengan menggabungkan halaman Dashboard, Data Pengajuan, dan Data Barang dalam satu aplikasi Flutter. Navigasi antarhalaman menggunakan `NavigationBar` dan `IndexedStack`. Integrasi REST API pada halaman Data Barang menggunakan metode GET untuk mengambil data dan POST untuk mengirim data baru. Pengelolaan tampilan menggunakan state sehingga kondisi loading, error, dan data kosong dapat ditangani.

Berdasarkan pengujian yang telah dilakukan, aplikasi dapat dijalankan pada emulator Android, menampilkan data dari REST API, melakukan penambahan data simulasi, serta berhasil dibuat dalam bentuk APK release.