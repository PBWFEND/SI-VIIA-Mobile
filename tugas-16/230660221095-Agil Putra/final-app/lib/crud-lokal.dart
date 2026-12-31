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
      home: const HalamanDaftarPeminjaman(),
    );
  }
}

// ==========================================
// 1. MODEL DATA
// ==========================================
class DataPeminjaman {
  final String id;
  final String namaRuang;
  final String namaPeminjam;
  final String status;

  const DataPeminjaman({
    required this.id,
    required this.namaRuang,
    required this.namaPeminjam,
    required this.status,
  });

  @override
  String toString() => 'Peminjaman $namaRuang oleh $namaPeminjam ($status)';
}

// ==========================================
// 2. HALAMAN DAFTAR (CRUD)
// ==========================================
class HalamanDaftarPeminjaman extends StatefulWidget {
  const HalamanDaftarPeminjaman({super.key});

  @override
  State<HalamanDaftarPeminjaman> createState() => _HalamanDaftarPeminjamanState();
}

class _HalamanDaftarPeminjamanState extends State<HalamanDaftarPeminjaman> {
  // Data in-memory
  final List<DataPeminjaman> _daftar = [];

  // CREATE: Menambah data dari form
  Future<void> _tambahPeminjaman() async {
    final hasil = await Navigator.push<DataPeminjaman>(
      context,
      MaterialPageRoute(builder: (context) => const FormPeminjaman()),
    );

    if (hasil != null) {
      setState(() {
        _daftar.add(hasil);
      });
    }
  }

  // UPDATE: Mengubah status
  void _ubahStatus(int index) {
    setState(() {
      final lama = _daftar[index];
      _daftar[index] = DataPeminjaman(
        id: lama.id,
        namaRuang: lama.namaRuang,
        namaPeminjam: lama.namaPeminjam,
        status: lama.status == 'Menunggu' ? 'Disetujui' : 'Menunggu',
      );
    });
  }

  // DELETE: Menghapus data dengan konfirmasi
  void _hapusPeminjaman(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Peminjaman?'),
        content: Text('Peminjaman ruang ${_daftar[index].namaRuang} akan dihapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                _daftar.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Peminjaman Ruang')),
      body: _daftar.isEmpty
          ? const Center(child: Text('Belum ada data peminjaman.'))
          : ListView.builder(
              itemCount: _daftar.length,
              itemBuilder: (context, index) {
                final item = _daftar[index];
                final isDisetujui = item.status == 'Disetujui';

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(item.namaRuang, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Peminjam: ${item.namaPeminjam}'),
                    leading: CircleAvatar(
                      backgroundColor: isDisetujui ? Colors.green.shade100 : Colors.orange.shade100,
                      child: Icon(
                        isDisetujui ? Icons.check : Icons.hourglass_empty,
                        color: isDisetujui ? Colors.green : Colors.orange,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _ubahStatus(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _hapusPeminjaman(index),
                        ),
                      ],
                    ),
                    onTap: () => _ubahStatus(index),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahPeminjaman,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Data'),
      ),
    );
  }
}

// ==========================================
// 3. HALAMAN FORM (CREATE)
// ==========================================
class FormPeminjaman extends StatefulWidget {
  const FormPeminjaman({super.key});

  @override
  State<FormPeminjaman> createState() => _FormPeminjamanState();
}

class _FormPeminjamanState extends State<FormPeminjaman> {
  final _formKey = GlobalKey<FormState>();
  final _ruangController = TextEditingController();
  final _peminjamController = TextEditingController();

  @override
  void dispose() {
    _ruangController.dispose();
    _peminjamController.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final dataBaru = DataPeminjaman(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      namaRuang: _ruangController.text.trim(),
      namaPeminjam: _peminjamController.text.trim(),
      status: 'Menunggu',
    );

    Navigator.pop(context, dataBaru);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Peminjaman')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _ruangController,
              decoration: const InputDecoration(
                labelText: 'Nama Ruangan',
                border: OutlineInputBorder(),
              ),
              validator: (val) => (val == null || val.isEmpty) ? 'Ruang wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _peminjamController,
              decoration: const InputDecoration(
                labelText: 'Nama Peminjam',
                border: OutlineInputBorder(),
              ),
              validator: (val) => (val == null || val.isEmpty) ? 'Peminjam wajib diisi' : null,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _simpan,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              child: const Text('Simpan Data'),
            ),
          ],
        ),
      ),
    );
  }
}