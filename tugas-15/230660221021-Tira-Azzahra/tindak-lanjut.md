# Daftar Tindak Lanjut Perbaikan — SI Perpustakaan Kampus

- **Nama:** Tira Azzahra
- **NIM:** 230660221021
- **Kelas:** SI-VIIA

## Tabel Prioritas Tindak Lanjut Sebelum UAS

| No. | Temuan dan bukti | Prioritas | Tindakan perbaikan | Status |
|:---:|:-----------------|:---------:|:-------------------|:------:|
| **1** | **Penyimpanan data masih in-memory (belum persisten saat reload):** Terlihat pada `PerpustakaanIntegrasiService` dan `catatan-pengujian.md` bagian Batasan Pengujian. | Tinggi | Menghubungkan `PerpustakaanIntegrasiService` dengan penyimpanan lokal (`shared_preferences`) atau endpoint REST API persisten agar data pengajuan tetap tersimpan setelah aplikasi dimulai ulang. | Proses |
| **2** | **Pengujian dan build APK Android (`TC-08`) belum dijalankan:** Terlihat pada `catatan-pengujian.md` (`TC-08: Belum diuji`) karena Android SDK belum terpasang di lingkungan laptop. | Sedang | Melengkapi instalasi Android SDK / emulator Android untuk menjalankan `flutter build apk --release` serta menguji pemasangan APK secara langsung sebelum pengumpulan akhir. | Belum |
| **3** | **Unggah lampiran foto masih berupa simulasi slider ukuran file:** Terlihat pada `HalamanFormPengajuan` (`lib/main.dart`) yang menggunakan komponen `Slider` untuk simulasi ukuran MB. | Sedang | Mengintegrasikan pemilih berkas/kamera (`image_picker`) agar mahasiswa dapat melampirkan foto kondisi fisik buku secara nyata dengan validasi ukuran otomatis `<= 5.0 MB`. | Proses |
| **4** | **Penambahan dialog konfirmasi sebelum menghapus pengajuan:** Terlihat pada tombol hapus (`IconButton` delete) di daftar utama yang langsung menghapus item saat ditekan. | Rendah | Menambahkan `AlertDialog` konfirmasi sebelum `hapusPengajuan(id)` dipanggil guna mencegah penghapusan data secara tidak sengaja oleh pengguna. | Belum |