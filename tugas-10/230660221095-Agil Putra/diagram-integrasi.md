# Diagram Integrasi Data — RuangKita

```mermaid
flowchart LR
    UI[Halaman Integrasi] --> Service[IntegrasiService]
    Service --> Endpoint1[GET /users]
    Service --> Endpoint2[GET /posts]
    Service --> Endpoint3[GET /albums]
    
    Endpoint1 --> Model1[Model Pengguna]
    Endpoint2 --> Model2[Model Peminjaman]
    Endpoint3 --> Model3[Model Ruang]
    
    Model1 --> Gabung[PeminjamanLengkap]
    Model2 --> Gabung
    Model3 --> Gabung
    Gabung --> UI