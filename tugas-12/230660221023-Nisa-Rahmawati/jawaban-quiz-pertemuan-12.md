# Jawaban Quiz Pertemuan 12 — Validasi dan Keamanan Praktis

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA
- **Mata Kuliah:** Pemrograman Aplikasi Bergerak (Pertemuan 12 — CPMK-4)

---

### Soal 1 — Validasi Client dan Server

**Perbedaan Validasi Client dan Server:**
- **Validasi Client:** Pemeriksaan masukan pengguna yang dijalankan langsung pada aplikasi antarmuka (misalnya menggunakan `TextFormField.validator` dan kelas `PerpustakaanValidator` di Flutter) sebelum data dikirim ke jaringan. Tujuannya memberikan umpan balik instan kepada pengguna, mencegah salah ketik, dan menghemat lalu lintas jaringan dari permintaan yang jelas keliru.
- **Validasi Server:** Pemeriksaan ulang, sanitasi input, dan verifikasi aturan bisnis yang dilakukan oleh backend/API ketika menerima payload HTTP sebelum data diproses atau disimpan ke basis data.

**Mengapa validasi pada form Flutter tidak cukup untuk melindungi aturan bisnis?**
Karena aplikasi Flutter berjalan di sisi perangkat pengguna (*untrusted environment*). Pihak yang berniat jahat dapat melewati antarmuka aplikasi Flutter sepenuhnya dengan mengirim permintaan HTTP langsung ke endpoint API menggunakan alat seperti Postman, cURL, atau skrip otomatis—misalnya mengubah durasi peminjaman buku menjadi `999` hari, memalsukan NIM anggota lain, atau mengunggah berkas berbahaya. Oleh karena itu, server wajib tetap menegakkan aturan bisnis secara independen.

---

### Soal 2 — HTTPS dan Token

**Risiko pengiriman token melalui `http://api.example.com`:**
Protokol `http://` mengirimkan seluruh header dan isi paket data (*payload*) dalam bentuk teks biasa (*plaintext*) tanpa enkripsi. Jika mahasiswa mengakses layanan perpustakaan melalui jaringan publik (seperti Wi-Fi kampus atau kafe), penyerang pada jaringan yang sama dapat melakukan serangan *Man-in-the-Middle (MitM)* dan penyadapan paket (*packet sniffing*) untuk mencuri token sesi pengguna (*session hijacking*) maupun memodifikasi data transaksi peminjaman.

**Perbaikan yang harus dilakukan:**
1. Mengubah seluruh alamat endpoint menjadi **`https://api.example.com`** yang mengenkripsi komunikasi menggunakan protokol **TLS (Transport Layer Security)** sehingga token terlindungi dari penyadapan dan pemalsuan di tengah jalan.
2. Mengonfigurasi server agar menolak atau mengalihkan otomatis (*redirect* HTTP 301/HSTS) semua permintaan non-HTTPS, serta menonaktifkan trafik cleartext (`usesCleartextTraffic="false"`) pada konfigurasi platform aplikasi.

---

### Soal 3 — Secure Storage

**Mengapa token harus disimpan pada penyimpanan aman platform, bukan pada source code atau log?**
- **Tidak ditulis di source code:** Kode sumber aplikasi mobile maupun web dapat didekompilasi atau dibaca melalui *developer tools*. Menulis token atau API key secara *hardcoded* membuat kredensial tersebut terbuka bagi siapa saja yang membongkar berkas aplikasi atau melihat repositori Git.
- **Tidak dicetak di log:** Perintah `print()` atau `debugPrint()` dapat terekam di konsol perangkat (Logcat/Console) atau layanan pencatat *crash* pihak ketiga sehingga token berisiko bocor dan disalahgunakan untuk mengambil alih akun.
- **Penyimpanan aman platform:** Menggunakan penyimpanan terenkripsi bawaan sistem operasi (seperti Android Keystore / iOS Keychain melalui package `flutter_secure_storage`) menjaga token agar hanya dapat didekripsi oleh aplikasi yang sah.

