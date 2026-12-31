# Jawaban Quiz Pertemuan 10

| | |
|:--|:--|
| **Nama** | Agil Putra Perdiana |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |

**1. Integrasi Data**
Integrasi data adalah proses menghubungkan dua atau lebih sumber data (endpoint) yang berbeda untuk membentuk satu informasi utuh. Contohnya pada RuangKita, endpoint `/posts` menyediakan data peminjaman, dan endpoint `/users` menyediakan data profil peminjam. Data ini dihubungkan menggunakan *identifier* `userId` dari peminjaman yang dicocokkan dengan `id` dari pengguna.

**2. `Future.wait`**
`Future.wait` digunakan ketika kita memiliki beberapa request API yang **tidak saling bergantung** (independent). Tujuannya agar semua request dieksekusi secara paralel/bersamaan sehingga mempersingkat waktu tunggu. Request harus dijalankan berurutan (bukan `Future.wait`) jika request kedua **membutuhkan data** (misal ID) dari hasil request pertama.

**3. Model dan `fromJson`**
Model `DataPengajuan` membutuhkan field `userId` (atau `pelangganId`) untuk menghubungkannya dengan model pengguna. Di dalam `fromJson`, penanganan field yang tidak tersedia dilakukan menggunakan operator `??` (null-aware) untuk memberikan nilai *default*, misalnya `json['status'] as String? ?? 'menunggu'`, sehingga jika key JSON tidak ada, tipe datanya tidak error.

**4. Service Layer**
Service layer bertanggung jawab atas logika komunikasi HTTP, parsing JSON, penerapan timeout, dan penggabungan data. Widget hanya bertanggung jawab atas tampilan UI (rendering) dan state (loading/sukses/error). Penggabungan data tidak boleh di dalam widget karena akan merusak prinsip *Separation of Concerns* (membuat kode UI kotor dan sulit diuji ulang).

**5. Status Halaman**
State yang perlu ditangani: Loading, Data Berhasil Dimuat, Data Kosong (Empty), dan Error. Kondisi kosong (berhasil dimuat tetapi array-nya `[]`) harus dibedakan dari Error (koneksi putus/server mati) karena tindakan yang diberikan ke pengguna berbeda. Jika kosong, tidak perlu tombol "Coba Lagi", cukup tampilkan pesan informatif. Jika error, pengguna butuh tombol "Coba Lagi" untuk memuat ulang.