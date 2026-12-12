# Ringkasan Integrasi

Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA | Project: SiLapor Kampus

Sampai Tugas 13, project saya berisi potongan yang berjalan sendiri-sendiri. Daftar laporan (Tugas 9 dan 10) memakai model dari API, sedangkan form, validasi, dan foto (Tugas 11 sampai 13) memakai data lepas dan hanya berakhir di dialog ringkasan. Laporan yang diisi Dina tidak pernah muncul di daftar yang dibaca Pak Asep. Tugas 14 menutup celah itu.

| Bagian | Isi |
|:-------|:----|
| Nama alur | Dina membuat laporan, laporan muncul di daftar, Pak Asep membuka detail dan mengubah status, perubahan terlihat di daftar |
| Halaman yang terlibat | Daftar (`halaman_daftar.dart`), Detail (`halaman_detail.dart`), Form Buat Laporan (`halaman_form.dart`) |
| Model data yang dipakai | `Laporan` (tampil di daftar dan detail) dan `LaporanBaru` (isian form), keduanya di `lib/models/laporan.dart`. Semua halaman membaca dari satu `LaporanRepository` |
| Status yang dipakai | `StatusLaporan`: Menunggu, Diproses, Selesai. Laporan baru selalu Menunggu. Status dipakai sama oleh chip daftar, filter, dan pilihan ubah status di detail |
| Fitur yang terintegrasi | Daftar dari REST API (F-04), form dengan validasi (F-01, F-02), foto dari kamera atau galeri (F-03), detail dan ubah status simulasi petugas, filter status, empat kondisi halaman (memuat, data, kosong, error) |
| Batasan yang masih ada | JSONPlaceholder tidak menyimpan data, jadi laporan baru dan status yang diubah hanya hidup selama aplikasi berjalan. Belum ada login, sehingga "petugas" hanya simulasi. Foto tidak dikirim ke server. Kamera dan izin nyata hanya diuji lewat simulasi dan perangkat uji, bukan semua jenis perangkat |

## Alur data

```mermaid
flowchart LR
    Form[HalamanForm] -->|LaporanBaru| Repo[LaporanRepository]
    Repo -->|kirim| Sumber[SumberData]
    Sumber -->|GET users dan posts| API[(JSONPlaceholder)]
    Repo -->|daftar Laporan| Daftar[HalamanDaftar]
    Daftar -->|id laporan| Detail[HalamanDetail]
    Detail -->|ubahStatus| Repo
```

## Keputusan yang paling berpengaruh

**Detail dibuka lewat id, bukan lewat objek.** Kalau detail menerima objek `Laporan` lewat argumen route, status yang diubah di sana hanya berubah di salinannya. Daftar baru ikut berubah kalau saya mengirim hasil balik lewat `Navigator.pop`, dan cara itu rapuh: pengguna menekan tombol kembali sistem dan perubahan lenyap. Dengan id dan repository sebagai satu sumber, daftar mendengarkan repository yang sama dan tidak peduli bagaimana pengguna kembali.

**Data lokal digabung ulang setelah muat.** Karena server tidak menyimpan apa pun, tarik segarkan akan membuang laporan baru dan status yang sudah diubah. Repository menyimpan keduanya terpisah dan menggabungkannya lagi setiap kali daftar dimuat. Id laporan baru dibuat lokal (id terbesar ditambah satu) karena JSONPlaceholder selalu membalas id 101.

**Service terpisah dari widget.** `SumberData` adalah kontrak. Aplikasi memakai `SumberDataApi`, tes memakai pengganti palsu. Hasilnya tes alur penuh berjalan tanpa internet dan tidak gagal karena koneksi.
