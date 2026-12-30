# Ringkasan Integrasi — PresenGo (`1.0.0-rc.1`)

- **Nama alur:** Alur Daftar, Detail, Ubah Status, dan Form Pengajuan PresenGo
- **Halaman yang terlibat:** `HalamanIntegrasiPresenGo` (daftar + ringkasan detail pada layar lebar), `HalamanDetailPengajuan`, `HalamanFormPengajuan`
- **Model data yang dipakai:** `PengajuanPresensi` (dengan `id`, `judul`, `pemohon`, `email`, `ruang`, `tanggal`, `status` bertipe `StatusPengajuan`, dan `namaLampiran`) serta `KeadaanData`
- **Status yang dipakai:** Enum `StatusPengajuan` (`menunggu`, `disetujui`, `ditolak`) dan `KeadaanData` (`memuat`, `berhasil`, `kosong`, `gagal`)
- **Fitur yang terintegrasi:** Daftar pengajuan, filter status tanpa mengubah data sumber, pembukaan detail berdasarkan `id` unik, pembaruan status yang langsung menyegarkan daftar, form validasi input + lampiran foto opsional, dan kontrol sesi/logout
- **Batasan yang masih ada:** Penyimpanan data masih menggunakan repository dalam memori lokal dan belum terhubung ke backend produksi atau diuji penuh pada emulator Android terpasang

## Diagram Alur Integrasi
[Daftar (HalamanIntegrasiPresenGo)] --(bawa id unik)--> [Detail (HalamanDetailPengajuan)] --(ubah status via repository)--> [Sinkronisasi Daftar]
              |
              +--(buka form)--> [Form (HalamanFormPengajuan)] --(validasi + simpan via repository, bawa PengajuanPresensi)--> [Daftar diperbarui]