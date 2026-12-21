# Tugas 1 — Identifikasi Kebutuhan Aplikasi Bergerak

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Kelas** | SI-VIIA |
| **Mata Kuliah** | Pemrograman Aplikasi Bergerak |
| **Domain** | Absensi pekerja di lingkungan Perum DAMRI |

---

## 1. Deskripsi Sistem

Sistem ini ditujukan bagi pekerja Perum DAMRI sebagai pengguna utama yang melakukan absensi, yaitu pekerja lapangan (pengemudi, kondektur, teknisi bengkel, serta petugas pool dan terminal) dan pekerja kantor, dengan pengguna pendukung berupa atasan langsung atau koordinator unit yang menyetujui pengajuan izin, serta admin SDM yang mengelola data dan rekap kehadiran. Perum DAMRI melayani angkutan bus dan logistik melalui banyak cabang, pool, dan terminal dengan jadwal kerja yang berbeda sesuai jenis layanan dan trayek, sehingga pekerja sering berpindah lokasi dan tidak selalu berada di dekat tempat absen yang tetap. Masalahnya, absensi yang terikat pada lokasi atau alat tertentu (mis. lembar manual atau mesin absen di satu titik) menyulitkan pencatatan bagi pekerja yang bertugas di luar lokasi tersebut, sehingga kehadiran rawan dicatat terlambat atau secara susulan, dan pengelola memerlukan waktu lebih lama untuk memeriksa serta merekap data. Solusi berbentuk aplikasi mobile dipilih karena pekerja berada dalam **konteks bergerak**, sehingga absensi dapat dilakukan di titik kerja mana pun dengan bantuan lokasi perangkat; **konektivitas terbatas** di perjalanan atau area tertentu menuntut absensi tetap bisa dicatat secara lokal lalu disinkronkan saat sinyal tersedia; dan **sesi penggunaan singkat** membuat proses absen cukup selesai dalam beberapa sentuhan.

---

## 2. Diagram Arsitektur

![Diagram arsitektur aplikasi absensi pekerja Perum DAMRI](diagram.png)

Alur komunikasi: aplikasi mobile mengirim **HTTP Request** (data absen atau pengajuan izin) ke backend absensi, backend membaca atau menyimpan data ke database, lalu mengembalikan **HTTP Response** (status absen, riwayat, atau status izin) ke aplikasi. File sumber diagram: [`diagram.mmd`](diagram.mmd).

---

## 3. Tabel Kebutuhan

| No. | Permintaan | Pengguna | Karakteristik Mobile yang Terkait | Fitur Aplikasi | Materi Pemenuh |
|:---:|:-----------|:---------|:----------------------------------|:---------------|:----------------|
| 1 | Melakukan absen masuk dan absen pulang dengan cepat | Pekerja | **Sesi penggunaan singkat** dan **interaksi sentuh**: pekerja hanya punya waktu singkat saat tiba atau pulang, sehingga alur harus selesai dalam beberapa sentuhan | Halaman beranda dengan tombol besar "Absen Masuk" dan "Absen Pulang" beserta konfirmasi | Minggu 3, 5 |
| 2 | Memastikan absen tercatat di lokasi kerja yang benar (pool, terminal, atau titik penugasan) | Pekerja | **Konteks bergerak**: pekerja berpindah tempat, sehingga lokasi perangkat relevan sebagai bukti kehadiran | Pengambilan lokasi (GPS) saat absen dan pemeriksaan jarak ke titik kerja | Minggu 11 |
| 3 | Tetap bisa absen saat sinyal lemah atau tidak ada | Pekerja | **Konektivitas terbatas**: jaringan dapat hilang atau lambat di perjalanan dan area tertentu | Penyimpanan lokal antrean absen, status "menunggu kirim", dan sinkronisasi otomatis ke server saat tersambung | Minggu 7, 9–10 |
| 4 | Melihat riwayat kehadiran sendiri | Pekerja | **Layar kecil dan variatif** dan **sesi penggunaan singkat**: daftar harus ringkas dan mudah dibaca dalam sekali lihat | Halaman riwayat kehadiran berbentuk daftar dengan pemilih bulan | Minggu 5–6, 7 |
| 5 | Mengajukan izin, sakit, atau dinas luar beserta bukti | Pekerja | **Konteks bergerak**: bukti (mis. surat atau dokumen) dapat difoto langsung dari ponsel, dan **interaksi sentuh** menuntut isian yang singkat | Form pengajuan dengan validasi isian dan lampiran foto dari kamera | Minggu 6, 11 |
| 6 | Mendapat pengingat absen dan kabar status pengajuan | Pekerja | **Daya dan data terbatas**: pengingat lokal tidak memerlukan pengecekan jaringan terus-menerus sehingga hemat daya dan kuota | Notifikasi lokal (pengingat jam absen dan perubahan status pengajuan) | Minggu 11 |
| 7 | Menyetujui atau menolak pengajuan izin anggota tim | Atasan langsung / koordinator | **Konteks bergerak** dan **interaksi sentuh**: atasan sering berada di lapangan sehingga keputusan harus bisa diambil dari ponsel dengan sedikit sentuhan | Halaman daftar pengajuan masuk dengan tombol "Setujui" dan "Tolak" | Minggu 5–6, 9–10 |
| 8 | Masuk dengan akun pekerja agar absen terkait identitas yang benar | Semua pengguna | **Sesi penggunaan singkat**: login cukup sekali dan sesi tersimpan agar pekerja tidak mengulang saat membuka aplikasi | Halaman login dan penyimpanan sesi yang aman | Minggu 6, 9–10, 12 |
| 9 | Mengelola data master pegawai, jadwal kerja atau shift, dan titik lokasi kerja | Admin SDM | — | **Di luar lingkup (backend SI)**: dikelola pada sistem backend, bukan aplikasi mobile | — |
| 10 | Membuat rekap kehadiran bulanan dan laporan, termasuk pemanfaatannya untuk keperluan SDM lain | Admin SDM | — | **Di luar lingkup (backend SI)**: pengolahan dan pelaporan data dilakukan di sisi server | — |

---

## 4. Bukti Environment Siap

**`flutter doctor -v` sebelum perbaikan** (terdapat tanda ✗):

![flutter doctor sebelum](flutter-doctor/sebelum.png)

**`flutter doctor -v` sesudah perbaikan:**

![flutter doctor sesudah](flutter-doctor/sesudah.png)

**Aplikasi counter berjalan (target web, Chrome):**

![Aplikasi counter berjalan](aplikasi.png)

---

## 5. Refleksi

Fitur perangkat yang paling relevan untuk absensi pekerja Perum DAMRI adalah lokasi (GPS). Pekerja lapangan seperti pengemudi, kondektur, dan teknisi berpindah antara pool, terminal, dan titik penugasan, sehingga lokasi saat absen dapat memastikan kehadiran tercatat di tempat kerja yang benar tanpa bergantung pada satu mesin absen. Selain itu, data lokasi memberi dasar yang lebih objektif bagi pengelola saat memeriksa rekap kehadiran, dengan tetap memperhatikan izin akses lokasi dan privasi pekerja.

---

