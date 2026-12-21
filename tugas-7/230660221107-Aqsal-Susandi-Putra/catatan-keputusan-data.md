# Catatan Keputusan Data — Absensi Pekerja DAMRI

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kode** | [`crud-lokal.dart`](crud-lokal.dart) |
| **Model** | [`model-data.md`](model-data.md) |

Keputusan di bawah merujuk kebutuhan pada [Tugas 4](../../Tugas-4/230660221107-Aqsal-Susandi-Putra/dokumen-kebutuhan.md). Pengguna utama adalah **Persona 1 (Raka, pengemudi bus)** yang memakai aplikasi dalam sesi singkat dan kadang dengan jaringan lemah.

## 1. Tabel Keputusan

| Keputusan | Pilihan Anda | Alasan (merujuk kebutuhan) |
|:----------|:-------------|:---------------------------|
| Field model | `id`, `tanggal`, `lokasi`, `masuk`, `pulang` (nullable), `status`, `sinkron`; seluruhnya `final` dengan konstruktor `required` | Setiap field berasal dari kebutuhan: `masuk` dan `tanggal` (F-02), `pulang` (F-03), `lokasi` (F-04), `status` (F-06), `sinkron` (F-05), `id` sebagai kunci. Field `final` membuat perubahan berupa objek baru (`copyWith`), sehingga tidak ada data yang berubah tanpa melalui `setState`. Tidak ada field tanpa kebutuhan |
| Kunci data (`id`) | String dari `DateTime.now().millisecondsSinceEpoch`, dibuat saat Create; data awal memakai `awal-1` dan seterusnya | Update dan Delete harus mengenai data yang tepat. Index daftar berubah ketika data dihapus atau ditambah di posisi atas, sehingga tidak aman dipakai sebagai kunci. `id` unik dan tidak berubah |
| Operasi CRUD per kebutuhan | F-02 = Create; F-06 = Read; F-03 dan F-05 = Update (`indexWhere` atau penggantian seluruh daftar lewat `map`); koreksi absen belum terkirim = Delete (`removeWhere`) dengan konfirmasi | Setiap kebutuhan Must have yang melibatkan data dipenuhi minimal satu operasi. Delete diturunkan dari F-05 dan dibatasi untuk data `Menunggu kirim` agar absen yang sudah terkirim tidak dapat dihilangkan pekerja (NF-04). Konfirmasi `AlertDialog` dipakai karena penghapusan permanen |
| Keputusan persistensi | **Ditunda.** Data disimpan di memori (`State`) dan hilang saat aplikasi ditutup. Persistensi dengan `shared_preferences` direncanakan sebagai pengembangan berikutnya | Batas cakupan tugas adalah CRUD tanpa package tambahan agar kode dapat diverifikasi di DartPad dan Flutter SDK. Dampaknya diakui: F-05 (absen tersimpan di perangkat) dan NF-03 (absen tidak hilang) baru terpenuhi pada tingkat sesi aplikasi. Rencana: simpan daftar sebagai JSON dengan `await` setelah setiap perubahan dan muat pada `initState` dengan pemeriksaan null |
| Sumber nilai field | `tanggal`, `masuk`, `pulang`, `id`, dan `sinkron` dibuat sistem; `lokasi` dari form; `status` dihitung | Pekerja tidak mengetik jam agar jam masuk dan pulang tidak dapat dimanipulasi (NF-04); form cukup satu field sehingga absen selesai dalam sesi singkat (NF-01) |
| Aturan satu absen masuk per hari | Tombol "Absen Masuk" menolak bila tanggal hari ini sudah ada pada daftar | Mengikuti user flow Tugas 4 (keputusan "absen masuk hari ini sudah tercatat?") dan mencegah catatan ganda |
| Batas status terlambat | `08:00`, disimpan sebagai konstanta `batasJamMasuk` | Asumsi prototype karena jadwal sebenarnya berbeda tiap trayek; konstanta memudahkan penggantian dengan data jadwal dari backend |
| `setState` | Dipanggil tepat setelah data berubah pada tambah, absen pulang, sinkronisasi, dan hapus; tidak dipanggil pada operasi baca | Menjaga tampilan selalu sinkron dengan data tanpa pembangunan ulang yang tidak perlu |

## 2. Keterbatasan yang Diketahui

- Data hilang saat aplikasi ditutup atau di-*hot restart* (lihat keputusan persistensi).
- Sinkronisasi ke server hanya simulasi; pengiriman nyata memerlukan backend (Pertemuan 9–10).
- Lokasi diisi manual; pengambilan lokasi otomatis menunggu fitur perangkat (Minggu 11).

---

