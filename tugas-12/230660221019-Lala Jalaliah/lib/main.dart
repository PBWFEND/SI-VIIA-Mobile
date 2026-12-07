
import 'package:flutter/material.dart';

import 'screens/halaman_surat.dart';
import 'screens/halaman_api.dart';
import 'screens/halaman_integrasi.dart';

void main() {
  runApp(const AplikasiSurat());
}

class AplikasiSurat extends StatelessWidget {
  const AplikasiSurat({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Surat UKM',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF7FF),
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
  int _indeksTerpilih = 0;

  final List<Widget> _halaman = const [
    HalamanSurat(),
    HalamanApi(),
    HalamanIntegrasi(),
  ];

  final List<String> _judulHalaman = [
    'Beranda',
    'Surat API',
    'Integrasi Data',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_judulHalaman[_indeksTerpilih]),
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,
      ),
      body: IndexedStack(
        index: _indeksTerpilih,
        children: _halaman,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indeksTerpilih,
        onDestinationSelected: (indeks) {
          setState(() {
            _indeksTerpilih = indeks;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.mail_outline),
            selectedIcon: Icon(Icons.mail),
            label: 'Surat API',
          ),
          NavigationDestination(
            icon: Icon(Icons.integration_instructions_outlined),
            selectedIcon: Icon(Icons.integration_instructions),
            label: 'Integrasi',
          ),
        ],
      ),
    );
  }
}
