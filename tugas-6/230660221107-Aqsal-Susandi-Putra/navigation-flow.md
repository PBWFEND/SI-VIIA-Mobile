# Navigation Flow — Absensi Pekerja DAMRI

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Sumber** | IA pada [Tugas 5](../../Tugas-5/230660221107-Aqsal-Susandi-Putra/information-architecture.md) dan kebutuhan pada [Tugas 4](../../Tugas-4/230660221107-Aqsal-Susandi-Putra/dokumen-kebutuhan.md) |

## 1. Daftar Route

Nama layar sama persis dengan inventaris layar pada IA Tugas 5. Setiap route berasal dari tepat satu layar IA, dan seluruh layar IA yang melayani kebutuhan **Must have** memiliki route.

| Layar (nama pada IA) | Nama route | Dibuka dari | Data yang dikirim | Kebutuhan yang dipenuhi |
|:---------------------|:-----------|:------------|:------------------|:------------------------|
| Beranda absensi (layar utama) | `/` | Awal aplikasi (`initialRoute`) | — | F-02, F-03, F-05 (Must), F-04 (Should) |
| Halaman riwayat kehadiran | `/riwayat` | Ketukan kartu riwayat atau tombol "Lihat semua" pada Beranda (`pushNamed` + arguments) | `ArgumenRiwayat`: daftar kehadiran dan tanggal kartu terpilih (read-only) | F-06 (Must) |
| Halaman login | `/login` | Ikon akun pada `AppBar` Beranda (`pushNamed`) | — (diisi pengguna pada form) | F-01 (Must) |

**`initialRoute`: `/` (Beranda absensi).**

### Layar IA yang belum memiliki route

| Layar | Kebutuhan | Prioritas | Alasan belum diberi route |
|:------|:----------|:----------|:--------------------------|
| Halaman form pengajuan izin | F-07 | Should | Bukan tugas Must have; dikerjakan setelah alur Must selesai |
| Halaman status pengajuan (pekerja) | F-09 | Should | Bergantung pada alur izin (F-07, F-08) |
| Halaman daftar pengajuan masuk (atasan) | F-08 | Should | Alur persona atasan; dikerjakan setelah alur pekerja |
| Halaman kehadiran tim (atasan) | F-10 | Could | Nilai tambah; fase penyempurnaan |
| Halaman pengaturan pengingat | F-11 | Could | Nilai tambah; bergantung pada fitur notifikasi |

## 2. Diagram Navigation Flow

Diagram mencakup maju (`pushNamed`), kembali (`pop`), dan pengiriman data (arguments) untuk tugas Must have **melihat riwayat kehadiran** (F-06), serta alur form **masuk** (F-01).

```mermaid
flowchart TD
    B["Beranda absensi<br>(/ — F-02, F-03, F-04, F-05)<br>initialRoute"] -->|"pushNamed<br>+ arguments"| R["Halaman riwayat kehadiran<br>(/riwayat — F-06)"]
    R -->|"pop<br>(Kembali)"| B
    B -->|"pushNamed<br>(ikon akun)"| L["Halaman login<br>(/login — F-01)"]
    L -->|"Tekan Masuk"| V{"Semua field valid?"}
    V -- "Tidak" --> E["Pesan validator<br>di bawah field"]
    E --> L
    V -- "Ya" --> S["SnackBar: masuk berhasil<br>(simulasi)"]
    S -->|"pop"| B
    L -->|"pop<br>(Batal)"| B
```

### Perilaku tiap perpindahan

| Perpindahan | Pemicu | Operasi | Data | Jika data tidak tersedia / tidak valid |
|:------------|:-------|:--------|:-----|:---------------------------------------|
| `/` → `/riwayat` | Ketuk kartu atau "Lihat semua" | `pushNamed` + `arguments: ArgumenRiwayat` | Daftar kehadiran + tanggal terpilih | Halaman riwayat memeriksa tipe dengan `is`; bila bukan `ArgumenRiwayat`, tampil teks "Data riwayat tidak tersedia" |
| `/riwayat` → `/` | Tombol "Kembali" atau panah `AppBar` | `pop` | — | — |
| `/` → `/login` | Ikon akun | `pushNamed` | — | — |
| `/login` → `/` (Batal) | Tombol "Batal" atau panah `AppBar` | `pop` | — | — |
| `/login` → `/` (Masuk) | Tombol "Masuk" dengan semua field valid | Validasi → `SnackBar` → `pop` | — | Bila ada field tidak valid, berhenti dan tampil pesan validator di bawah field |

## 3. Alasan `initialRoute`

`/` (Beranda absensi) dipilih sebagai `initialRoute` karena layar ini memenuhi tiga dari lima kebutuhan Must have (F-02 absen masuk, F-03 absen pulang, F-05 absen tanpa jaringan) dan melayani Persona 1 (pekerja lapangan) yang memakai aplikasi dalam sesi singkat, sehingga aksi utama harus terlihat sejak aplikasi dibuka. Pada IA Tugas 5, Halaman login digambarkan sebagai pintu masuk; karena autentikasi nyata baru dikerjakan pada Minggu 9–12, login pada prototype ini dibuka dari ikon akun sebagai simulasi dan akan dipindahkan menjadi pintu masuk setelah autentikasi tersedia.

---

