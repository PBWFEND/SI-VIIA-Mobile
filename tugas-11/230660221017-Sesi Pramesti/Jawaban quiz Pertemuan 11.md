# Jawaban Quiz Pertemuan 11 — Fitur Perangkat Sesuai Kebutuhan

**Mata Kuliah:** Pemrograman Aplikasi Bergerak  
**Nama:** Sesi Prasmesti  
**NIM:** 230660221017  
**CPMK:** CPMK-3

## Soal 1 — Pemilihan Fitur

Menurut saya, pemilihan fitur perangkat harus disesuaikan dengan kebutuhan pengguna dan proses bisnis aplikasi. Fitur yang dipilih sebaiknya benar-benar membantu pengguna menyelesaikan aktivitasnya, bukan hanya sekadar menambahkan teknologi ke dalam aplikasi.

Contohnya pada aplikasi SI-FASKAM, saya memilih fitur kamera dan galeri menggunakan package `image_picker`. Fitur ini digunakan oleh mahasiswa untuk melampirkan foto sebagai bukti kerusakan fasilitas kampus ketika membuat pengaduan. Dengan adanya foto, petugas dapat lebih mudah memahami kondisi fasilitas yang dilaporkan sehingga proses penanganan pengaduan dapat menjadi lebih jelas.

## Soal 2 — Permission

Permission diperlukan karena fitur perangkat seperti kamera dan galeri berkaitan dengan akses terhadap perangkat dan data milik pengguna. Aplikasi harus meminta izin agar penggunaan fitur tersebut sesuai dengan persetujuan pengguna dan aturan keamanan sistem operasi.

Ada beberapa kondisi yang harus ditangani aplikasi, yaitu:

1. **Permission diberikan:** Aplikasi dapat melanjutkan proses pengambilan atau pemilihan foto.
2. **Permission ditolak:** Aplikasi harus menampilkan informasi bahwa izin diperlukan dan memberikan alternatif, misalnya memilih foto melalui galeri apabila tersedia.
3. **Permission tidak tersedia:** Aplikasi harus menampilkan pesan kesalahan dan tidak memaksakan penggunaan fitur yang tidak didukung perangkat.

Pada SI-FASKAM, fitur kamera dan galeri digunakan melalui package `image_picker`. Permintaan izin mengikuti mekanisme platform yang digunakan, sedangkan aplikasi perlu menangani kesalahan yang terjadi agar tidak menyebabkan aplikasi berhenti secara tiba-tiba.

## Soal 3 — Pembatalan Pemilihan

Nilai `XFile?` yang bernilai `null` berarti pengguna membatalkan proses pemilihan gambar atau tidak jadi mengambil foto. Tanda tanya (`?`) menunjukkan bahwa variabel tersebut dapat berisi objek `XFile` atau nilai `null`.

Aplikasi harus membedakan kondisi pembatalan dengan kondisi kesalahan. Ketika hasilnya `null`, aplikasi tidak perlu menampilkan pesan kesalahan karena pengguna memang membatalkan proses tersebut.

Pada aplikasi SI-FASKAM, apabila mahasiswa membatalkan pemilihan foto, formulir pengaduan harus tetap terbuka dan data yang sudah diisi tidak boleh hilang. Apabila sebelumnya sudah terdapat foto, foto tersebut juga harus tetap dipertahankan.

## Soal 4 — Service Layer

Service layer bertanggung jawab untuk menangani komunikasi antara aplikasi dengan package atau fitur perangkat. Service layer menjadi tempat untuk menuliskan proses pemanggilan fitur, mengatur hasil yang dikembalikan, serta menangani kesalahan yang mungkin terjadi.

Pada aplikasi SI-FASKAM, saya membuat class `FotoService` yang memiliki dua method, yaitu `ambilFotoKamera()` untuk mengambil foto menggunakan kamera dan `pilihFotoGaleri()` untuk memilih foto dari galeri.

Keduanya menggunakan proses asynchronous dengan `async` dan `await`, kemudian mengembalikan nilai `XFile?`. Jika pengguna membatalkan pemilihan, hasilnya berupa `null`, sedangkan kesalahan akan diteruskan sebagai exception.

Pemanggilan package sebaiknya tidak ditulis langsung di widget karena dapat membuat kode tampilan bercampur dengan proses pengolahan fitur perangkat. Dengan memisahkannya ke service layer, kode menjadi lebih terstruktur, mudah diperbaiki, dan dapat digunakan kembali. Widget cukup bertugas menampilkan proses, hasil, serta pesan kepada pengguna.

## Soal 5 — State Fitur Perangkat

Menurut saya, state minimal yang perlu ditangani ketika menggunakan fitur perangkat adalah loading, berhasil, dibatalkan, dan error.

Penjelasannya sebagai berikut:

1. **Loading:** Aplikasi menampilkan indikator proses ketika sedang membuka kamera atau memilih gambar dari galeri.
2. **Berhasil:** Apabila foto berhasil dipilih, aplikasi menampilkan pratinjau foto dan menyimpan hasilnya pada data pengaduan.
3. **Dibatalkan:** Apabila pengguna membatalkan pemilihan foto, aplikasi tetap berada pada formulir dan mempertahankan data sebelumnya tanpa menampilkan pesan kesalahan.
4. **Error atau permission ditolak:** Aplikasi menampilkan informasi bahwa fitur tidak dapat digunakan dan menyediakan kesempatan untuk mencoba kembali atau menggunakan pilihan lain.

Pada aplikasi SI-FASKAM, state tersebut diperlukan agar proses melampirkan foto berjalan dengan baik. Dengan penanganan state yang tepat, pengguna dapat mengetahui proses yang sedang berlangsung dan aplikasi tetap dapat digunakan meskipun pemilihan foto dibatalkan atau mengalami kesalahan.

