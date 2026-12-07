# Aplikasi Pengelolaan Surat Masuk UKM

## Deskripsi
Aplikasi ini dibuat menggunakan Flutter dan Dart untuk membantu pengelolaan surat masuk UKM. Aplikasi menyediakan fitur pencatatan surat, perubahan status, integrasi API demonstrasi, dan pengambilan foto sebagai lampiran.

## Fitur
- Menampilkan daftar surat masuk.
- Menambahkan, mengubah, dan menghapus data surat.
- Memvalidasi judul, pengirim, dan status surat.
- Mengambil foto menggunakan kamera sebagai lampiran.
- Mengakses data dari API demonstrasi.

## Teknologi dan Dependensi
- Flutter dan Dart.
- `http` untuk komunikasi API.
- `image_picker` untuk pengambilan foto.

## Cara Menjalankan

Jalankan perintah berikut dari folder proyek:

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```
## Keamanan dan Validasi
- Judul dan pengirim wajib diisi serta dibatasi maksimal 100 karakter.
- Status surat harus sesuai pilihan yang tersedia.
- Komunikasi API demonstrasi menggunakan HTTPS.
- Permintaan API memiliki batas waktu.
- Aplikasi belum menggunakan autentikasi dan token.
- Validasi server belum diterapkan karena API yang digunakan merupakan API demonstrasi.

## Keterbatasan
Aplikasi belum menggunakan backend produksi, autentikasi pengguna, maupun penyimpanan token. Pengujian izin kamera bergantung pada perangkat dan browser yang digunakan.

## Deklarasi Penggunaan AI
ChatGPT digunakan sebagai alat bantu untuk memahami konsep validasi input, memeriksa kode, dan menyusun dokumentasi. Kode dan hasil pengerjaan diperiksa serta disesuaikan kembali dengan kebutuhan tugas.
