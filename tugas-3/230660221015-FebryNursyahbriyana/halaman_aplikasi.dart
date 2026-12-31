// Bantuan: Chat GPT — membantu menyusun struktur layout (Column, Row, Expanded) dan merapikan UI.
// Hasil disesuaikan dan diverifikasi oleh penulis.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KampusFood',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const HalamanKampusFood(),
    );
  }
}

class HalamanKampusFood extends StatelessWidget {
  const HalamanKampusFood({super.key});

  // Data statis minimal 4 entri (Daftar Mitra Pedagang)
  final List<Map<String, String>> daftarMitra = const [
    {'nama': 'Warteg Bu Budi', 'kategori': 'Makanan Berat', 'status': 'Buka'},
    {'nama': 'Ayam Geprek Mas Joko', 'kategori': 'Makanan Berat', 'status': 'Buka'},
    {'nama': 'Kopi Senja & Snack', 'kategori': 'Minuman & Jajanan', 'status': 'Buka'},
    {'nama': 'Bakso Urat Pak Kumis', 'kategori': 'Makanan Berat', 'status': 'Tutup'},
    {'nama': 'Es Teh Indonesia', 'kategori': 'Minuman', 'status': 'Buka'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KampusFood'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- BAGIAN 1: SAPAAN ---
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Halo, mau makan apa hari ini?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),

          // --- BAGIAN 2: 3 KOTAK RINGKASAN (Row) ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                _buildSummaryBox('Keranjang', '2 Item', Icons.shopping_cart, Colors.orange),
                const SizedBox(width: 8),
                _buildSummaryBox('Diproses', '1 Pesanan', Icons.restaurant, Colors.blue),
                const SizedBox(width: 8),
                _buildSummaryBox('Selesai', '5 Riwayat', Icons.history, Colors.green),
              ],
            ),
          ),

          // --- BAGIAN 3: JUDUL DAFTAR MITRA ---
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Text(
              'Mitra Pedagang Terdekat',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),

          // --- BAGIAN 4: DAFTAR MITRA (Expanded & ListView) ---
          Expanded(
            child: ListView.builder(
              itemCount: daftarMitra.length,
              itemBuilder: (context, index) {
                final mitra = daftarMitra[index];
                final isBuka = mitra['status'] == 'Buka';

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isBuka ? Colors.orange.shade100 : Colors.grey.shade300,
                      child: Icon(
                        Icons.storefront,
                        color: isBuka ? Colors.orange : Colors.grey,
                      ),
                    ),
                    title: Text(
                      mitra['nama']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(mitra['kategori']!),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isBuka ? Colors.green.shade100 : Colors.red.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        mitra['status']!,
                        style: TextStyle(
                          color: isBuka ? Colors.green.shade800 : Colors.red.shade800,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Widget bantuan untuk membuat kotak ringkasan
  Widget _buildSummaryBox(String title, String subtitle, IconData icon, MaterialColor color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: color.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, color: color.shade700, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color.shade900),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(fontSize: 12, color: color.shade700),
            ),
          ],
        ),
      ),
    );
  }
}