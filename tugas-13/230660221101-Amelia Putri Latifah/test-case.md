# Daftar Test Case — PresenGo (Pertemuan 13)

| ID | Skenario | Kondisi Awal | Langkah | Expected Result | Actual Result | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| TC-01 | Pengajuan valid tersimpan satu kali | Form terbuka, sesi aktif, daftar kosong | Isi nama, email valid, tanggal `2026-12-12`, lalu tekan `Simpan` | Satu item masuk ke `Daftar Pengajuan` dan status sukses tampil | Satu item masuk ke `Daftar Pengajuan` dan pesan sukses tampil | Pass |
| TC-02 | Nama kosong ditolak | Form terbuka, email terisi | Kosongkan `Nama Pengaju`, tekan `Simpan` | Pesan `Nama wajib diisi.` tampil; data tidak masuk daftar | Pesan `Nama wajib diisi.` tampil; daftar tetap kosong | Pass |
| TC-03 | Nama melebihi batas 100 karakter | Form terbuka | Masukkan 101 karakter pada `Nama Pengaju`, tekan `Simpan` | Pesan `Nama maksimal 100 karakter.` tampil | Pesan `Nama maksimal 100 karakter.` tampil | Pass |
| TC-04 | Format email tidak valid | Form terbuka, nama terisi | Isi `nama@` pada `Email Kontak`, tekan `Simpan` | Pesan `Format email tidak valid.` tampil | Pesan `Format email tidak valid.` tampil | Pass |
| TC-05 | Format tanggal salah | Form terbuka | Isi `2026/12/12` pada `Tanggal Kegiatan`, tekan `Simpan` | Pesan `Format tanggal harus YYYY-MM-DD.` tampil | Pesan `Format tanggal harus YYYY-MM-DD.` tampil | Pass |
| TC-06 | Klik `Simpan` dua kali berurutan | Form valid terisi | Tekan `Simpan` dua kali berurutan saat proses berjalan | Hanya satu item tersimpan; tidak ada duplikasi | Tombol nonaktif saat proses (`Menyimpan...`); hanya satu item masuk | Pass |
| TC-07 | Error otorisasi API (`403`) | Form valid terisi, simulasi status `403` | Tekan `Simpan` | Pesan aman `Akun tidak memiliki hak akses untuk tindakan ini.` tampil | Pesan aman tersebut tampil tanpa detail internal/token | Pass |
| TC-08 | Pembatalan/penolakan akses foto | Form terbuka dengan data terisi | Tekan `Lampiran Foto` lalu batalkan/tolak akses | Pesan aman tampil; data yang sudah diisi di form tetap bertahan | Pesan aman tampil dan isian form tidak terhapus | Pass |