# Pemetaan Kebutuhan

## 1. Pemetaan Kebutuhan ke Fitur

| Kebutuhan | Fitur atau halaman | Status | Alasan atau catatan |
|:----------|:------------------|:-------|:-------------------|
| F-02: Pelanggan dapat melihat status pesanan terkini | `HalamanDaftarPesanan` (`lib/main.dart`) — daftar kartu + ringkasan status + filter | Selesai (prototype) | Data diambil dari 3 endpoint API simulasi lalu digabung; status ditampilkan sebagai Menunggu/Dijadwalkan/Selesai. Bukti: test `halaman_integrasi_test.dart`. |
| Integrasi: data pesanan menampilkan informasi pelanggan, layanan, dan progres | `IntegrasiService` (`lib/services/integrasi_service.dart`) + model `PesananRingkas` | Selesai | `Future.wait` mengambil users/posts/todos, digabungkan berdasarkan `userId` dan `id`. Bukti: `integrasi_service_test.dart`. |
| F-01: Pelanggan dapat mengajukan pemesanan/pengajuan layanan | `HalamanValidasiPesanan` (`lib/halaman-validasi-pesanan.dart`) dibuka dari FAB/ikon pada daftar | Sebagian | Form tervalidasi dan terintegrasi ke daftar (item baru masuk state). Belum tersimpan ke backend produksi. Bukti: `tugas13_validasi_dan_form_test.dart` + alur code. |
| Validasi input & keamanan praktis | `ValidasiInput` (`lib/services/validasi_input.dart`), form, sanitasi, HTTPS konstanta, pesan error aman | Selesai (sesuai cakupan tugas 12) | Validasi client + sanitasi `trim`; endpoint contoh HTTPS; token tidak disimpan hardcode; permission ditangani di fitur foto. Bukti: `tugas13_validasi_dan_form_test.dart`. |
| F-05: Teknisi mengunggah foto kondisi kaca sebelum dan sesudah pengerjaan | `HalamanBuktiPekerjaan` + `FotoService`/`ValidasiFoto` | Selesai (prototype) | Foto dipilih dari kamera/galeri, divalidasi, disimpan di state memori. Belum diunggah ke server. Bukti: `halaman_bukti_pekerjaan_test.dart`, `foto_service_test.dart`. |
| F-06: Teknisi menandai pekerjaan selesai setelah bukti foto lengkap | `HalamanBuktiPekerjaan` tombol "Tandai Selesai" + callback `onSelesai` | Selesai | Tombol aktif hanya jika foto sebelum dan sesudah ada; status daftar diperbarui via callback berdasarkan `id`. Bukti: `halaman_bukti_pekerjaan_test.dart`, `halaman_integrasi_test.dart`. |
| Penanganan kondisi UI (loading/kosong/error) | `TampilanLoading`, `TampilanKosong`, `TampilanError`, filter kosong | Selesai | State loading/sukses/kosong/error dipisah; ada aksi "Coba Lagi"/"Muat Ulang". Bukti: `halaman_integrasi_test.dart`. |

## 2. Diagram Arsitektur Sederhana

```mermaid
flowchart TB
    UI[Halaman Flutter\nDaftar / Form / Bukti Pekerjaan] --> STATE[State widget\nsetState + Future]
    STATE --> SVC1[IntegrasiService\nambil & gabung data]
    STATE --> SVC2[ValidasiInput / FotoService]
    SVC1 --> API[REST API simulasi\njsonplaceholder.typicode.com]
    SVC2 --> DEVICE[Fitur perangkat\nkamera/galeri via image_picker]
    SVC2 --> FORM[Validasi & sanitasi form]
```

Catatan: project ini tidak memakai database lokal permanen dan tidak memakai backend produksi. Data pengajuan/status perubahan baru disimpan di state memori sesi.

## 3. Keputusan Teknis

### Keputusan 1 — Integrasi data via service terpisah
- **Kebutuhan:** daftar pesanan harus menampilkan gabungan data pelanggan, pesanan, dan progres.
- **Keputusan:** membuat `IntegrasiService` yang mengambil 3 endpoint secara paralel (`Future.wait`) lalu menggabungkan ke model `PesananRingkas`.
- **Alasan:** UI tidak perlu tahu detail HTTP/JSON; aturan status (`tentukanStatus`) terpusat; mudah diuji dengan klien tiruan.
- **Konsekuensi:** bergantung pada ketersediaan jaringan/API simulasi; jika salah satu endpoint gagal, pemuatan daftar gagal (ditangani dengan pesan error dan tombol coba lagi).

### Keputusan 2 — Model/status tunggal (`PesananRingkas` + `StatusPesanan`)
- **Kebutuhan:** daftar, filter, dan halaman bukti pekerjaan harus menampilkan/mengubah status yang konsisten.
- **Keputusan:** memakai satu enum `StatusPesanan` dan satu model `PesananRingkas` untuk seluruh alur.
- **Alasan:** menghindari perbedaan label/tipe status antarhalaman; filter dan pembaruan status cukup membandingkan enum.
- **Konsekuensi:** perubahan struktur model harus dilakukan hati-hati karena dipakai banyak bagian; saat ini mitigasinya adalah test yang sudah ada tetap dipertahankan.

### Keputusan 3 — Validasi client + sanitasi sebelum aksi kirim
- **Kebutuhan:** pengajuan tidak boleh memproses input kosong/tidak valid, dan data sensitif tidak boleh bocor.
- **Keputusan:** `ValidasiInput` berisi fungsi murni (`namaPemohon`, `email`, `tanggalLayanan`, `catatan`, `sanitasi`), dipakai di `TextFormField.validator`; submit dicegah saat form invalid.
- **Alasan:** umpan balik cepat ke pengguna, logika mudah diuji unit, dan sanitasi (`trim`) mengurangi input kotor.
- **Konsekuensi:** validasi client bukan pengganti validasi server; karena backend produksi belum ada, pengiriman nyata masih simulasi HTTPS.

## 4. Batasan yang Belum Dipenuhi

- Belum ada backend produksi/auth nyata.
- Pengajuan baru belum disimpan permanen.
- Upload foto ke server belum ada.
- Pengujian perangkat Android fisik/emulator belum dilakukan pada sesi verifikasi ini.
