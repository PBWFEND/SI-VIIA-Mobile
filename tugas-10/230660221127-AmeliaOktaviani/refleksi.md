# Refleksi Tugas 10 — Integrasi Data dan Proses Bisnis Sistem Informasi

## 1. Kesulitan yang Dihadapi

Kesulitan utama dalam pengerjaan tugas ini adalah memahami proses pengambilan data dari dua endpoint API yang berbeda, kemudian mengintegrasikan data tersebut berdasarkan identitas pengguna. Selain itu, diperlukan pemahaman mengenai asynchronous programming menggunakan `async`, `await`, dan `Future.wait()` agar proses pengambilan data dapat dilakukan secara bersamaan.

Kesulitan lainnya adalah mengubah respons JSON menjadi objek Dart melalui `factory fromJson()` serta memastikan setiap data dapat ditampilkan dengan benar pada aplikasi Flutter.

## 2. Penanganan Kondisi Data

Dalam pengembangan aplikasi, terdapat beberapa kondisi yang perlu ditangani, yaitu loading, data berhasil, data kosong, dan error.

Kondisi loading ditampilkan ketika aplikasi sedang mengambil data dari API. Ketika data berhasil diperoleh dan diintegrasikan, aplikasi menampilkan daftar pengajuan beserta nama pemohon. Apabila data kosong, aplikasi menampilkan pesan bahwa data pengajuan tidak ditemukan. Sementara itu, jika terjadi kegagalan permintaan API, aplikasi menampilkan pesan kesalahan dan menyediakan tombol untuk mencoba kembali.

Pengujian dilakukan dengan memanfaatkan API normal, simulasi URL yang salah, serta simulasi hasil integrasi data kosong. Hasil pengujian menunjukkan bahwa aplikasi dapat menampilkan kondisi sesuai skenario tersebut.

## 3. Alasan Pemisahan Service dan Widget

Service dan Widget dipisahkan agar kode aplikasi lebih terstruktur dan mudah dipelihara.

Service bertanggung jawab melakukan permintaan HTTP, memeriksa status respons, mengubah JSON menjadi model Dart, serta mengintegrasikan data dari kedua endpoint. Widget bertanggung jawab menampilkan data kepada pengguna dan mengelola kondisi tampilan, seperti loading, success, empty, dan error.

Dengan pemisahan tersebut, kode tampilan tidak perlu menangani proses komunikasi API secara langsung. Struktur ini juga mempermudah pengembangan dan perbaikan aplikasi apabila terdapat perubahan pada proses pengambilan atau integrasi data.

## 4. Kesimpulan dan Pembelajaran

Melalui tugas ini, saya memahami bahwa integrasi data merupakan proses menghubungkan informasi dari beberapa sumber agar dapat disajikan secara terpadu. Saya juga memperoleh pemahaman mengenai penggunaan REST API, HTTP request, JSON parsing, model Dart, asynchronous programming, dan penanganan error pada Flutter.

Saya menyadari bahwa aplikasi tidak hanya perlu menampilkan data ketika proses berjalan normal, tetapi juga perlu memberikan respons yang sesuai ketika data kosong atau permintaan gagal. Pemisahan antara Service dan Widget membantu membuat struktur kode lebih terorganisasi dan memudahkan pengembangan aplikasi.

## 5. Penggunaan AI

AI digunakan sebagai alat bantu pembelajaran dan pendamping dalam memahami konsep integrasi API, menyusun struktur kode, membantu mengidentifikasi kesalahan, serta memberikan arahan dalam proses pengujian aplikasi.

Seluruh kode dan hasil implementasi diperiksa serta diuji kembali secara langsung pada lingkungan Flutter.
