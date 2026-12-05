Soal 1 — Validasi Client dan Server
Validasi client dilakukan di sisi aplikasi Flutter (misalnya validator TextFormField, pengecekan ukuran/format XFile sebelum diproses) untuk memberikan umpan balik cepat ke pengguna dan mengurangi request tidak valid ke jaringan. Validasi server dilakukan oleh backend/API sebelum data disimpan atau mengubah status domain, dengan memeriksa kembali aturan bisnis, hak akses/otorisasi pengguna, keunikan data, dan integritas payload.

Mengapa validasi di form Flutter tidak cukup:

Kode aplikasi client berjalan di perangkat pengguna yang berada di luar kendali server; request API dapat dikirim langsung menggunakan HTTP client/proxy (seperti curl atau Postman) dengan melewati UI maupun validasi widget Flutter.

Aturan bisnis kritis (misalnya apakah anggota berhak mencatatkan kehadiran pada sesi/rapat tertentu atau apakah batas waktu pengajuan sudah lewat) bergantung pada status data terbaru di server yang tidak boleh dipercaya begitu saja dari input client. Pada PresenGo, form kehadiran atau lampiran bukti kegiatan bisa memvalidasi format/ukuran file di Flutter, tetapi server tetap harus memverifikasi identitas anggota, jadwal kegiatan aktif, dan kelayakan data yang diterima.

Soal 2 — HTTPS dan Token
Mengirim token autentikasi melalui [http://api.example.com](http://api.example.com) (HTTP tanpa enkripsi TLS) menimbulkan risiko serius:

Eavesdropping / penyadapan lalu lintas: Token dapat terbaca dalam bentuk teks biasa (cleartext) oleh pihak di jalur jaringan (seperti Wi-Fi publik atau router perantara), sehingga penyerang dapat membajak sesi (session hijacking) dan mengakses API seolah-olah sebagai pengguna sah.

Man-in-the-Middle (MitM) / manipulasi data: Penyerang di jalur komunikasi dapat menyadap atau memodifikasi request/response tanpa terdeteksi karena tidak ada verifikasi sertifikat server maupun enkripsi saluran.

Perbaikan yang harus dilakukan:

Mengubah seluruh base URL endpoint API dari http:// menjadi https:// dan memastikan server menggunakan sertifikat TLS yang valid serta mengonfigurasi transportasi aman (seperti larangan cleartext traffic pada Android).

Menggunakan mekanisme autentikasi yang tepat di atas HTTPS, serta membatasi masa berlaku token (expiration/rotasi) dan mencabut token yang terindikasi bocor.

Soal 3 — Secure Storage
Token autentikasi tidak boleh ditulis langsung pada source code maupun dicetak ke log aplikasi karena keduanya mudah terekspos:

Source code: File aplikasi dapat dibongkar/dianalisis (reverse engineering) atau terekspos di repositori Git; jika token atau kredensial statis tertanam di kode, seluruh pengguna/aplikasi berbagi rahasia yang sama dan risiko kebocoran permanen sangat tinggi.

Log aplikasi: Log sistem atau console saat debug maupun pengumpulan log sering terekam tanpa proteksi ketat, sehingga token yang tercetak ke log dapat bocor ke file log perangkat atau alat pemantau.

Penyimpanan aman platform (seperti Keystore di Android dan Keychain di iOS yang diakses melalui pustaka penyimpanan aman di Flutter) mengenkripsi nilai sensitif dan mengikatnya ke mekanisme keamanan sistem operasi/perangkat.

Tindakan saat pengguna logout:

Menghapus/menghancurkan token dari penyimpanan aman lokal serta membersihkan state sesi pengguna di memori aplikasi.

Mengirimkan permintaan logout / pencabutan token ke server (bila endpoint tersedia) agar token sisi server juga diinvalidasi, lalu mengarahkan pengguna kembali ke halaman login.

Soal 4 — Permission
Meminta permission kamera saat aplikasi pertama kali dibuka (upfront permission request) melanggar prinsip just-in-time dan menurunkan pengalaman serta kepercayaan pengguna:

Pengguna belum memahami konteks mengapa aplikasi membutuhkan kamera ketika baru membuka halaman awal, sehingga lebih cenderung menekan Deny / Don't allow.

Jika pengguna menolak atau memblokir izin sejak awal, fitur lampiran foto di form tertentu (seperti melampirkan bukti kehadiran kegiatan pada PresenGo) menjadi terhambat padahal pengguna mungkin belum berniat memakai fitur tersebut saat membuka aplikasi.

Meminta izin sejak awal juga memperluas permukaan akses perangkat sebelum benar-benar dibutuhkan oleh alur kerja.

Usulan alur permission yang lebih tepat:

Saat aplikasi pertama dibuka, tampilkan halaman utama/form tanpa meminta izin kamera terlebih dahulu.

Tampilkan penjelasan singkat mengapa akses kamera diperlukan tepat ketika pengguna menekan tombol ambil foto/lampiran bukti kehadiran pada form terkait.

Picu permintaan izin perangkat saat fitur tersebut benar-benar digunakan.

Tangani hasilnya: jika diizinkan, lanjutkan ke pengambilan foto (XFile); jika ditolak atau ditolak permanen, tampilkan pesan yang jelas tanpa crash dan sediakan opsi mencoba lagi atau membuka pengaturan aplikasi bila diperlukan.

Soal 5 — Security Checklist
Penggunaan kanal HTTPS untuk komunikasi API dan aset sensitif — Bukti: Konfigurasi base URL endpoint menggunakan https:// serta pengujian jaringan/inspeksi request menunjukkan tidak ada pengiriman token atau data sensitif melalui http:// polos.

Penyimpanan token/kredensial di penyimpanan aman dan pembersihan saat logout — Bukti: Kode autentikasi menggunakan penyimpanan aman platform (bukan konstanta di source code atau print() token di log) dan alur logout menghapus token tersimpan serta mengarahkan ulang sesi.

Validasi input di client dan server (termasuk batasan berkas lampiran) — Bukti: Validator form dan pengecekan ukuran/format berkas di aplikasi berjalan pada skenario uji, disertai pengujian request dengan payload/berkas tidak valid yang ditolak oleh backend.

Permintaan permission berbasis konteks (just-in-time) dan penanganan penolakan — Bukti: Skenario uji memperlihatkan izin kamera tidak diminta saat app launch, melainkan saat tombol lampiran ditekan, dan skenario izin ditolak menampilkan pesan yang informatif tanpa crash.

Tidak ada rahasia, token, atau data pribadi nyata di repositori / kode — Bukti: Hasil pemeriksaan diff Git / pemindaian kode sebelum commit dan push memastikan tidak ada API key, token, password, atau data anggota nyata yang ikut ter-commit.