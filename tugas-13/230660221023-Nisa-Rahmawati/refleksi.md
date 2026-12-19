#### 4.4. `tugas-13/refleksi.md`
```markdown
# Refleksi Pengujian dan Perbaikan Bug — Tugas 13

- **Nama:** Nisa Rahmawati
- **NIM:** 230660221023
- **Kelas:** SI-VIIA

## 1. Pembelajaran dari Penyusunan Test Case

Penyusunan 8 test case secara terstruktur membantu saya menguji aplikasi tidak hanya pada skenario normal (*happy path*), tetapi juga pada kondisi batas (*edge cases*) seperti input kosong, format file berbahaya, pembatalan pengguna, dan kegagalan permission perangkat. Dengan memetakan *expected result* dan *actual result* secara eksplisit, perilaku setiap fungsi validasi menjadi jauh lebih terukur.

## 2. Pengalaman Reproduksi Bug dan Test Regresi

Melalui pengujian kasus batas, ditemukan bug **`BUG-01`** di mana nama file dengan ekstensi huruf kapital atau spasi di ujung (hasil ekspor *scanner*) serta NIM yang diketik dengan spasi pemisah ditolak oleh validator. Setelah memperbaiki normalisasi string pada `PerpustakaanValidator`, penambahan test regresi otomatis (`TC-08`) di `flutter test` memastikan perbaikan tersebut berjalan konsisten tanpa merusak tujuh skenario pengujian lainnya.