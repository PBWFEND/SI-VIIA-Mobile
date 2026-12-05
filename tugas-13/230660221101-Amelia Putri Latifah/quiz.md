Soal 1 — Test Case
Komponen utama sebuah test case meliputi:

ID & Nama / Judul Test Case serta tujuan pengujian

Prakondisi (Preconditions) dan Data Uji / Input

Langkah Pengujian (Test Steps) yang jelas dan dapat direproduksi

Expected Result (hasil yang diharapkan berdasarkan spesifikasi/aturan)

Actual Result (hasil nyata yang benar-benar terjadi saat test dijalankan)

Status Pass/Fail dan catatan/bukti (log, tangkapan layar, atau stack trace)

Perbedaan Expected Result dan Actual Result:

Expected Result adalah keluaran, perubahan state, atau perilaku sistem yang seharusnya terjadi menurut spesifikasi, aturan bisnis, atau validator sebelum pengujian dijalankan (misalnya: input email tidak valid ditolak dan menampilkan pesan "Format email tidak valid" tanpa memanggil endpoint pengiriman).

Actual Result adalah perilaku atau keluaran faktual yang teramati saat skenario dijalankan pada kode aktual (misalnya: form justru tetap mencoba mengirim data atau menampilkan pesan error yang berbeda). Perbandingan keduanya menentukan apakah suatu test case dinyatakan pass atau fail.

Soal 2 — Jenis Testing
Static Analysis: Memeriksa kode sumber dan konfigurasi tanpa menjalankan aplikasi (misalnya flutter analyze dan linter) untuk mendeteksi kesalahan tipe data, null safety, kode mati, atau pelanggaran aturan gaya/keamanan sejak dini.

Unit Test: Menguji unit logika kecil secara terisolasi (seperti fungsi validator, helper format tanggal/ukuran file, atau service dengan dependensi tiruan/mock/fake) tanpa merender UI penuh atau bergantung pada jaringan/database nyata.

Widget Test: Menguji satu atau beberapa widget Flutter dalam lingkungan test (WidgetTester) untuk memverifikasi tampilan, interaksi pengguna (ketik teks, tap tombol), pembaruan state, dan pesan validasi/error pada UI.

Integration Test: Menguji gabungan beberapa komponen/fitur atau alur aplikasi secara menyeluruh (sering kali di emulator/perangkat/target integration) untuk memastikan interaksi antar-layar, state, storage/permission, dan layanan berjalan sesuai skenario nyata.

Manual Functional Test: Pengujian langsung oleh manusia dengan menjalankan aplikasi pada target nyata (seperti browser Chrome, emulator, atau perangkat fisik) mengikuti skenario pengguna untuk memeriksa alur fungsional, responsivitas, dan kasus tepi yang sulit ditangkap otomatis.

Soal 3 — Widget Test
Dalam widget test Flutter (testWidgets dengan WidgetTester), kelima elemen tersebut memiliki peran berurutan saat menguji UI:

pumpWidget: Merender widget (atau pohon widget root) ke dalam lingkungan pengujian dan memicu frame awal agar UI dapat diperiksa dan diinteraksikan.

find: Objek pencari (finder, seperti find.byType, find.text, find.byKey, atau find.byIcon) untuk menemukan widget atau teks tertentu di pohon widget hasil render.

tap: Aksi pada WidgetTester (await tester.tap(...)) untuk menyimulasikan ketukan/klik pengguna pada widget yang ditemukan (misalnya tombol kirim atau tombol logout).

pump: Memajukan siklus frame animasi/pembangunan ulang widget (await tester.pump() untuk satu frame atau await tester.pumpAndSettle() hingga animasi/transisi selesai) agar perubahan state, validasi form, atau pesan error muncul di pohon widget.

expect: Fungsi asersi (expect(actual, matcher)) dari paket flutter_test untuk memverifikasi bahwa kondisi atau widget yang muncul (Actual Result) sesuai dengan ekspektasi (Expected Result), misalnya expect(find.text('Nama wajib diisi.'), findsOneWidget).

Soal 4 — Debugging
Untuk menemukan penyebab tombol simpan menghasilkan dua data saat ditekan dua kali secara sistematis dan berbasis bukti:

Reproduksi & Catat Bukti Awal: Jalankan skenario tekan tombol simpan dua kali secara berurutan (atau cepat), catat timestamp, state tombol, log/network/state aplikasi, serta jumlah data yang tercipta (dua entri identik/berurutan).

Isolasi Sumber Duplikasi (Client vs. Server/Service): Periksa apakah pemanggilan fungsi simpan/API terjadi dua kali di sisi Flutter atau hanya sekali di client tetapi diproses ganda oleh service/backend (misalnya melalui log non-sensitif tanpa token/kredensial, breakpoint, atau inspector).

Periksa State Tombol & Guard Eksekusi: Telusuri handler tombol simpan pada widget/controller—apakah tombol tidak dinonaktifkan (onPressed: null) saat proses asinkron berjalan (_sedangMemproses == true), tidak ada guard mencegah re-entry, atau listener/callback terpasang ganda saat rebuild.

Terapkan Perbaikan & Verifikasi Ulang: Perbaiki akar masalahnya (misalnya menonaktifkan tombol saat proses berjalan, menjaga state pemrosesan pada blok try-finally, atau menggunakan mekanisme idempotency bila relevan), lalu ulangi langkah reproduksi yang sama dan tambahkan widget test/unit test agar tidak terulang.

Soal 5 — Regresi
Test yang sudah lulus perlu dijalankan kembali setelah perbaikan bug (regression testing) karena perubahan kode di satu bagian dapat secara tidak sengaja merusak perilaku fitur, validasi, atau alur lain yang sebelumnya sudah berjalan normal.

Contoh pada form pengajuan (PresenGo): Misalkan ditemukan bug bahwa field tanggal pengajuan tidak menolak input kosong, lalu Anda memperbaikinya dengan mengubah validator tanggal. Saat mengubah validator atau handler submit form tersebut, bisa saja kondisi validasi gabungan menjadi terlalu ketat (misalnya menolak tanggal valid yang sebelumnya diterima) atau alur reset/pengiriman form ikut terganggu. Menjalankan kembali test validasi nama, email, lampiran, dan pengiriman form memastikan perbaikan bug tanggal tidak memunculkan regresi pada bagian form lainnya.

Soal 6 — Integritas Testing
Menghapus assertion (expect) atau mengubah expected result semata-mata agar test terlihat lulus adalah praktik yang salah karena menghilangkan fungsi test sebagai alat verifikasi kebenaran sistem dan menyembunyikan bug yang sebenarnya masih ada.

Jika expected result disesuaikan agar mengikuti perilaku yang salah (atau assertion dihapus sehingga test selalu pass tanpa memeriksa hasil), test suite akan memberi sinyal palsu seolah fitur aman dan sesuai spesifikasi. Akibatnya, kesalahan logika, validasi, atau keamanan berisiko lolos hingga ke tahap berikutnya atau digunakan oleh pengguna nyata, serta menurunkan kepercayaan terhadap keandalan hasil pengujian tim.