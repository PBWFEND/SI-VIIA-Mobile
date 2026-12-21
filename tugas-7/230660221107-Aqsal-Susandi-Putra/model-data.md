# Model Data — Absensi Pekerja DAMRI

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Sumber** | [Dokumen kebutuhan Tugas 4](../../Tugas-4/230660221107-Aqsal-Susandi-Putra/dokumen-kebutuhan.md) |
| **Kode** | [`crud-lokal.dart`](crud-lokal.dart) |

## 1. Daftar Entitas

Entitas diturunkan dari kebutuhan fungsional Tugas 4. Hanya entitas **Kehadiran** yang diimplementasikan pada tugas ini, karena entitas inilah yang melayani seluruh kebutuhan Must have yang melibatkan data.

| Entitas | Kebutuhan terkait | Status pada Tugas 7 |
|:--------|:------------------|:--------------------|
| **Kehadiran** (satu catatan absen per hari kerja) | F-02, F-03, F-04, F-05, F-06 | **Diimplementasikan** (CRUD lokal) |
| Pengajuan izin | F-07, F-08, F-09 | Dirancang (Bagian 3), belum diimplementasikan karena berprioritas Should |
| Pegawai (akun) | F-01 | Di luar CRUD lokal: autentikasi dan data pegawai dikelola backend (Pertemuan 9–10 dan 12) |

## 2. Entitas Kehadiran

Class `Kehadiran` pada `crud-lokal.dart` memiliki seluruh field `final` dan konstruktor `required`, serta `toString`.

| Field | Tipe | Kebutuhan yang dipenuhi | Sumber nilai | Alasan diperlukan |
|:------|:-----|:------------------------|:-------------|:------------------|
| `id` | `String` | F-02, F-03, F-05 | **Sistem**: `DateTime.now().millisecondsSinceEpoch` saat data dibuat | Kunci unik untuk update dan delete; tidak berubah selama data hidup |
| `tanggal` | `String` | F-02, F-06 | **Sistem**: tanggal hari ini saat absen masuk | Menjadi acuan satu catatan per hari dan tampil pada riwayat |
| `lokasi` | `String` | F-02, F-04 | **Form**: diisi pekerja | Mencatat titik kerja; diisi manual sementara karena lokasi otomatis (GPS) baru tersedia pada Minggu 11 |
| `masuk` | `String` (`hh:mm`) | F-02 | **Sistem**: jam saat tombol Simpan ditekan | Bukti jam masuk (F-02); tidak diketik pekerja agar tidak dapat dimanipulasi |
| `pulang` | `String?` (`hh:mm`) | F-03 | **Sistem**: jam saat tombol Absen Pulang ditekan; `null` sebelum absen pulang | Bukti jam pulang (F-03); `null` menandakan belum pulang |
| `status` | `String` | F-06 | **Perhitungan**: `Terlambat` bila `masuk` melewati `08:00`, selain itu `Hadir` | Riwayat menampilkan status tiap hari (F-06); batas 08:00 adalah asumsi prototype |
| `sinkron` | `String` | F-05 | **Sistem**: awalnya `Menunggu kirim`; menjadi `Terkirim` setelah sinkronisasi (simulasi) | Pekerja perlu tahu absen sudah sampai di server atau masih tersimpan di perangkat (F-05) |

Setiap field memiliki kebutuhan dan sumber nilai. Tidak ada field tanpa kebutuhan.

## 3. Rancangan Entitas Pengajuan Izin (belum diimplementasikan)

| Field | Tipe | Kebutuhan | Sumber nilai |
|:------|:-----|:----------|:-------------|
| `id` | `String` | F-07, F-08, F-09 | Sistem |
| `tanggal` | `String` | F-07 | Form |
| `jenis` | `String` | F-07 | Form |
| `alasan` | `String` | F-07 | Form |
| `status` | `String` (menunggu, disetujui, ditolak) | F-07, F-08, F-09 | Sistem (awal `menunggu`); diubah oleh atasan (F-08) |
| `catatanAtasan` | `String` | F-08, F-09 | Form atasan |

## 4. Keterkaitan Kebutuhan dengan CRUD

| Kebutuhan | Prioritas | Operasi CRUD | Cara dipenuhi pada kode | Keterangan |
|:----------|:----------|:-------------|:------------------------|:-----------|
| F-02 Absen masuk | Must | Create | Form absen masuk membuat `Kehadiran` baru, lalu `setState` + `insert` | Terpenuhi |
| F-03 Absen pulang | Must | Update | Objek diganti `copyWith(pulang: ...)` pada posisi hasil `indexWhere` berdasarkan `id` | Terpenuhi |
| F-05 Absen tanpa jaringan | Must | Create + Update | Absen baru berstatus `Menunggu kirim`; tombol kirim mengubahnya menjadi `Terkirim` (simulasi) | **Sebagian**: penyimpanan masih di memori dan pengiriman ke server nyata memerlukan backend |
| F-06 Riwayat kehadiran | Must | Read | `ListView.builder` membaca state `_daftar` | Terpenuhi |
| F-04 Lokasi pada absen | Should | Create | Lokasi diisi manual pada form | Sebagian; lokasi otomatis menunggu fitur perangkat (Minggu 11) |
| Koreksi absen yang belum terkirim | Turunan F-05 | Delete | `removeWhere` berdasarkan `id` setelah konfirmasi `AlertDialog`; hanya untuk data `Menunggu kirim` | Lihat Bagian 5 |

## 5. Catatan: Delete dan Kebutuhan yang Memerlukan Backend

**Delete.** CRUD menuntut operasi hapus, tetapi dokumen kebutuhan Tugas 4 tidak memuat kebutuhan menghapus absen. Operasi ini diturunkan dari F-05: absen yang tersimpan di perangkat dan belum terkirim (misalnya salah mengisi lokasi) harus dapat dikoreksi. Hapus **dibatasi hanya untuk data berstatus `Menunggu kirim`** agar catatan yang sudah terkirim tidak dapat dihilangkan oleh pekerja (NF-04 keamanan). Temuan ini perlu dicatat sebagai revisi dokumen kebutuhan.

**Kebutuhan yang memerlukan backend (Pertemuan 9–10 dan 12):**

| Kebutuhan | Alasan tidak dapat dipenuhi CRUD lokal |
|:----------|:---------------------------------------|
| F-01 Masuk dengan akun | Autentikasi dan data pegawai dikelola server |
| F-05 (pengiriman nyata) | Mengirim absen ke server memerlukan REST API |
| F-08, F-10 (peran atasan) | Memerlukan data lintas pengguna yang tersimpan di server |
| NF-04 (keamanan data) | Pembatasan akses antar pengguna memerlukan server |

---

