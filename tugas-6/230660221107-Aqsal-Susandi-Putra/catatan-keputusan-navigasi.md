# Catatan Keputusan Navigasi — Absensi Pekerja DAMRI

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kode** | [`form-interaksi.dart`](form-interaksi.dart) |
| **Alur** | [`navigation-flow.md`](navigation-flow.md) |

Keputusan di bawah merujuk IA (Tugas 5) dan kebutuhan (Tugas 4). Pengguna utama adalah **Persona 1 (Raka, pengemudi bus)** yang memakai aplikasi dalam sesi singkat dan kadang dengan jaringan lemah.

## 1. Tabel Keputusan

| Keputusan | Pilihan Anda | Alasan (merujuk IA/kebutuhan) |
|:----------|:-------------|:------------------------------|
| Nama route | `/` (Beranda absensi), `/riwayat` (Halaman riwayat kehadiran), `/login` (Halaman login), disimpan sebagai konstanta `ruteBeranda`, `ruteRiwayat`, `ruteLogin` | Setiap route berasal dari satu layar pada IA Tugas 5, dan ketiga layar melayani kebutuhan Must have (F-02/F-03/F-05, F-06, F-01). Nama route bersifat case-sensitive, jadi satu daftar konstanta dipakai pada peta `routes`, setiap `pushNamed`, dan diagram agar tidak ada selisih penulisan. Layar Should dan Could (izin, atasan, pengingat) sengaja belum diberi route |
| `initialRoute` | `/` (Beranda absensi) | Beranda memenuhi F-02, F-03, dan F-05, dan Persona 1 memakai aplikasi dalam sesi singkat sehingga aksi absen harus terlihat sejak dibuka (NF-01: maksimal 3 sentuhan dari halaman utama). Login dibuka dari ikon akun sebagai simulasi karena autentikasi nyata dikerjakan pada Minggu 9–12 |
| Data antarlayar | Objek `ArgumenRiwayat` (daftar kehadiran + tanggal terpilih) dikirim lewat `arguments`, satu arah dan read-only; dibaca dengan pemeriksaan `is` dan cabang null yang menampilkan teks pengganti | F-06 hanya menampilkan riwayat, sehingga pola satu arah cukup; pengubahan data menjadi materi Pertemuan 7. Pemeriksaan tipe mencegah layar berhenti dengan error bila route dibuka tanpa data |
| Validator tiap field | **Nomor pegawai:** wajib (spasi ditolak), hanya angka, 6 sampai 12 digit. **Kata sandi:** wajib (spasi ditolak), minimal 8 karakter | F-01 memastikan absen tercatat atas identitas yang benar, dan NF-04 (keamanan) menuntut akses hanya oleh pihak berwenang. Aturan panjang adalah asumsi prototype karena belum ada aturan resmi. Pesan menjelaskan apa yang salah dan di mana, misalnya "Nomor pegawai hanya boleh berisi angka." |
| Feedback tiap aksi | Pesan validator di bawah field saat "Masuk" ditekan dengan input tidak valid; `SnackBar` "Masuk sebagai pegawai … (simulasi)" setelah masuk berhasil; efek sentuhan tema pada kartu riwayat yang diketuk | Pekerja perlu kepastian bahwa sentuhannya diterima (NF-02: konfirmasi kurang dari 3 detik). Kata "(simulasi)" jujur karena belum ada autentikasi nyata, dan menegaskan aksi agar pekerja tidak menekan tombol berulang |
| Jalan kembali | Tombol "Kembali" (Halaman riwayat) dan "Batal" (Halaman login), selain panah `AppBar` otomatis; tidak ada tombol kembali pada Beranda | Layar dalam harus selalu menyediakan jalan keluar bagi sesi singkat. `pop` pada layar utama (stack berisi satu route) menutup aplikasi, sehingga tombol kembali hanya dipasang pada layar hasil push |
| Urutan aksi "Masuk" | Validasi → `SnackBar` → `pop` | Form tidak pernah meneruskan data kosong: `validate()` dipanggil lebih dahulu dan aksi berhenti bila ada field tidak valid |
| Jenis widget layar | `HalamanLogin` berupa `StatefulWidget`; layar lain `StatelessWidget` | Hanya layar yang memuat form membutuhkan `dispose` untuk membersihkan `TextEditingController` |
| Teknologi | Hanya API bawaan Flutter (`Navigator`, `Form`, `TextFormField`, `SnackBar`) | Sesuai batas cakupan pertemuan; tanpa package tambahan |

## 2. Catatan Keamanan Prototype

Kata sandi hanya dibaca untuk divalidasi dan **tidak disimpan atau dikirim ke mana pun**. Pengelolaan sandi dan sesi yang aman menjadi bagian kebutuhan keamanan (NF-04) pada Minggu 12.

---

