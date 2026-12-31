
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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const HalamanBeranda(),
    );
  }
}

class HalamanBeranda extends StatefulWidget {
  const HalamanBeranda({super.key});

  @override
  State<HalamanBeranda> createState() => _HalamanBerandaState();
}

class _HalamanBerandaState extends State<HalamanBeranda> {
  final List<Map<String, dynamic>> daftarMitra = [
    {'nama': 'Warteg Bu Budi', 'kategori': 'Makanan Berat', 'isBuka': true},
    {'nama': 'Ayam Geprek Mas Joko', 'kategori': 'Makanan Berat', 'isBuka': true},
    {'nama': 'Kopi Senja & Snack', 'kategori': 'Minuman & Jajanan', 'isBuka': true},
    {'nama': 'Bakso Urat Pak Kumis', 'kategori': 'Makanan Berat', 'isBuka': false},
    {'nama': 'Es Teh Indonesia', 'kategori': 'Minuman', 'isBuka': true},
  ];

  bool tampilkanData = true; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KampusFood', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header / Sapaan
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Cari Mitra Terdekat',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Temukan makanan favoritmu di sekitar kampus',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          ),

          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari nama toko atau menu...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),

          // Daftar Mitra
          Expanded(
            child: tampilkanData && daftarMitra.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    itemCount: daftarMitra.length,
                    itemBuilder: (context, index) {
                      final mitra = daftarMitra[index];
                      final bool isBuka = mitra['isBuka'];

                      return Card(
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              // Ikon Toko
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: isBuka ? Colors.orange.shade100 : Colors.grey.shade200,
                                child: Icon(
                                  Icons.storefront,
                                  color: isBuka ? Colors.orange.shade800 : Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 16),
                              
                              // Info Toko
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      mitra['nama'],
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      mitra['kategori'],
                                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                              
                              // Badge Status (Lebih Cantik)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: isBuka ? Colors.green.shade50 : Colors.red.shade50,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isBuka ? Colors.green.shade200 : Colors.red.shade200,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isBuka ? Icons.check_circle : Icons.cancel,
                                      size: 14,
                                      color: isBuka ? Colors.green.shade700 : Colors.red.shade700,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      isBuka ? 'Buka' : 'Tutup',
                                      style: TextStyle(
                                        color: isBuka ? Colors.green.shade700 : Colors.red.shade700,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  )
                // Empty State
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.store_mall_directory_outlined,
                          size: 80,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada mitra pedagang',
                          style: TextStyle(fontSize: 16, color: Colors.grey.shade500),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
      
      // Tombol Aksi Utama
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          setState(() {
            tampilkanData = !tampilkanData;
          });
        },
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        icon: const Icon(Icons.search),
        label: const Text('Cari Makanan', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}