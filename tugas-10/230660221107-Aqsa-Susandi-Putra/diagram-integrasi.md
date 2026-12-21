# Diagram Integrasi Data — Absensi Pekerja DAMRI

| | |
|:--|:--|
| **Nama** | Aqsal Susandi Putra |
| **NIM** | 230660221107 |
| **Proses bisnis** | Daftar pengajuan izin pekerja dengan nama pemohon dan status |
| **Identifier penghubung** | `todos.userId` = `users.id` |

## 1. Alur Request, Parsing, Penggabungan, dan Penyajian

Halaman hanya memanggil satu method service dan menerima `List<PengajuanRingkas>`. URL, status code, parsing JSON, penggabungan, dan aturan proses seluruhnya berada di `IntegrasiService`.

```mermaid
flowchart LR
    H["HalamanIntegrasi<br>(widget)"] -->|"1. ambilDataTerintegrasi()"| S["IntegrasiService"]
    S -->|"2a. GET /users"| U["Endpoint pekerja"]
    S -->|"2b. GET /todos"| T["Endpoint pengajuan"]
    U -->|"JSON array"| S
    T -->|"JSON array"| S
    S --> M["3. fromJson:<br>DataPengguna, DataPengajuan"]
    M --> G["4. Gabung berdasarkan<br>todos.userId = users.id"]
    G --> R["5. Aturan proses:<br>maks 2 per pekerja,<br>menunggu di atas"]
    R -->|"List PengajuanRingkas"| H
```

## 2. Urutan Eksekusi dengan `Future.wait`

Request pekerja dan request pengajuan tidak saling bergantung: permintaan pengajuan tidak memerlukan hasil permintaan pekerja. Karena itu keduanya dijalankan bersamaan, dan penggabungan baru dilakukan setelah keduanya selesai.

```mermaid
sequenceDiagram
    participant H as HalamanIntegrasi
    participant S as IntegrasiService
    participant U as GET /users
    participant T as GET /todos
    H->>S: ambilDataTerintegrasi()
    par Future.wait (bersamaan)
        S->>U: ambilPengguna()
        S->>T: ambilPengajuan()
    end
    U-->>S: 200 + JSON pekerja
    T-->>S: 200 + JSON pengajuan
    S->>S: gabung (userId = id) + aturan proses
    S-->>H: List PengajuanRingkas
    H->>H: setState: tampilkan daftar
```

## 3. State Halaman

Halaman membedakan **data kosong** dari **error**: kosong berarti request berhasil tetapi tidak ada data (atau filter tanpa hasil), sedangkan error berarti request gagal dan pengguna perlu mencoba lagi.

```mermaid
stateDiagram-v2
    [*] --> Loading: halaman dibuka / Coba Lagi
    Loading --> Sukses: data ada
    Loading --> Kosong: berhasil, tetapi data 0
    Loading --> Error: timeout / offline / 404 / 5xx / JSON salah
    Error --> Loading: tekan Coba Lagi
    Sukses --> Kosong: filter status tanpa hasil
    Kosong --> Sukses: ubah filter
```

## 4. Relasi Model Data

```mermaid
classDiagram
    class DataPengguna {
        +int id
        +String nama
        +fromJson(Map) DataPengguna
    }
    class DataPengajuan {
        +int id
        +int userId
        +String perihal
        +StatusPengajuan status
        +fromJson(Map) DataPengajuan
    }
    class PengajuanRingkas {
        +int id
        +String namaPemohon
        +String perihal
        +StatusPengajuan status
    }
    class IntegrasiService {
        +ambilPengguna() Future
        +ambilPengajuan() Future
        +ambilDataTerintegrasi() Future
    }
    IntegrasiService --> DataPengguna : memuat
    IntegrasiService --> DataPengajuan : memuat
    IntegrasiService --> PengajuanRingkas : menyusun
    DataPengguna "1" <-- "0..*" DataPengajuan : userId = id
```

---

