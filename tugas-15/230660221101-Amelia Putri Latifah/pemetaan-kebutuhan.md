### 3. `pemetaan-kebutuhan.md`

```markdown
# Pemetaan Kebutuhan dan Keputusan Teknis — PresenGo

## 1. Pemetaan Kebutuhan ke Fitur / Halaman
| Kebutuhan | Fitur atau Halaman | Status | Bukti atau Catatan |
| :--- | :--- | :--- | :--- |
| Pengguna dapat melihat daftar pengajuan | `HalamanIntegrasiPresenGo` (`_bangunDaftar`, `_bangunIsiKeadaan`) | Selesai | `test/widget_test.dart` & `catatan-pengujian.md` (`TC-01`) |
| Pengguna dapat menyaring daftar berdasarkan status | `ChoiceChip` status pada `HalamanIntegrasiPresenGo` | Sebagian | Filter status bekerja pada data lokal; belum diuji penuh di semua skenario `catatan-pengujian.md` |
| Pengguna dapat melihat detail dan memantau status | `HalamanDetailPengajuan` & `_bangunRingkasanDetail` | Sebagian | Navigasi berbasis `id` tersedia; skenario detail/ubah status dicatat di `catatan-pengujian.md` |
| Pengguna dapat menyimpan pengajuan baru dengan validasi | `HalamanFormPengajuan` & `ValidasiPresensi` | Sebagian | Validator form aktif; pengujian input gagal dan lampiran foto belum seluruhnya dijalankan di `catatan-pengujian.md` |
| Tata letak menyesuaikan lebar layar dan keadaan UI | `LayoutBuilder` (`>= 720 px`), `KeadaanData` (`memuat`, `berhasil`, `kosong`, `gagal`) | Sebagian | Build web berhasil (`build\web`); uji lebar sempit/lebar dan keadaan gagal belum dijalankan penuh |

## 2. Diagram Arsitektur Sederhana
```text
[Widget: HalamanIntegrasiPresenGo / HalamanDetailPengajuan / HalamanFormPengajuan]
                                      |
                                      v  (membaca state & meneruskan aksi)
                         [PresenGoRepository & ValidasiPresensi]
                                      |
                                      v  (memakai model bersama)
                 [Model: PengajuanPresensi, StatusPengajuan, KeadaanData]