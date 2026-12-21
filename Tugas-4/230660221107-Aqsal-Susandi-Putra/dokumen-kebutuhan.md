# Dokumen Kebutuhan — Absensi Pekerja DAMRI

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Absensi pekerja di lingkungan Perum DAMRI (sama dengan Tugas 1–3) |

---

## 1. Deskripsi Aplikasi

Absensi Pekerja DAMRI adalah aplikasi untuk mencatat kehadiran pekerja Perum DAMRI, terutama pekerja lapangan seperti pengemudi dan kondektur yang jadwal dan titik kerjanya berbeda-beda sesuai trayek. Masalah pengguna adalah absensi yang terikat pada lokasi atau alat tertentu menyulitkan pekerja yang bertugas di luar lokasi tersebut, sehingga kehadiran rawan dicatat terlambat atau secara susulan, dan atasan serta pengelola memerlukan waktu lebih lama untuk memeriksa data. Solusi berbentuk aplikasi mobile dipilih, bukan web desktop atau cara manual, karena pekerja selalu berpindah tempat dan membawa ponsel, jaringan di lapangan tidak selalu stabil sehingga absen harus bisa tersimpan di perangkat, dan absen dilakukan dalam sesi singkat saat tiba atau pulang. Pengelolaan data pegawai, jadwal, dan rekap bulanan oleh admin SDM berada di sisi backend dan di luar lingkup aplikasi mobile ini.

## 2. User Persona

> Persona merepresentasikan **peran**, bukan individu nyata. Persona disusun dari karakteristik peran pada domain angkutan DAMRI dan rumusan masalah pada Tugas 1, serta hanya memuat aspek yang memengaruhi keputusan fitur.

### Persona 1 — Raka — Pekerja lapangan (pengemudi)

| Komponen | Isi |
|:---------|:----|
| Nama dan peran | Raka — pengemudi bus, pekerja lapangan (pengguna utama) |
| Tujuan | Mencatat absen masuk dan pulang dari titik kerja mana pun (pool atau terminal) tanpa harus mencari mesin atau lembar absen, serta memastikan kehadirannya tercatat dengan benar |
| Kendala | Jadwal dan titik kerja berubah sesuai trayek; waktu persiapan sebelum keberangkatan singkat; sinyal tidak selalu stabil; kehadiran yang tidak tercatat dapat dianggap terlambat atau tidak hadir |
| Perangkat dan konteks | Ponsel Android pribadi; dipakai di pool atau terminal saat tiba dan sebelum pulang, kadang dengan jaringan lemah |
| Frekuensi penggunaan | Setiap hari kerja, minimal 2 kali (absen masuk dan pulang); melihat riwayat atau mengajukan izin sesekali (perkiraan) |

### Persona 2 — Dewi — Atasan langsung (koordinator pool)

| Komponen | Isi |
|:---------|:----|
| Nama dan peran | Dewi — koordinator pool, atasan langsung anggota tim |
| Tujuan | Memutuskan pengajuan izin anggota tim dan mengetahui siapa yang belum absen tanpa harus kembali ke kantor |
| Kendala | Banyak waktu dihabiskan di lapangan mengatur operasional; pengajuan izin dapat menumpuk; sulit memastikan kehadiran anggota tim secara cepat |
| Perangkat dan konteks | Ponsel (layar kecil); dipakai di sela pekerjaan lapangan dan saat jeda operasional |
| Frekuensi penggunaan | Beberapa kali per hari kerja untuk memeriksa pengajuan dan kehadiran tim (perkiraan) |

## 3. Kebutuhan Fungsional

