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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanUtama(),
        '/form': (context) => const FormPengajuan(),
        '/detail': (context) => const DetailRuangan(),
      },
    );
  }
}

// HALAMAN UTAMA
class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  final List<Map<String, dynamic>> daftarRuang = const [
    {'nama': 'Laboratorium Komputer 1', 'kapasitas': 'Kapasitas 30 Orang', 'status': 'Tersedia'},
    {'nama': 'Ruang Kuliah 302', 'kapasitas': 'Kapasitas 40 Orang', 'status': 'Digunakan'},
    {'nama': 'Laboratorium Jaringan', 'kapasitas': 'Kapasitas 25 Orang', 'status': 'Tersedia'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RuangKita')),
      body: ListView.builder(
        itemCount: daftarRuang.length,
        itemBuilder: (context, index) {
          final item = daftarRuang[index];
          final isTersedia = item['status'] == 'Tersedia';
          
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isTersedia ? Colors.green.shade100 : Colors.grey.shade300,
                child: Icon(Icons.meeting_room, color: isTersedia ? Colors.green : Colors.grey),
              ),
              title: Text(item['nama'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item['kapasitas']),
              onTap: () {
                Navigator.pushNamed(context, '/detail', arguments: item);
              },
              trailing: const Icon(Icons.chevron_right),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, '/form');
        },
        icon: const Icon(Icons.add),
        label: const Text('Ajukan'),
      ),
    );
  }
}

// FORM PENGAJUAN
class FormPengajuan extends StatefulWidget {
  const FormPengajuan({super.key});

  @override
  State<FormPengajuan> createState() => _FormPengajuanState();
}

class _FormPengajuanState extends State<FormPengajuan> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _keperluanController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _keperluanController.dispose();
    super.dispose();
  }

  void _kirim() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Pengajuan untuk "${_namaController.text}" berhasil dikirim!')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Peminjaman')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Peminjam',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _keperluanController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Keperluan Peminjaman',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Keperluan harus diisi';
                  }
                  if (value.length < 5) {
                    return 'Keperluan minimal 5 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _kirim,
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                child: const Text('Kirim Pengajuan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// DETAIL RUANGAN
class DetailRuangan extends StatelessWidget {
  const DetailRuangan({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final data = args is Map<String, dynamic> ? args : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Ruangan')),
      body: data == null
          ? const Center(child: Text('Data tidak ditemukan.'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.meeting_room, size: 80, color: Colors.green),
                  const SizedBox(height: 16),
                  Text(
                    data['nama'],
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(data['kapasitas'], style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 16),
                  Chip(
                    label: Text(data['status']),
                    backgroundColor: data['status'] == 'Tersedia' ? Colors.green.shade100 : Colors.red.shade100,
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Kembali'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}