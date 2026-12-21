# Tugas 6 — Navigation Flow dan Interaksi

| | |
|:--|:--|
| **Aplikasi** | Absensi Pekerja DAMRI |
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Absensi pekerja di lingkungan Perum DAMRI (sama dengan Tugas 1–5) |

## Deskripsi Singkat

Tugas ini menghubungkan layar utama Tugas 5 menjadi alur bernavigasi dengan tiga route bernama: **Beranda absensi** (`/`, `initialRoute`), **Halaman riwayat kehadiran** (`/riwayat`, menerima data lewat arguments), dan **Halaman login** (`/login`, berisi form dengan validator pada setiap field). Feedback interaksi berupa pesan validator di bawah field, `SnackBar` setelah masuk berhasil, dan efek sentuhan tema pada kartu riwayat. Semua route berasal dari layar pada IA Tugas 5 dan melayani kebutuhan Must have dari Tugas 4.

## Berkas

| Berkas | Isi |
|:-------|:----|
| [`navigation-flow.md`](navigation-flow.md) | Daftar route, diagram navigation flow (Mermaid), dan alasan `initialRoute` |
| [`form-interaksi.dart`](form-interaksi.dart) | Kode: peta route, `pushNamed`/`pop`, arguments, form login, `SnackBar` |
| [`screenshot-alur.png`](screenshot-alur.png) | Halaman riwayat terbuka dari daftar (bukti arguments terkirim) |
| [`screenshot-feedback.png`](screenshot-feedback.png) | `SnackBar` tampil setelah masuk berhasil |
| [`catatan-keputusan-navigasi.md`](catatan-keputusan-navigasi.md) | Keputusan route, data, validator, dan feedback beserta alasannya |

## Screenshot

**Alur (arguments terkirim):**

![Screenshot alur](screenshot-alur.png)

**Feedback (SnackBar):**

![Screenshot feedback](screenshot-feedback.png)

## Cara Menjalankan

```bash
# salin form-interaksi.dart ke lib/main.dart pada project Flutter, lalu:
flutter run -d chrome
```

Alternatif: tempel isi `form-interaksi.dart` ke [DartPad](https://dartpad.dev/?template=app) lalu tekan **Run**.

## Refleksi

Bagian yang paling sulit dijaga konsistensinya adalah nama route, karena nama yang sama persis harus muncul di diagram navigation flow, peta `routes`, setiap pemanggilan `pushNamed`, dan catatan keputusan. Nama route bersifat case-sensitive sehingga satu salah ketik, misalnya `/Login` dan `/login`, membuat tombol gagal membuka layar. Karena itu saya menyimpan nama route sebagai konstanta `ruteBeranda`, `ruteRiwayat`, dan `ruteLogin`, lalu menyalinnya dari daftar yang sama ke diagram dan catatan keputusan.

---

