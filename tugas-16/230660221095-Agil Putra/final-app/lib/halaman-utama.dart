import 'package:flutter/material.dart';
import 'models/peminjaman.dart';
import 'services/peminjaman_service.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  List<Peminjaman> _daftar = [];
  bool _memuat = true;
  String? _error;
  bool _mengirim = false;

  final _ruangController = TextEditingController();
  final _peminjamController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  Future<void> _muatData() async {
    setState(() {
      _memuat = true;
      _error = null;
    });
    try {
      final hasil = await PeminjamanService.ambilPeminjaman();
      if (!mounted) return;
      setState(() {
        _daftar = hasil;
        _memuat = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _memuat = false;
      });
    }
  }

  Future<void> _simpanPeminjaman() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _mengirim = true);
    try {
      await PeminjamanService.kirimPeminjaman(
        _ruangController.text.trim(),
        _peminjamController.text.trim(),
      );
      if (!mounted) return;
      _ruangController.clear();
      _peminjamController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pengajuan berhasil ditambahkan!')),
      );
      await _muatData();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _mengirim = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RuangKita - Integrated')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 720;
          final list = _buildList();
          final form = _buildForm();

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: list),
                const VerticalDivider(width: 1),
                Expanded(flex: 1, child: form),
              ],
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(height: 300, child: list),
                const SizedBox(height: 24),
                form,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildList() {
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
    if (_daftar.isEmpty) {
      return const Center(child: Text('Belum ada pengajuan peminjaman.'));
    }

    return ListView.builder(
      itemCount: _daftar.length,
      itemBuilder: (context, index) {
        final p = _daftar[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            title: Text(p.namaRuang),
            subtitle: Text(p.keterangan, maxLines: 2, overflow: TextOverflow.ellipsis),
            trailing: Chip(label: Text(p.status.label)),
          ),
        );
      },
    );
  }

  Widget _buildForm() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Tambah Peminjaman', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _ruangController,
              decoration: const InputDecoration(
                labelText: 'Nama Ruang / Laboratorium',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Ruang wajib diisi' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _peminjamController,
              decoration: const InputDecoration(
                labelText: 'Nama Peminjam',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Peminjam wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _mengirim ? null : _simpanPeminjaman,
              icon: _mengirim
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send),
              label: Text(_mengirim ? 'Mengirim...' : 'Kirim Peminjaman'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
            ),
          ],
        ),
      ),
    );
  }
}