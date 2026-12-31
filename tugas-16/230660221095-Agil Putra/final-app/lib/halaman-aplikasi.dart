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
        // Tema Hijau untuk RuangKita
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  // Data Ruangan (Statis sesuai Tugas 5)
  final List<Map<String, dynamic>> _daftarRuang = [
    {'nama': 'Laboratorium Komputer 1', 'kapasitas': 'Kapasitas 30 Orang', 'tersedia': true},
    {'nama': 'Ruang Kuliah 302', 'kapasitas': 'Kapasitas 40 Orang', 'tersedia': false},
    {'nama': 'Laboratorium Jaringan', 'kapasitas': 'Kapasitas 25 Orang', 'tersedia': true},
    {'nama': 'Auditorium Kampus', 'kapasitas': 'Kapasitas 100 Orang', 'tersedia': false},
    {'nama': 'Ruang Rapat Dosen', 'kapasitas': 'Kapasitas 15 Orang', 'tersedia': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. AppBar dengan Search Icon (seperti gambar contoh)
      appBar: AppBar(
        title: const Text('RuangKita', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: false,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      
      // 2. Body dengan Header dan List
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER SECTION (Judul & Sub-judul)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daftar Ruangan',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Cari dan pinjam ruang untuk kegiatanmu',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 8),

          // LIST SECTION
          Expanded(
            child: _daftarRuang.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.meeting_room, size: 80, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text('Belum ada ruangan', style: TextStyle(color: Colors.grey[600])),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80), // Jarak untuk FAB
                    itemCount: _daftarRuang.length,
                    itemBuilder: (context, index) {
                      final item = _daftarRuang[index];
                      final isTersedia = item['tersedia'] as bool;
                      
                      // Logika Warna Status (Ternary)
                      final statusColor = isTersedia ? Colors.green : Colors.red;
                      final statusText = isTersedia ? 'Tersedia' : 'Digunakan';

                      return Card(
                        elevation: 0,
                        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.grey[200]!),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: CircleAvatar(
                            backgroundColor: isTersedia ? Colors.green[50] : Colors.grey[200],
                            child: Icon(
                              Icons.meeting_room, 
                              color: isTersedia ? Colors.green : Colors.grey
                            ),
                          ),
                          title: Text(
                            item['nama'], 
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Text(
                              item['kapasitas'], 
                              style: TextStyle(color: Colors.grey[600], fontSize: 13)
                            ),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: statusColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: statusColor.withOpacity(0.5)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isTersedia ? Icons.check_circle : Icons.cancel,
                                  color: statusColor,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  statusText,
                                  style: TextStyle(
                                    color: statusColor, 
                                    fontSize: 12, 
                                    fontWeight: FontWeight.bold
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      
      // 3. Aksi Utama (FAB)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Navigasi ke Form Pengajuan (Materi Pertemuan 6)')),
          );
        },
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajukan'),
      ),
    );
  }
}