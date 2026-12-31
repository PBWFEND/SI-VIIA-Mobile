import 'package:flutter/material.dart';
import 'models/pesanan_lengkap.dart';
import 'services/kampusfood_integrasi_service.dart';

class HalamanIntegrasi extends StatefulWidget {
  const HalamanIntegrasi({super.key});

  @override
  State<HalamanIntegrasi> createState() => _HalamanIntegrasiState();
}

class _HalamanIntegrasiState extends State<HalamanIntegrasi> {
  bool _sedangMemuat = true;
  String? _pesanError;
  List<PesananLengkap> _daftar = [];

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
      final hasil = await KampusFoodIntegrasiService.ambilDataTerintegrasi();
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
      appBar: AppBar(title: const Text('Integrasi Pesanan KampusFood')),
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
      return const Center(child: Text('Belum ada data pesanan terintegrasi.'));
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
              leading: CircleAvatar(child: Text('${item.pesanan.id}')),
              title: Text(item.pesanan.namaMenu),
              subtitle: Text(
                'Pemesan: ${item.pelanggan.nama} (${item.pelanggan.email})\n'
                'Detail: ${item.pesanan.detail}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}