| ID | Rumusan Kebutuhan | Terkait Persona | Cara Verifikasi |
|:---|:------------------|:----------------|:----------------|
| F-01 | Pekerja dan atasan dapat masuk ke aplikasi dengan akun masing-masing sehingga seluruh data tercatat atas identitas yang benar | Persona 1, 2 | Akun valid membuka beranda; akun tidak valid menampilkan pesan kesalahan |
| F-02 | Pekerja dapat mencatat absen masuk dari halaman utama sehingga jam masuk tersimpan pada data kehadiran hari itu | Persona 1 | Setelah absen, jam masuk muncul pada data hari itu |
| F-03 | Pekerja dapat mencatat absen pulang setelah absen masuk sehingga jam pulang tersimpan pada data kehadiran hari itu | Persona 1 | Setelah absen pulang, jam pulang muncul pada data hari itu |
| F-04 | Pekerja dapat menyertakan lokasi perangkat pada absen sehingga titik kerja tersimpan bersama jam absen | Persona 1 | Data absen menampilkan titik lokasi yang sesuai posisi perangkat |
| F-05 | Pekerja dapat mencatat absen saat jaringan tidak tersedia sehingga absen tersimpan di perangkat dan terkirim otomatis ketika jaringan kembali tersedia | Persona 1 | Matikan jaringan lalu absen: status "menunggu kirim"; nyalakan jaringan: status berubah menjadi "terkirim" |
| F-06 | Pekerja dapat melihat riwayat kehadiran per bulan beserta status setiap hari (hadir, terlambat, izin) | Persona 1 | Daftar riwayat bulan terpilih tampil dengan status yang sesuai data |
| F-07 | Pekerja dapat mengajukan izin dengan memilih tanggal, jenis izin, dan alasan sehingga pengajuan tercatat berstatus "menunggu" | Persona 1 | Pengajuan baru muncul pada daftar pengajuan dengan status "menunggu" |
| F-08 | Atasan dapat menyetujui atau menolak pengajuan izin anggota tim beserta catatan sehingga status pengajuan berubah | Persona 2 | Status pengajuan berubah dan catatan tersimpan setelah keputusan |
| F-09 | Pekerja dapat melihat status pengajuan izinnya (menunggu, disetujui, ditolak) beserta catatan atasan | Persona 1 | Status dan catatan sesuai keputusan atasan |
| F-10 | Atasan dapat melihat daftar kehadiran anggota tim pada hari ini sehingga pekerja yang belum absen diketahui | Persona 2 | Daftar menampilkan setiap anggota tim beserta status absennya hari ini |
| F-11 | Pekerja dapat menerima pengingat absen pada jam kerjanya sehingga tidak lupa mencatat kehadiran | Persona 1 | Notifikasi muncul pada jam pengingat yang ditetapkan |
| F-12 | Pekerja dapat melampirkan swafoto pada absen sebagai bukti kehadiran | Persona 1 | Foto tersimpan dan tampil pada data absen |

## 4. Kebutuhan Nonfungsional

| ID | Kategori | Rumusan | Kriteria Terukur |
|:---|:---------|:--------|:-----------------|
| NF-01 | Kegunaan | Absen masuk dan pulang dapat diselesaikan dalam sesi singkat | Maksimal 3 sentuhan dari halaman utama sampai konfirmasi tampil; diuji dengan menghitung sentuhan |
| NF-02 | Kinerja | Konfirmasi absen tampil segera setelah tombol ditekan | Konfirmasi (berhasil atau tersimpan menunggu kirim) tampil kurang dari 3 detik; diukur dengan stopwatch pada 5 percobaan |
| NF-03 | Keandalan | Absen tidak hilang saat jaringan terputus | Pada 5 percobaan tanpa jaringan, seluruh absen tersimpan di perangkat dan terkirim maksimal 1 menit setelah jaringan kembali |
| NF-04 | Keamanan | Data kehadiran hanya dapat diakses pihak berwenang | Data kehadiran pekerja hanya tampil bagi pemiliknya dan atasan langsungnya; diuji dengan masuk memakai akun pekerja lain dan memastikan data tidak tampil |

## 5. Prioritas Fitur (MoSCoW)

| Prioritas | ID Kebutuhan | Alasan |
|:----------|:-------------|:-------|
| Must have | F-01, F-02, F-03, F-05, F-06 | Tujuan utama aplikasi adalah mencatat kehadiran pekerja (Persona 1, pengguna utama). Login menetapkan identitas, absen masuk dan pulang adalah inti tugas, absen tanpa jaringan menjawab kendala sinyal yang menjadi alasan solusi berbentuk mobile, dan riwayat memungkinkan pekerja memastikan kehadirannya tercatat. Kelimanya cukup untuk MVP pada Minggu 7 |
| Should have | F-04, F-07, F-08, F-09 | Penting tetapi dapat ditunda: lokasi baru dapat dikerjakan setelah materi fitur perangkat (Minggu 11), dan alur izin (diajukan pekerja, diputuskan atasan) melibatkan dua peran sehingga dikerjakan setelah alur absen berjalan; sementara itu izin dapat ditangani secara manual |
| Could have | F-10, F-11 | Menambah kemudahan bagi Persona 2 dan membantu pekerja tidak lupa absen, tetapi absen tetap dapat berjalan tanpa keduanya; dikerjakan pada fase penyempurnaan bila waktu tersisa |
| Won't have (saat ini) | F-12 | Ditunda karena memerlukan kamera, penyimpanan gambar di server, dan pertimbangan privasi pekerja yang melampaui lingkup semester ini; kehadiran sudah terwakili oleh jam dan lokasi |

## 6. Pemetaan Kebutuhan ke Antarmuka

