# Indeks Bukti Build dan Pengujian SI RAKUS

Folder ini berisi dokumentasi tampilan HP, screenshot fitur, dan ringkasan hasil pemeriksaan/build.

## A. Screenshot HP

| File | Isi bukti |
|---|---|
| `01-pemindai-barcode-preview.jpg` | Halaman Pindai Barcode Buku dan pratinjau kamera |
| `02-integrasi-jsonplaceholder.jpg` | Halaman integrasi pengguna dan post; layar menyatakan 100 aktivitas simulasi berhasil digabungkan |
| `03-katalog-rest-api.jpg` | Halaman katalog REST API dan data buku simulasi |
| `04-form-post-buku.jpg` | Formulir Simulasi Kirim Data Buku (POST) |
| `05-empty-state-katalog.jpg` | Tampilan katalog ketika belum ada data buku simulasi |
| `06-beranda-modul.jpg` | Beranda yang berisi akses katalog, integrasi data, dan pemindai |
| `07-beranda-sistem-rak-kampus.jpg` | Beranda SI RAKUS dengan keterangan tiga modul |
| `08-installer-keamanan-ponsel.jpg` | Tampilan installer/keamanan HP yang menampilkan aplikasi versi 1.0.0; bukan sertifikasi keamanan aplikasi |
| `09-barcode-berhasil-dipindai.jpg` | Hasil pemindaian berhasil: `DEMO-RAKUS-BOOK-001` |

## B. Dokumen pendukung

- `dokumentasi-tampilan-hp-asli.docx`: dokumen gambar/tampilan HP yang dikirim selama pengerjaan.
- `ringkasan-hasil-build.md`: ringkasan hasil `flutter analyze`, `flutter test`, build Debug, dan build Release.

## C. Bukti tambahan yang dapat dilampirkan

Jika dosen meminta bukti terminal secara visual, tambahkan screenshot CMD yang menampilkan:

1. `flutter analyze` selesai tanpa error (dua info lint masih tercatat).
2. `flutter test` dengan 19 tes lulus.
3. `flutter build apk --debug` menghasilkan `app-debug.apk`.
4. `flutter build apk --release` menghasilkan `app-release.apk (64.3MB)`.
5. Instalasi APK Release berhasil pada HP atau screenshot aplikasi Release yang berjalan.

Screenshot tambahan tersebut tidak dibuat-buat di paket ini; ambil langsung dari terminal atau HP jika tersedia.
