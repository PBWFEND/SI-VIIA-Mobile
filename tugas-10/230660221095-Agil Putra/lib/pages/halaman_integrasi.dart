import 'package:flutter/material.dart';
import '../models/peminjaman_lengkap.dart';
import '../services/integrasi_service.dart';

class HalamanIntegrasi extends StatefulWidget {
  const HalamanIntegrasi({super.key});

  @override
  State<HalamanIntegrasi> createState() => _HalamanIntegrasiState();
}

class _HalamanIntegrasiState extends State<HalamanIntegrasi> {
  bool _sedangMemuat = true;
  String? _pesanError;
  List<PeminjamanLengkap> _daftar = [];

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  Future<void> _muatData() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await IntegrasiService.ambilDataTerintegrasi();
      if (!mounted) return;
      setState(() {
        _daftar = hasil;
        _sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = e.toString().replaceFirst('Exception: ', '');
        _sedangMemuat = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Integrasi Peminjaman Ruang')),
      body: _bangunKonten(),
    );
  }

  Widget _bangunKonten() {
    if (_sedangMemuat) return const Center(child: CircularProgressIndicator());

    if (_pesanError != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 12),
            Text('Error: $_pesanError', textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(onPressed: _muatData, child: const Text('Coba Lagi')),
          ],
        ),
      );
    }

    if (_daftar.isEmpty) {
      return const Center(child: Text('Belum ada data peminjaman terintegrasi.'));
    }

    return RefreshIndicator(
      onRefresh: _muatData,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: _daftar.length,
        itemBuilder: (context, index) {
          final item = _daftar[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(child: Text('${item.peminjaman.id}')),
              title: Text(item.ruang.nama),
              subtitle: Text('Pemohon: ${item.pengguna.nama}\nStatus: ${item.peminjaman.status}'),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}