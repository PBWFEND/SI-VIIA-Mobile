# Jawaban Quiz Pertemuan 14
## Integrasi Project dan Penyempurnaan UI/UX

### 1. Mengapa beberapa halaman sebaiknya menggunakan model data yang sama? Apa risiko jika setiap halaman membuat model sendiri?

Beberapa halaman sebaiknya menggunakan model data yang sama agar informasi yang ditampilkan tetap konsisten. Dengan model bersama, data dapat diteruskan dari satu halaman ke halaman lain tanpa harus membuat struktur data baru.

Jika setiap halaman membuat model sendiri, risiko yang dapat terjadi adalah perbedaan nama atribut, format data tidak konsisten, kesalahan saat memindahkan data, dan kode menjadi lebih sulit dipelihara.

### 2. Jelaskan konsep single source of truth dalam aplikasi Flutter. Bagaimana hubungan service, state halaman, dan widget?

Single source of truth adalah konsep ketika data utama dikelola melalui satu sumber agar tidak terjadi perbedaan data antarhalaman.

Dalam Flutter, service bertugas mengelola sumber data dan proses pengambilan atau penyimpanan data. State halaman menyimpan kondisi data yang sedang digunakan atau ditampilkan. Widget bertugas menampilkan data kepada pengguna dan meneruskan tindakan pengguna.

Dengan pembagian tersebut, pengelolaan aplikasi menjadi lebih terstruktur dan mudah dikembangkan.

### 3. Kapan sebaiknya menggunakan LayoutBuilder dan MediaQuery.sizeOf? Berikan contoh pada halaman list dan detail.

LayoutBuilder digunakan ketika ukuran tampilan perlu menyesuaikan ruang yang tersedia pada parent atau widget pembungkusnya.

MediaQuery.sizeOf digunakan ketika aplikasi membutuhkan informasi ukuran keseluruhan layar atau jendela perangkat.

Contohnya, pada halaman list, LayoutBuilder dapat digunakan untuk mengatur jumlah kolom berdasarkan lebar ruang yang tersedia. Pada halaman detail, MediaQuery.sizeOf dapat digunakan untuk menyesuaikan ukuran atau jarak tampilan berdasarkan ukuran layar perangkat.

### 4. Mengapa empty state, error state, dan loading state harus dibedakan? Apa akibatnya jika semuanya menggunakan pesan yang sama?

Ketiga kondisi tersebut harus dibedakan karena memiliki arti yang berbeda.

- Loading state menunjukkan data sedang diproses atau dimuat.
- Empty state menunjukkan data berhasil dimuat, tetapi belum ada data yang tersedia.
- Error state menunjukkan terjadi kesalahan ketika mengambil atau memproses data.

Jika semuanya menggunakan pesan yang sama, pengguna akan kesulitan memahami kondisi aplikasi dan tidak mengetahui tindakan yang harus dilakukan. Oleh karena itu, setiap kondisi perlu memiliki pesan dan tampilan yang sesuai.

### 5. Sebutkan tiga pemeriksaan aksesibilitas dasar pada aplikasi mobile beserta target praktis dan cara penerapannya.

Tiga pemeriksaan aksesibilitas dasar adalah:

1. **Ukuran area sentuh:** tombol dan ikon interaktif sebaiknya memiliki ukuran minimal 48 × 48 piksel agar mudah ditekan oleh pengguna.
2. **Kontras warna:** teks normal sebaiknya memiliki rasio kontras minimal 4,5:1 terhadap latar belakang agar mudah dibaca.
3. **Label pada ikon:** ikon yang memiliki fungsi tertentu perlu diberikan tooltip atau label agar pengguna memahami kegunaannya.

Pemeriksaan tersebut membantu aplikasi menjadi lebih nyaman dan mudah digunakan oleh berbagai pengguna.

### 6. Apa saja isi penting catatan rilis kandidat? Mengapa release candidate perlu diuji oleh orang lain sebelum menjadi rilis final?

Catatan rilis kandidat perlu memuat beberapa informasi penting, yaitu:

- Nama dan versi aplikasi.
- Tanggal pembuatan build.
- Platform yang menjadi target rilis.
- Daftar fitur utama.
- Perbaikan atau perubahan yang dilakukan.
- Batasan pengujian.
- Cara menjalankan aplikasi.
- Versi Flutter dan Dart yang digunakan.

Release candidate perlu diuji oleh orang lain untuk mengetahui apakah aplikasi sudah berjalan dengan baik dari sudut pandang pengguna. Pengujian oleh orang lain juga dapat membantu menemukan kesalahan yang mungkin belum ditemukan oleh pengembang sebelum aplikasi ditetapkan sebagai rilis final.