| ID Kebutuhan | Rumusan (ringkas) | Prioritas | Halaman yang Memenuhi | Widget yang Direncanakan (P3) |
|:-------------|:------------------|:----------|:----------------------|:------------------------------|
| F-01 | Masuk dengan akun | Must | Halaman login | `Scaffold` + `Column` + `Padding` (form; detail pada Minggu 6) |
| F-02 | Absen masuk | Must | Beranda absensi | `Scaffold` + `Column` + `Stack` (kartu ringkasan) + `FloatingActionButton.extended` |
| F-03 | Absen pulang | Must | Beranda absensi | `FloatingActionButton.extended` + `Card` ringkasan |
| F-04 | Sertakan lokasi pada absen | Should | Beranda absensi dan baris riwayat | `Row` + `Icon` + `Text` (lokasi) |
| F-05 | Absen tanpa jaringan | Must | Beranda absensi | `Row` + `Icon` + `Text` status "menunggu kirim" berwarna |
| F-06 | Riwayat kehadiran | Must | Halaman riwayat kehadiran | `ListView.builder` + `Card` + `Row` |
| F-07 | Ajukan izin | Should | Halaman form pengajuan izin | `Scaffold` + `Column` + `Padding` (form; detail pada Minggu 6) |
| F-08 | Setujui atau tolak izin | Should | Halaman daftar pengajuan masuk (atasan) | `ListView.builder` + `ListTile` + `Row` (tombol) |
| F-09 | Lihat status pengajuan izin | Should | Halaman status pengajuan (pekerja) | `ListView.builder` + `ListTile` + `Text` status berwarna |
| F-10 | Kehadiran tim hari ini | Could | Halaman kehadiran tim (atasan) | `ListView.builder` + `ListTile` |
| F-11 | Pengingat absen | Could | Halaman pengaturan pengingat | `Scaffold` + `Column` + `Row` |
| F-12 | Swafoto pada absen | Won't | Tidak dipetakan pada semester ini (ditunda) | — |

## 7. User Flow

### 7.1 Identitas Alur

| Aspek | Isi |
|:------|:----|
| Nama alur | Mencatat absen masuk |
| Aktor | Persona 1 — Raka (pekerja lapangan) |
| Tujuan alur | Absen masuk tercatat, baik terkirim ke server maupun tersimpan di perangkat dengan status "menunggu kirim" |

### 7.2 Diagram User Flow

![User flow mencatat absen masuk](user-flow.png)

Kode diagram (Mermaid):

```mermaid
flowchart TD
    S(["Mulai: pekerja tiba di titik kerja<br>dan membuka aplikasi"]) --> A{"Sudah login?"}
    A -- "Tidak" --> B["Halaman login:<br>isi akun pekerja"]
    B --> C{"Akun valid?"}
    C -- "Tidak" --> D["Tampilkan pesan<br>kesalahan login"]
    D --> B
    C -- "Ya" --> E["Beranda absensi"]
    A -- "Ya" --> E
    E --> F["Tekan tombol Absen"]
    F --> G{"Absen masuk hari ini<br>sudah tercatat?"}
    G -- "Ya" --> H["Tampilkan pesan:<br>absen masuk sudah tercatat"]
    H --> E
    G -- "Tidak" --> I["Ambil lokasi perangkat"]
    I --> J{"Jaringan tersedia?"}
    J -- "Ya" --> K["Kirim absen ke server"]
    K --> L["Konfirmasi: absen masuk<br>tercatat beserta jam"]
    J -- "Tidak" --> M["Simpan absen di perangkat<br>status: menunggu kirim"]
    M --> N["Konfirmasi: absen tersimpan,<br>akan dikirim saat tersambung"]
    L --> T(["Tujuan tercapai:<br>absen masuk tercatat"])
    N --> T
```

### 7.3 Daftar Langkah

| No. | Jenis | Langkah/Halaman | Bila gagal |
|:---:|:------|:----------------|:-----------|
| 1 | Mulai | Pekerja tiba di titik kerja dan membuka aplikasi | — |
| 2 | Keputusan | Sudah login? | Tidak: menuju halaman login (langkah 3) |
| 3 | Halaman | Halaman login: isi akun pekerja | — |
| 4 | Keputusan | Akun valid? | Tidak: tampilkan pesan kesalahan (langkah 5) |
| 5 | Proses | Tampilkan pesan kesalahan login | Kembali ke halaman login (langkah 3) |
| 6 | Halaman | Beranda absensi | — |
| 7 | Proses | Tekan tombol Absen | — |
| 8 | Keputusan | Absen masuk hari ini sudah tercatat? | Ya: tampilkan pesan (langkah 9) |
| 9 | Proses | Tampilkan pesan: absen masuk sudah tercatat | Kembali ke beranda absensi (langkah 6) |
| 10 | Proses | Ambil lokasi perangkat | — |
| 11 | Keputusan | Jaringan tersedia? | Tidak: simpan di perangkat (langkah 13) |
| 12 | Proses | Kirim absen ke server | — |
| 13 | Proses | Simpan absen di perangkat, status "menunggu kirim" | — |
| 14 | Halaman | Konfirmasi: absen masuk tercatat beserta jam | — |
| 15 | Halaman | Konfirmasi: absen tersimpan, akan dikirim saat tersambung | — |
| 16 | Tujuan | Tujuan tercapai: absen masuk tercatat | — |

Jumlah langkah di luar titik mulai dan tujuan: 14 (10 halaman/proses dan 4 keputusan). Keputusan "Akun valid?", "Absen masuk hari ini sudah tercatat?", dan "Jaringan tersedia?" masing-masing memiliki cabang gagal yang ditindaklanjuti.

---
