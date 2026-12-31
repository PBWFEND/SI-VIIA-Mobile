# Tugas 5 — Prototype UI/UX

| | |
|:--|:--|
| **Nama** | Agil Putra |
| **NIM** | 230660221095 |
| **Kelas** | SI-VIIA |
| **Domain** | RuangKita (Peminjaman Ruang/Laboratorium Kampus) |

## 1. Deskripsi Tugas
Tugas ini berisi penyusunan information architecture, wireframe, implementasi halaman utama Flutter, dan catatan keputusan desain UI untuk aplikasi RuangKita. Aplikasi dirancang untuk membantu mahasiswa melihat daftar peminjaman ruangan beserta statusnya (Menunggu, Disetujui, Ditolak) dengan antarmuka yang bersih dan aksi utama yang mudah dijangkau.

## 2. Refleksi
Bagian tersulit adalah menjaga konsistensi antara wireframe rancangan dengan kode Flutter, terutama dalam menentukan ukuran dan posisi label status agar tidak meluap (overflow) di layar kecil. Saya juga perlu memastikan bahwa penggunaan warna status (hijau, merah, oranye) berasal dari logika ternary yang tepat agar memenuhi aspek keterbacaan (readability). Proses ini membantu saya memahami bahwa desain UI/UX yang baik harus memprioritaskan kenyamanan pengguna di atas estetika semata.

## 3. Deklarasi Penggunaan AI
Deklarasi penggunaan AI: ChatGPT — membantu menyusun kerangka layout `ListView.builder` dan logika *conditional styling* pada label status, serta merapikan draf dokumen IA dan catatan keputusan UI; hasil akhir dan penyesuaian tema warna diverifikasi oleh penulis.