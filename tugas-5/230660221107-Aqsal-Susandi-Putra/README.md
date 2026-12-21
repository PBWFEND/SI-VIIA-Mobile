# Tugas 5 — Prototype UI/UX

| | |
|:--|:--|
| **Aplikasi** | Absensi Pekerja DAMRI |
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Domain SI** | Absensi pekerja di lingkungan Perum DAMRI (sama dengan Tugas 1–4) |

## Deskripsi Singkat

Tugas ini menerjemahkan dokumen kebutuhan Tugas 4 menjadi rancangan antarmuka dan satu layar Flutter. Layar utama yang dipilih adalah **Beranda absensi**, karena memenuhi kebutuhan Must have F-02, F-03, dan F-05 dan menjadi titik masuk pengguna utama (pekerja lapangan). Rancangan dituangkan dalam peta layar, wireframe low fidelity dua layar (dengan satu tampilan keadaan kosong), implementasi Flutter dengan tema terpusat, dan catatan keputusan yang merujuk persona serta kebutuhan.

## Berkas

| Berkas | Isi |
|:-------|:----|
| [`information-architecture.md`](information-architecture.md) | Inventaris layar, diagram IA (Mermaid), dan alasan pemilihan layar utama |
| [`wireframe.png`](wireframe.png) | Wireframe low fidelity: layar utama, keadaan kosong, dan layar status pengajuan, dengan anotasi fungsi dan ID kebutuhan |
| [`halaman-utama.dart`](halaman-utama.dart) | Kode layar utama (tema terpusat, `Card` + `ListTile`, status berwarna, aksi utama, keadaan kosong) |
| [`screenshot-halaman.png`](screenshot-halaman.png) | Tangkapan layar hasil berjalan pada Chrome |
| [`catatan-keputusan-ui.md`](catatan-keputusan-ui.md) | Tabel keputusan UI/UX dan penerapan lima prinsip antarmuka mobile |

## Screenshot

![Screenshot halaman utama](screenshot-halaman.png)

## Cara Menjalankan

```bash
# salin halaman-utama.dart ke lib/main.dart pada project Flutter, lalu:
flutter run -d chrome
```

Alternatif: tempel isi `halaman-utama.dart` ke [DartPad](https://dartpad.dev/?template=app) lalu tekan **Run**.

## Refleksi

Bagian yang paling sulit dijaga konsistensinya adalah label status dan ikon kirim pada daftar riwayat, karena bentuk dan warnanya harus sama persis di wireframe, di kode `ItemKehadiran`, dan di tabel catatan keputusan. Setiap kali saya mengubah warna status pada kode, anotasi wireframe dan alasan pada catatan keputusan ikut harus diperbarui. Karena itu saya menetapkan pemetaan status ke warna tema satu kali, lalu merujuknya dari ketiga dokumen.

---

