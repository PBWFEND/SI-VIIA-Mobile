# Security Checklist — PresenGo (Pertemuan 12)

| No. | Pemeriksaan / Risiko | Status | Bukti |
| :--- | :--- | :--- | :--- |
| 1 | Input wajib divalidasi | Selesai | `lib/services/keamanan_presensi_service.dart` (`validasiNama`, `validasiEmail`, `validasiTanggalKegiatan`) dan `lib/main.dart` (`Form` + `GlobalKey<FormState>`). |
| 2 | Format input diperiksa | Selesai | Regex email, pola tanggal `YYYY-MM-DD` + kalender/rentang, dan pengecekan ekstensi/ukuran file (`<= 5 MB`) di `ValidasiPresensiHelper`. |
| 3 | HTTPS digunakan untuk data sensitif | Sebagian | Endpoint simulasi ditulis memakai `https://` pada `lib/main.dart`; integrasi backend produksi aktual perlu diverifikasi saat endpoint server terhubung. |
| 4 | Token tidak ditulis pada source code | Selesai | Tidak ada token, password, atau kredensial nyata pada source code; abstraksi `PenyimpananTokenAman` digunakan. |
| 5 | Token tidak dicetak pada log | Selesai | Tidak ada pemanggilan `print()` atau pencatatan token/header otorisasi ke log pada `lib/` dan `services/`. |
| 6 | Token dihapus saat logout | Selesai | Method `_logout()` pada `lib/main.dart` memanggil `_tokenStorage.hapusToken()` dan mengubah status sesi menjadi tidak aktif. |
| 7 | Permission sesuai fitur | Selesai | Akses kamera/galeri (`ImagePicker`) hanya dipanggil saat tombol Kamera/Galeri ditekan (`_pilihFotoSaatDibutuhkan`), bukan saat aplikasi baru dibuka. |
| 8 | Permission ditolak ditangani | Selesai | Blok `try-catch` dan penanganan hasil `null` pada `_pilihFotoSaatDibutuhkan` menampilkan pesan informatif dan mempertahankan state sebelumnya. |
| 9 | Pesan error tidak membocorkan data | Selesai | `ValidasiPresensiHelper.pesanErrorHttpAman()` mengembalikan pesan umum (membedakan 401 dan 403) tanpa stack trace, token, atau detail internal server. |
| 10 | Dependency dan batasan didokumentasikan | Selesai | Tercatat pada `README.md`, `validasi-input.md`, dan `refleksi.md` beserta batasan target pengujian Chrome. |