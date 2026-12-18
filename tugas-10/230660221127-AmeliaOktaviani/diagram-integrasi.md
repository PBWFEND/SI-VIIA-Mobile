# Diagram Integrasi Data

## Alur Integrasi Data Pengguna dan Pengajuan

```mermaid
flowchart TD
    A[Pengguna membuka aplikasi Flutter] --> B[Halaman Integrasi]
    B --> C[IntegrasiService]

    C --> D[GET /users]
    C --> E[GET /posts]

    D --> F[Parsing JSON]
    E --> G[Parsing JSON]

    F --> H[Model DataPengguna]
    G --> I[Model DataPengajuan]

    H --> J[Integrasi menggunakan userId dan id]
    I --> J

    J --> K[DataPengajuanRingkas]
    K --> L[Menampilkan daftar pengajuan]

    C --> M{Status proses}
    M -->|Loading| N[Indikator Loading]
    M -->|Data tersedia| L
    M -->|Data kosong| O[Pesan Data Tidak Ditemukan]
    M -->|Error| P[Pesan Error dan Coba Lagi]
```

## Penjelasan

1. Pengguna membuka aplikasi Flutter.
2. Halaman integrasi memanggil `IntegrasiService`.
3. Service mengambil data dari endpoint `/users` dan `/posts` menggunakan HTTP GET secara bersamaan melalui `Future.wait()`.
4. Respons JSON diubah menjadi objek Dart menggunakan model `DataPengguna` dan `DataPengajuan`.
5. Data pengajuan dihubungkan dengan data pengguna berdasarkan `userId` dan `id`.
6. Hasil integrasi disimpan dalam model `DataPengajuanRingkas`.
7. Widget menampilkan data hasil integrasi atau kondisi loading, empty, dan error sesuai hasil proses.
