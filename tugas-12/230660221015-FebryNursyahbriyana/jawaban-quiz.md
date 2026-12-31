# Jawaban Quiz Pertemuan 12

**1. Validasi Client dan Server**
Validasi client dilakukan di aplikasi Flutter (form) untuk memberikan *feedback* cepat kepada pengguna sebelum request dikirim. Validasi server dilakukan di backend. Validasi client tidak cukup karena kode aplikasi bisa dimodifikasi (di-*bypass*), sehingga server harus tetap memeriksa ulang data untuk melindungi aturan bisnis dan integritas database.

**2. HTTPS dan Token**
Jika token dikirim via `http://` (tanpa S), token tersebut dikirim dalam bentuk *plain text* dan bisa disadap oleh *hacker* melalui serangan *Man-in-the-Middle* (MitM). Perbaikannya adalah dengan mengubah endpoint menjadi `https://` agar komunikasi dienkripsi oleh TLS/SSL.

**3. Secure Storage**
Token tidak boleh disimpan di *source code* atau *log* karena jika aplikasi di-*reverse engineering* atau log bocor, token bisa dicuri. Token harus disimpan di `flutter_secure_storage` (Keychain/Keystore). Saat pengguna logout, token wajib dihapus dari *secure storage* (`hapus()`) agar tidak bisa digunakan lagi.

**4. Permission**
Meminta permission kamera saat aplikasi pertama dibuka adalah pelanggaran prinsip *Least Privilege* dan mengganggu privasi. Seharusnya, permission hanya diminta saat pengguna benar-benar menekan tombol "Ambil Foto" di form. Jika ditolak, tampilkan pesan alasan, jangan hentikan seluruh aplikasi.

**5. Security Checklist**
1. **Input divalidasi:** Bukti di file `halaman-validasi.dart` (validator form).
2. **HTTPS digunakan:** Bukti di URL `https://jsonplaceholder.typicode.com` pada file service.
3. **Permission sesuai fitur:** Bukti di file `halaman-fitur.dart` (hanya meminta kamera/galeri saat tombol diklik).
4. **Pesan error aman:** Bukti di *catch block* UI yang hanya menampilkan teks umum.
5. **Token tidak di log:** Bukti tidak adanya fungsi `print()` yang mencetak data sensitif di file service.