**Tindakan saat pengguna logout:**
1. Menghapus seluruh token akses (*access token*), *refresh token*, dan data sesi sensitif dari penyimpanan aman platform (`await secureStorage.deleteAll()` atau `delete(key: 'auth_token')`).
2. Mengirim permintaan pembatalan sesi (*revoke token*) ke server jika tersedia, membersihkan *state* pengguna di memori aplikasi, dan mengarahkan navigasi kembali ke halaman login.

---

### Soal 4 — Permission

**Analisis masalah:**
Meminta izin (*permission*) kamera sejak pertama kali aplikasi dibuka—padahal kamera hanya digunakan pada formulir tertentu (misalnya pemindaian Kartu Tanda Mahasiswa atau sampul buku)—melanggar prinsip *least privilege* dan *just-in-time permission*. Secara teknis dan pengalaman pengguna, hal ini menimbulkan kecurigaan privasi sehingga pengguna cenderung langsung menekan **Tolak (*Deny*)**. Jika pengguna menolak dua kali pada Android, sistem operasi akan memblokir dialog izin secara permanen (*Don't ask again*), sehingga fitur pemindaian di formulir nanti tidak dapat berfungsi tanpa pengguna membuka pengaturan perangkat secara manual.

**Alur permission yang lebih tepat (*Just-in-Time Permission*):**
1. Biarkan pengguna membuka aplikasi dan menggunakan fitur umum (seperti melihat katalog dan status peminjaman) tanpa meminta izin kamera.
2. Minta permission kamera **hanya saat pengguna menekan tombol aksi yang membutuhkan kamera** pada formulir terkait (misalnya tombol *"Foto Scan KTM"*).
3. Sebelum atau saat meminta izin, tampilkan penjelasan singkat (*rationale*) mengapa fitur tersebut memerlukan akses kamera.
4. Tangani skenario penolakan dengan ramah: jika pengguna menolak sementara, tampilkan pesan informatif beserta tombol **Coba Lagi** atau opsi alternatif unggah berkas dari galeri/dokumen; jika ditolak permanen, arahkan pengguna ke pengaturan aplikasi (`openAppSettings()`).

---

### Soal 5 — Security Checklist

Lima pemeriksaan keamanan pada proyek **Sistem Informasi Perpustakaan Kampus** beserta buktinya:

1. **Input wajib dan format data divalidasi sebelum diproses:**
   - **Bukti:** Implementasi fungsi `validasiNamaMahasiswa()`, `validasiNim()`, `validasiEmail()`, dan `validasiLamaPinjam()` pada file `lib/validators/perpustakaan_validator.dart` yang diverifikasi melalui `test/perpustakaan_validator_test.dart`.
2. **Jenis dan ukuran berkas unggahan dibatasi:**
   - **Bukti:** Fungsi `validasiBerkasLampiran()` pada `lib/validators/perpustakaan_validator.dart` membatasi ekstensi hanya `.pdf`, `.jpg`, `.jpeg`, `.png` dengan ukuran maksimal `5 MB`, dan teruji menolak ekstensi `.exe` pada `test/perpustakaan_validator_test.dart`.
3. **Kredensial, token, dan data pribadi tidak ditulis di source code maupun dicetak pada log:**
   - **Bukti:** Pemeriksaan seluruh berkas `.dart` dan `pubspec.yaml` di dalam direktori `tugas-12/230660221023-Nisa-Rahmawati/` yang bebas dari string token/password maupun `print()` data sensitif.
4. **Penanganan error aman tanpa membocorkan informasi internal (*stack trace*):**
   - **Bukti:** Blok `try-catch` pada `lib/services/berkas_perangkat_service.dart` yang menangkap `PlatformException` dan menggantinya dengan pesan umum `PermissionBerkasException` bagi pengguna.
5. **Komunikasi jaringan untuk integrasi data menggunakan protokol terenkripsi HTTPS:**
   - **Bukti:** Penggunaan base URL `https://jsonplaceholder.typicode.com` pada layanan integrasi data perpustakaan (`PerpustakaanIntegrasiService`).