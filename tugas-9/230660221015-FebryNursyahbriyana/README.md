# Tugas 9: Implementasi Konsumsi REST API

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA |
| **Project** | KampusFood (Multi-Vendor Food Ordering) |

## Deskripsi Singkat

Pada Tugas 9 ini, aplikasi KampusFood beralih dari penyimpanan lokal (Tugas 7) menjadi terhubung dengan server melalui integrasi REST API. Fitur utama yang diimplementasikan adalah pengambilan daftar pesanan (GET) dan pengiriman pesanan baru (POST) menggunakan endpoint simulasi JSONPlaceholder karena backend asli belum tersedia. Untuk memberikan pengalaman pengguna yang baik, antarmuka dirancang untuk menangani tiga kondisi: menampilkan indikator loading saat memuat data, menampilkan daftar pesanan jika berhasil, dan memberikan pesan error beserta tombol "Coba Lagi" jika koneksi gagal. Selain itu, seluruh logika jaringan diisolasi dengan rapi di dalam class `KampusFoodService` agar kode UI tetap bersih, dan tombol kirim pesanan otomatis dinonaktifkan saat proses POST sedang berlangsung untuk mencegah duplikasi data.

## Isi Folder

- `service-api.dart`: berisi model `Pesanan`, `PesananBaru`, dan class `KampusFoodService` (GET, POST, timeout, error handling).
- `halaman-api.dart`: halaman daftar pesanan, form kirim via bottom sheet, dan tiga state UI.
- `catatan-integrasi-api.md`: tabel endpoint, struktur model, penanganan error.
- `screenshot-loading.png`, `screenshot-sukses.png`, `screenshot-error.png`: bukti tiga kondisi antarmuka.

## Menjalankan Aplikasi

**DartPad:** buka [DartPad](https://dartpad.dev/?template=app), tempel isi `service-api.dart` lalu isi `halaman-api.dart` pada satu editor. Hapus baris `import 'service-api.dart';` karena kedua berkas kini satu, lalu tekan Run.

**Flutter SDK:**

1. Pada project hasil `flutter create`, jalankan `flutter pub add http`.
2. Salin `service-api.dart` dan `halaman-api.dart` ke folder `lib/`.
3. Jalankan `flutter run -d chrome`.

Cara memicu tiga kondisi untuk tangkapan layar (loading, sukses, error) dijelaskan pada `catatan-integrasi-api.md`.

## Refleksi

Bagian yang paling sulit bagi saya adalah asynchronous programming karena saya harus memastikan alur `Future`, `async/await`, dan `setState` bekerja tanpa membekukan antarmuka pengguna saat data sedang dimuat dari server. Parsing JSON juga menuntut ketelitian ketika harus memetakan key dari endpoint simulasi (`title`, `body`, `userId`) ke field model KampusFood yang lebih bermakna (`namaMitra`, `itemPesanan`, `pelangganId`) dengan penanganan nilai null yang aman. Penanganan error menjadi tantangan tersendiri karena saya harus membedakan pesan untuk `TimeoutException`, kegagalan koneksi, dan status code 4xx/5xx agar pengguna mendapatkan informasi yang tepat saat pesanan gagal dikirim.

## Deklarasi Penggunaan AI

Deklarasi penggunaan AI: ChatGPT dipakai untuk menyusun kerangka `KampusFoodService`, termasuk pemasangan `.timeout()` dan `try-catch` pada setiap pemanggilan HTTP (GET dan POST), serta untuk memetakan field JSON ke model `Pesanan` lewat `fromJson` yang aman terhadap nilai null dan `toJson` untuk data pesanan baru yang dikirim. ChatGPT juga membantu menyusun pola tiga kondisi (loading, sukses, error) pada `State`, pengecekan `mounted` setelah `await`, dan penonaktifan tombol kirim selama request POST berjalan, lalu membantu menulis draf tabel endpoint, struktur model, dan penanganan error pada catatan teknis. Seluruh hasilnya dibaca ulang, dicocokkan dengan model data `Pesanan` dari Tugas 7 serta rencana endpoint pada laporan progress UTS, dan diverifikasi secara manual oleh penulis.