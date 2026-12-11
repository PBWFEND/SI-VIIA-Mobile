# Analisis Kebutuhan Fitur Perangkat — Sistem Informasi Perpustakaan Kampus

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA

| Komponen Analisis | Keterangan |
|:---|:---|
| **Fitur Perangkat** | File Picker (`file_picker: ^8.1.2`) — Akses Penyimpanan & Pemilihan Berkas |
| **Aktor** | Mahasiswa (Anggota Perpustakaan) dan Petugas Administrasi Perpustakaan |
| **Tujuan Proses Bisnis** | Mengunggah berkas persyaratan administrasi perpustakaan (Scan KTM, Surat Keterangan Bebas Pustaka, atau Bukti Pembayaran Denda) langsung dari perangkat ke sistem informasi perpustakaan. |
| **Data Keluaran Fitur** | Objek `BerkasPerpustakaanModel` (`namaFile`, `ekstensi`, `ukuranBytes`, `waktuDipilih`, dan `bytes` dalam bentuk `Uint8List`). |
| **Permission yang Diperlukan** | - **Web (Chrome):** Sandbox browser file dialog (`<input type="file">`) berbasis klik eksplisit pengguna.<br>- **Android:** Storage Access Framework (SAF) / `READ_MEDIA_IMAGES` & `READ_EXTERNAL_STORAGE`. |
| **Target Platform** | Flutter Web (Google Chrome) |
| **Konsekuensi Batal / Ditolak** | - **Batal:** Service mengembalikan `null`, loading berhenti, berkas lama tetap dipertahankan.<br>- **Permission Ditolak:** Service melempar `PermissionBerkasException`, UI menampilkan pesan peringatan ramah pengguna dan tombol **Coba Kembali**. |