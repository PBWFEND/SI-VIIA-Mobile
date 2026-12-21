# Catatan Keputusan UI/UX — Absensi Pekerja DAMRI

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Layar** | Beranda absensi (layar utama) — [`halaman-utama.dart`](halaman-utama.dart) |

Keputusan di bawah merujuk persona dan kebutuhan pada [Tugas 4](../../Tugas-4/230660221107-Aqsal-Susandi-Putra/dokumen-kebutuhan.md): **Persona 1 (Raka, pengemudi bus)** memakai aplikasi dalam sesi singkat saat tiba atau pulang, kadang dengan jaringan lemah, dan khawatir kehadirannya dianggap terlambat atau tidak tercatat.

## 1. Tabel Keputusan

| Keputusan | Pilihan Anda | Alasan (merujuk kebutuhan/persona/prinsip) |
|:----------|:-------------|:--------------------------------------------|
| Warna benih | `Colors.indigo` melalui `ColorScheme.fromSeed`, dengan `useMaterial3: true`, didefinisikan sekali pada `ThemeData` | Persona 1 memakai ponsel di luar ruangan dengan pencahayaan beragam, sehingga palet yang menghasilkan kontras teks memadai (mis. `onPrimaryContainer` di atas `primaryContainer`) lebih penting daripada warna dekoratif. Warna benih sama dengan prototype Tugas 3 agar tampilan konsisten. Karena warna berasal dari satu tema, seluruh komponen serasi dan perubahan skema hanya menyentuh satu tempat |
| Bentuk status | `Chip` berbingkai dengan teks berwarna dari tema, dipilih lewat ternary: Hadir = `primary`, Terlambat = `error`, Izin = `secondary` | Kendala Persona 1 adalah kehadiran yang dianggap terlambat, sehingga status Terlambat harus paling mudah dibedakan dari yang lain (F-06). Bentuk yang sama dipakai pada setiap item (konsistensi), dan label teks tetap ada sehingga status tidak hanya dibedakan oleh warna |
| Posisi aksi utama | `FloatingActionButton.extended` berlabel "Absen Masuk" di kanan bawah | Tugas utama Persona 1 adalah absen dalam sesi singkat (F-02, F-03, NF-01: maksimal 3 sentuhan dari halaman utama). Tombol besar di zona jangkauan ibu jari selalu terlihat tanpa menggulir dan jauh melebihi target sentuh 48×48 dp. Aksi utama berbentuk tombol, bukan tautan teks |
| Hierarki teks | Memakai `textTheme` dari tema: `titleLarge` untuk sapaan, `titleMedium` untuk tanggal item dan judul daftar, `bodySmall` berwarna `onSurfaceVariant` untuk lokasi, jam, dan status kirim | Pekerja membaca sekilas, sehingga informasi yang dicari pertama (sapaan dan tanggal) tampil paling menonjol, sedangkan keterangan lebih kecil dan redup. Ukuran teks tidak ditetapkan satu per satu agar hierarki seragam di semua layar |
| Penanda status kirim | Ikon `cloud_done` (terkirim) berwarna `primary` dan `cloud_off` (menunggu kirim) berwarna `tertiary`, ditambah teks pada keterangan | Mendukung F-05 dan NF-03: pekerja perlu tahu absennya sudah sampai di server atau masih menunggu jaringan. Ikon dan teks dipakai bersamaan agar tidak bergantung pada warna saja |
| Keadaan kosong | `Center` berisi ikon, judul "Belum ada riwayat kehadiran", dan arahan menekan "Absen Masuk" | Pengguna baru tidak boleh menemui layar putih. Arahan tindakan mengarahkan langsung ke aksi utama (F-02) |
| Respons terhadap aksi | `SnackBar` muncul setelah tombol "Absen Masuk" ditekan | Setiap aksi harus mendapat respons yang terlihat; Persona 1 perlu kepastian bahwa sentuhannya diterima (NF-02: konfirmasi kurang dari 3 detik) |

## 2. Penerapan Lima Prinsip Antarmuka Mobile

| Prinsip | Penerapan pada layar | Bukti pada kode |
|:--------|:---------------------|:----------------|
| Target sentuh memadai | Aksi utama berupa tombol besar; baris riwayat berupa `ListTile` dengan tinggi jauh di atas 48 dp; `Chip` hanya penanda dan bukan elemen yang ditekan | `FloatingActionButton.extended`, `ListTile` dengan `isThreeLine: true` |
| Hierarki visual | Sapaan dan tanggal paling menonjol; lokasi, jam, dan status kirim lebih kecil dan redup | `textTheme.titleLarge/titleMedium`, `bodySmall` dengan `onSurfaceVariant` |
| Feedback | Tombol aksi memunculkan `SnackBar`; status kehadiran dan status kirim berubah warna dan ikon | `ScaffoldMessenger.of(context).showSnackBar`, `Chip`, ikon `cloud_done`/`cloud_off` |
| Konsistensi | Semua status berbentuk `Chip` berwarna dengan pemetaan warna yang sama; aksi utama selalu berupa tombol besar di kanan bawah (juga pada layar pendukung di wireframe) | Satu widget `ItemKehadiran` untuk semua baris riwayat |
| Keterbacaan dan kontras | Teks pada kartu ringkasan memakai `onPrimaryContainer`; keterangan memakai `onSurfaceVariant`; semua warna berasal dari tema | Tidak ada warna yang ditulis langsung selain warna benih pada `ThemeData` |

## 3. Keterkaitan dengan Wireframe

Setiap blok widget pada kode ditelusuri ke area wireframe dengan nomor yang sama pada komentar kode: (1) `AppBar`, (2) `RingkasanHariIni`, (3) judul daftar, (4)–(6) isi `ItemKehadiran`, (7) tombol aksi utama. Keadaan kosong pada wireframe diimplementasikan oleh widget `KeadaanKosong`.

---

