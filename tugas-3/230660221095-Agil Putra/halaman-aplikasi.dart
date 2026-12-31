import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RuangKita',
      theme: ThemeData(
        primarySwatch: Colors.green,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF81C784), // Hijau muda
          foregroundColor: Colors.black,
        ),
      ),
      home: const HalamanDaftarRuang(),
    );
  }
}

class HalamanDaftarRuang extends StatelessWidget {
  const HalamanDaftarRuang({super.key});

  // DATA STATIS: Minimal 4 entri (kita buat 5)
  final List<Map<String, String>> daftarRuang = const [
    {'nama': 'Laboratorium Komputer 1', 'kapasitas': '30 Orang', 'status': 'Tersedia'},
    {'nama': 'Ruang Kuliah 302', 'kapasitas': '40 Orang', 'status': 'Digunakan'},
    {'nama': 'Laboratorium Jaringan', 'kapasitas': '25 Orang', 'status': 'Tersedia'},
    {'nama': 'Auditorium Kampus', 'kapasitas': '100 Orang', 'status': 'Dipesan'},
    {'nama': 'Ruang Rapat Dosen', 'kapasitas': '15 Orang', 'status': 'Tersedia'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RuangKita'),
        centerTitle: true,
      ),
      // LAYOUT 1: Column (Menyusun elemen dari atas ke bawah)
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LAYOUT 2: Padding (Memberikan jarak pada judul)
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Daftar Ruangan Kampus',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            // LAYOUT 3: ListView.builder (Menampilkan daftar yang bisa digulir)
            child: ListView.builder(
              itemCount: daftarRuang.length,
              itemBuilder: (context, index) {
                final ruang = daftarRuang[index];
                final isTersedia = ruang['status'] == 'Tersedia';

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(
                      Icons.meeting_room, 
                      size: 40, 
                      color: Colors.green
                    ),
                    title: Text(
                      ruang['nama']!, 
                      style: const TextStyle(fontWeight: FontWeight.bold)
                    ),
                    subtitle: Text('Kapasitas: ${ruang['kapasitas']}'),
                    // LAYOUT 4: Row (Menyusun elemen secara horizontal)
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: isTersedia ? Colors.green.shade100 : Colors.red.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            ruang['status']!,
                            style: TextStyle(
                              color: isTersedia ? Colors.green.shade800 : Colors.red.shade800,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFA5D6A7),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}