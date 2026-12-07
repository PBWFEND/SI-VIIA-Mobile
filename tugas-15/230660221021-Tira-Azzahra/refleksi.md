# Refleksi Pengerjaan — Tugas 15

1. Hasil pengujian yang paling penting adalah keberhasilan sinkronisasi alur tambah pengajuan, perubahan status verifikasi, dan penyaringan data (`TC-03` hingga `TC-05`) karena membuktikan bahwa penggunaan satu model data (`PengajuanBuku`) dan satu sumber data (`PerpustakaanIntegrasiService`) mampu menghilangkan ketidakkonsistenan antarhalaman.
2. Batasan utama yang masih ditemukan dari hasil pengujian adalah penyimpanan data yang masih berada di memori sementara serta belum dijalankannya pengujian build APK pada emulator Android (`TC-08`) akibat keterbatasan instalasi Android SDK pada perangkat pengembangan.
3. Tindakan utama yang akan dilakukan sebelum pengumpulan UAS pada Pertemuan 16 adalah menambahkan dialog konfirmasi penghapusan data, melengkapi persistensi penyimpanan lokal, serta melakukan finalisasi seluruh berkas dokumentasi dan kode sumber.

## Deklarasi Penggunaan AI

Deklarasi penggunaan AI: Gemini — membantu menyusun kerangka dokumentasi penggunaan, matriks pemetaan kebutuhan, dan format tabel skenario pengujian; seluruh skenario pengujian dijalankan langsung oleh penulis dan hasil aktual dicatat apa adanya sesuai kondisi aplikasi.