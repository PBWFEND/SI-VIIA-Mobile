# Tugas 12 — Security Checklist dan Validasi Project

**Nama:** Sesi Prasmesti  
**NIM:** 230660221017  
**Project:** SI-FASKAM (Sistem Informasi Fasilitas dan Pengaduan Kampus)  
**Mata Kuliah:** Pemrograman Aplikasi Bergerak

## 1. Deskripsi Project

SI-FASKAM merupakan aplikasi Flutter untuk membantu pengguna menyampaikan pengaduan fasilitas kampus. Aplikasi memiliki fitur pengelolaan pengaduan, perubahan status, lampiran foto, serta integrasi data melalui REST API.

Pada Tugas 12, project dikembangkan dengan menambahkan validasi input dan pemeriksaan keamanan dasar.

## 2. Struktur Berkas Tugas 12

```text
tugas-12/
├── README.md
├── security-checklist.md
├── validasi-input.md
├── refleksi.md
└── kode project yang diperbarui/
```

## 3. Teknologi dan Dependensi

- Flutter dan Dart
- HTTP (`http: ^1.6.0`) untuk komunikasi REST API.
- Image Picker (`image_picker: ^1.1.2`) untuk mengambil foto dari kamera atau galeri.
- JSONPlaceholder sebagai API simulasi.

## 4. Cara Menjalankan Aplikasi

Buka terminal pada folder `si_faskam_app`, kemudian jalankan:

```powershell
flutter pub get
flutter run -d chrome
```

Untuk menjalankan pemeriksaan kode:

```powershell
flutter analyze
```

Untuk menjalankan pengujian:

```powershell
flutter test
```

## 5. Validasi dan Keamanan yang Diterapkan

1. Validasi kategori pengaduan.
2. Validasi lokasi maksimal 100 karakter.
3. Validasi deskripsi minimal 10 dan maksimal 500 karakter.
4. Pembatasan status pengaduan menjadi Menunggu, Diproses, dan Selesai.
5. Pemeriksaan format foto JPG, JPEG, PNG, dan WEBP.
6. Pembatasan ukuran foto maksimal 5 MB.
7. Penggunaan HTTPS dan timeout pada request API.
8. Pemeriksaan format respons JSON.
9. Penanganan pesan error agar tidak menampilkan detail teknis internal.

## 6. Hasil Pengujian

| Pemeriksaan | Hasil |
|---|---|
| `flutter analyze` | 0 error, terdapat 7 info penamaan file |
| `flutter test` | All tests passed |

Catatan: hasil tersebut merupakan hasil pengujian yang telah dijalankan pada project.

## 7. Keterbatasan Keamanan

- API masih menggunakan JSONPlaceholder sebagai simulasi.
- Validasi server menggunakan backend sendiri belum tersedia.
- Autentikasi dan otorisasi pengguna belum diterapkan.
- Penyimpanan token secara aman belum diperlukan karena belum ada fitur login.
- Pengujian izin kamera dan galeri pada perangkat fisik masih perlu dilakukan.
- Data dari API simulasi tidak menjadi penyimpanan permanen aplikasi.

## 8. Deklarasi Penggunaan AI

AI digunakan sebagai alat bantu untuk memahami validasi input, pemeriksaan keamanan, perbaikan kode, dan penyusunan dokumentasi. Kode yang dihasilkan disesuaikan dengan project SI-FASKAM, kemudian diperiksa menggunakan Flutter Analyze dan Flutter Test.

## 9. Kesimpulan

Pengerjaan Tugas 12 membantu meningkatkan keamanan dasar aplikasi SI-FASKAM melalui validasi input, pembatasan file foto, penggunaan HTTPS, timeout, dan penanganan error. Meskipun demikian, aplikasi masih membutuhkan backend sendiri serta autentikasi dan otorisasi untuk pengembangan lebih lanjut.
