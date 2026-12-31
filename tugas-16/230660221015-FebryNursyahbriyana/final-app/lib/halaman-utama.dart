import 'package:flutter/material.dart';
import 'models/pesanan.dart';
import 'services/kampusfood_service.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  List<Pesanan> _daftar = [];
  bool _memuat = true;
  String? _error;
  bool _mengirim = false;

  // Controllers untuk Form
  final _mitraController = TextEditingController();
  final _itemController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  Future<void> _muatData() async {
    setState(() { _memuat = true; _error = null; });
    try {
      final hasil = await KampusFoodService.ambilPesanan();
      if (mounted) setState(() { _daftar = hasil; _memuat = false; });
    } catch (e) {
      if (mounted) setState(() { _error = e.toString(); _memuat = false; });
    }
  }

  Future<void> _simpanPesanan() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _mengirim = true); // Mencegah double submit
    try {
      await KampusFoodService.kirimPesanan(_mitraController.text, _itemController.text);
      if (!mounted) return;
      _mitraController.clear();
      _itemController.clear();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pesanan berhasil ditambahkan!')));
      await _muatData(); // Refresh daftar
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _mengirim = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KampusFood - Integrated')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Jika layar lebar (Web/Tablet), tampilkan 2 kolom
          final isWide = constraints.maxWidth >= 720;

          final listPesanan = _buildListPesanan();
          final formPesanan = _buildFormPesanan();

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: listPesanan),
                const VerticalDivider(width: 1),
                Expanded(flex: 1, child: formPesanan),
              ],
            );
          }

          // Jika layar HP, tampilkan 1 kolom (atas bawah)
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(height: 300, child: listPesanan),
                const SizedBox(height: 24),
                formPesanan,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildListPesanan() {
    if (_memuat) return const Center(child: CircularProgressIndicator());
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: $_error', textAlign: TextAlign.center),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _muatData, child: const Text('Coba Lagi')),
          ],
        ),
      );
    }
    if (_daftar.isEmpty) return const Center(child: Text('Belum ada pesanan.'));

    return ListView.builder(
      itemCount: _daftar.length,
      itemBuilder: (context, index) {
        final p = _daftar[index];
        return Card(
          child: ListTile(
            title: Text(p.namaMitra),
            subtitle: Text(p.itemPesanan),
            trailing: Chip(label: Text(p.status.label)), // Status dari Enum
          ),
        );
      },
    );
  }

  Widget _buildFormPesanan() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Tambah Pesanan', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _mitraController,
              decoration: const InputDecoration(labelText: 'Nama Mitra', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Mitra wajib diisi' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _itemController,
              decoration: const InputDecoration(labelText: 'Item Pesanan', border: OutlineInputBorder()),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Item wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _mengirim ? null : _simpanPesanan,
              icon: _mengirim ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.send),
              label: Text(_mengirim ? 'Mengirim...' : 'Kirim Pesanan'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)), // Aksesibilitas 48px
            ),
          ],
        ),
      ),
    );
  }
}