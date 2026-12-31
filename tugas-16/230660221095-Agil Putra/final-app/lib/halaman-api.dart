import 'package:flutter/material.dart';
import 'service-api.dart';

class HalamanApi extends StatefulWidget {
  const HalamanApi({super.key});

  @override
  State<HalamanApi> createState() => _HalamanApiState();
}

class _HalamanApiState extends State<HalamanApi> {
  bool _sedangMemuat = false;
  String? _pesanError;
  List<Peminjaman> _daftar = [];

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
      final hasil = await RuangKitaService.ambilDaftarPeminjaman();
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

  Future<void> _bukaForm() async {
    final ruangController = TextEditingController();
    final ketController = TextEditingController();
    bool sedangKirim = false;

    final berhasil = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            Future<void> kirim() async {
              if (ruangController.text.isEmpty || ketController.text.isEmpty) {
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('Semua field wajib diisi!')),
                );
                return;
              }

              setModalState(() => sedangKirim = true);
              try {
                await RuangKitaService.kirimPeminjaman(
                  PeminjamanBaru(
                    namaRuang: ruangController.text,
                    keterangan: ketController.text,
                  ),
                );
                if (!ctx.mounted) return;
                Navigator.pop(ctx, true);
              } catch (e) {
                if (!ctx.mounted) return;
                setModalState(() => sedangKirim = false);
                ScaffoldMessenger.of(ctx).showSnackBar(
                  SnackBar(content: Text(e.toString())),
                );
              }
            }

            return Padding(
              padding: EdgeInsets.only(
                left: 16, right: 16, top: 16,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Form Pengajuan Ruang', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  TextField(
                    controller: ruangController,
                    decoration: const InputDecoration(labelText: 'Nama Ruangan', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: ketController,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Keterangan', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: sedangKirim ? null : kirim,
                    child: sedangKirim
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Kirim Pengajuan'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (berhasil == true) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pengajuan berhasil dikirim!')),
      );
      await _muatData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Peminjaman Ruang')),
      body: _bangunKonten(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaForm,
        icon: const Icon(Icons.add),
        label: const Text('Ajukan'),
      ),
    );
  }

  Widget _bangunKonten() {
    if (_sedangMemuat) return const Center(child: CircularProgressIndicator());

    if (_pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text('Gagal memuat data.\n$_pesanError', textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(onPressed: _muatData, child: const Text('Coba Lagi')),
            ],
          ),
        ),
      );
    }

    if (_daftar.isEmpty) return const Center(child: Text('Belum ada data peminjaman.'));

    return ListView.builder(
      itemCount: _daftar.length,
      itemBuilder: (context, index) {
        final item = _daftar[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(child: Text('${item.id}')),
            title: Text(item.namaRuang),
            subtitle: Text(item.keterangan),
            trailing: Chip(label: Text(item.status)),
          ),
        );
      },
    );
  }
}