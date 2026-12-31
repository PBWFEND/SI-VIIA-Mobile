# Tugas 12: Validasi dan Keamanan Praktis (KampusFood)

| | |
|:--|:--|
| **Nama** | Feby Nursyahbriyana |
| **NIM** | 230660221015 |
| **Kelas** | SI-VIIA |
| **Project** | KampusFood (Multi-Vendor Food Ordering) |


## 1. Dependency
- `flutter`
- `http` (Tugas 9)
- `image_picker` (Tugas 11)

## 2. Cara Menjalankan
1. `flutter pub get`
2. `flutter run -d chrome`

## 3. Target Pengujian & Batasan Keamanan
Target pengujian: Web (Chrome). 
Karena aplikasi ini berjalan di web dan menggunakan API simulasi, **penyimpanan token (Secure Storage) dan otentikasi backend sesungguhnya belum diimplementasikan**. Validasi hanya difokuskan pada sisi *client* (form) untuk mencegah input tidak valid masuk ke sistem, dengan asumsi *backend* akan melakukan validasi ulang.

## 4. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka `Form` dengan `GlobalKey<FormState>` dan contoh validator regex untuk Nomor HP; pengujian manual pada form dan penyesuaian pesan error dilakukan oleh penulis.