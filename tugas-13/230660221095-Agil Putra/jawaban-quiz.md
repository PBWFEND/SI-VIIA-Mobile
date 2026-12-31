# Jawaban Quiz Pertemuan 13

| | |
|:--|:--|
| **Nama** | Agil Putra Perdiana |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |

**1. Test Case**
Komponen utama test case: ID, Skenario, Kondisi Awal, Langkah, Expected Result, Actual Result, dan Status. 
Perbedaan: **Expected result** adalah hasil yang seharusnya didapatkan (ditulis sebelum pengujian sebagai acuan). **Actual result** adalah hasil nyata yang terjadi saat pengujian dijalankan (bisa sama atau berbeda dengan expected).

**2. Jenis Testing**
- **Static analysis:** Memeriksa kode tanpa menjalankannya (mencari *typo*, kesalahan tipe, dll via `flutter analyze`).
- **Unit test:** Menguji satu fungsi/class secara terisolasi tanpa UI.
- **Widget test:** Menguji satu komponen UI (widget) dan interaksinya (tap, input) di lingkungan simulasi.
- **Integration test:** Menguji alur aplikasi secara utuh dari awal sampai akhir (end-to-end) di perangkat/emulator.
- **Manual functional test:** Pengujian yang dilakukan langsung oleh manusia (menekan tombol secara fisik) untuk skenario yang sulit diotomatisasi.

**3. Widget Test**
- `pumpWidget`: Memasang/membangun widget ke dalam *test environment*.
- `find`: Mencari widget di layar berdasarkan teks, tipe, atau key.
- `tap`: Mensimulasikan interaksi ketukan (tap) pada widget.
- `pump`: Membangun ulang (rebuild) UI setelah interaksi terjadi.
- `expect`: Melakukan asersi (pengecekan) apakah hasil aktual sama dengan yang diharapkan.

**4. Debugging**
Langkah debugging untuk bug tombol simpan ganda:
1. **Reproduksi:** Klik tombol simpan dua kali dengan cepat dan amati datanya.
2. **Catat:** Actual result = 2 data masuk. Expected = 1 data.
3. **Baca log/analisis:** Periksa apakah ada error di console. (Tidak ada).
4. **Hipotesis:** Tombol tidak dinonaktifkan saat proses *async* berjalan, sehingga *event* klik kedua tetap tereksekusi.
5. **Perbaikan:** Tambahkan state `bool isLoading = false`. Set `isLoading = true` di awal fungsi, dan nonaktifkan tombol (`onPressed: isLoading ? null : submit`).
6. **Uji ulang (Regresi):** Klik dua kali lagi, pastikan hanya 1 data yang masuk.

**5. Regresi**
Test yang sudah lulus harus dijalankan kembali (Regresi Test) untuk memastikan bahwa kode perbaikan yang baru ditambahkan **tidak merusak** fitur lain yang sebelumnya sudah berjalan baik. Contoh: saat memperbaiki tombol form, kita harus memastikan validasi teks dan fitur *reset* form tetap berfungsi.

**6. Integritas Testing**
Menghapus *assertion* atau mengubah *expected result* agar test lulus adalah praktik curang. Ini membuat *bug* tetap ada di dalam aplikasi (hanya menipu sistem test). Tujuan testing adalah menemukan *bug*, bukan sekadar mendapatkan tulisan "All tests passed". Jika test gagal, perbaiki kodenya, bukan test-nya.