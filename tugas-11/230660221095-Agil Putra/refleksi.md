# Refleksi Tugas 11

1. **Alasan teknis:** Fitur kamera/galeri dipilih karena sangat relevan dengan aplikasi RuangKita untuk memvalidasi pesanan (misal: bukti transfer atau surat izin peminjaman).
2. **Kesulitan:** Kesulitan utama adalah saat pengujian di web (Chrome). Tipe data `XFile` tidak bisa langsung dimasukkan ke `Image.file` layaknya di Android/iOS. Solusinya, saya harus mengubah file tersebut menjadi `Uint8List` menggunakan `file.readAsBytes()` agar bisa dirender oleh `Image.memory`.
3. **Pemisahan Service:** `DeviceFeatureService` dibuat agar widget UI tidak berhubungan langsung dengan package `image_picker`. Ini memudahkan penanganan error (try-catch) dan jika suatu saat kita ingin mengganti package, kita hanya perlu mengubah file service-nya saja.

## Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka service `image_picker` yang kompatibel dengan target web (menggunakan `Uint8List`), serta membantu menyusun struktur dokumen dan skenario pengujian. Pengujian di Chrome dan penyesuaian alur UI diverifikasi secara manual oleh penulis.