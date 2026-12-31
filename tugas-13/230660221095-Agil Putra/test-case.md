# Test Case — RuangKita

| ID | Skenario | Kondisi awal | Langkah | Expected result | Actual result | Status |
|:---|:---------|:-------------|:--------|:----------------|:--------------|:------:|
| TC-01 | Form valid | Form kosong | Isi semua field dengan benar, tekan Kirim | Data tersimpan satu kali, muncul Snackbar sukses | Sesuai harapan | Lulus |
| TC-02 | Field wajib kosong | Form kosong | Kosongkan nama, tekan Kirim | Pesan "Nama wajib diisi" tampil | Sesuai harapan | Lulus |
| TC-03 | Format HP salah | Form terbuka | Isi HP dengan '1234', tekan Kirim | Pesan "Nomor HP harus diawali 08" tampil | Sesuai harapan | Lulus |
| TC-04 | Durasi bukan angka | Form terbuka | Isi Durasi dengan 'abc', tekan Kirim | Pesan "Harus berupa angka" tampil | Sesuai harapan | Lulus |
| TC-05 | Durasi minus | Form terbuka | Isi Durasi dengan '-1', tekan Kirim | Pesan "Durasi harus lebih dari 0 jam" tampil | Sesuai harapan | Lulus |
| TC-06 | Tombol ditekan dua kali | Form valid | Tekan Kirim dua kali cepat | Hanya satu data dibuat, tombol nonaktif saat loading | Sesuai harapan | Lulus |
| TC-07 | Data kosong | Belum ada data | Buka halaman daftar | Menampilkan teks "Belum ada peminjaman" | Sesuai harapan | Lulus |
| TC-08 | Gagal koneksi | Form valid | Matikan internet, tekan Kirim | Muncul pesan error (Timeout) | Sesuai harapan | Lulus |