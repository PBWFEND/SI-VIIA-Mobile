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
  List<Pesanan> _daftar = [];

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
      final hasil = await KampusFoodService.ambilDaftarPesanan();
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

  Future<void> _bukaFormPesanan() async {
    final mitraController = TextEditingController();
    final itemController = TextEditingController();
    String metode = 'ambil';
    bool sedangKirim = false;

    final berhasil = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            Future<void> kirim() async {
              final mitra = mitraController.text.trim();
              final item = itemController.text.trim();

              if (mitra.isEmpty || item.isEmpty) {
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('Nama mitra dan item pesanan wajib diisi.')),
                );
                return;
              }

              setModalState(() => sedangKirim = true);

              try {
                await KampusFoodService.kirimPesanan(
                  PesananBaru(
                    namaMitra: mitra,
                    itemPesanan: item,
                    pelangganId: 1,
                    metodePengambilan: metode,
                  ),
                );

                if (!ctx.mounted) return;
                Navigator.pop(ctx, true);
              } catch (e) {
                if (!ctx.mounted) return;

                setModalState(() => sedangKirim = false);
                ScaffoldMessenger.of(ctx).showSnackBar(
                  SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
                );
              }
            }

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Form Pesanan KampusFood',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: mitraController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Mitra Pedagang',
                      hintText: 'mis. Warteg Bu Budi',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: itemController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Item Pesanan',
                      hintText: 'mis. Nasi + Ayam Geprek + Es Teh',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: metode,
                    decoration: const InputDecoration(
                      labelText: 'Metode Pengambilan',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'ambil', child: Text('Ambil Sendiri')),
                      DropdownMenuItem(value: 'antar', child: Text('Diantar')),
                    ],
                    onChanged: sedangKirim ? null : (v) => setModalState(() => metode = v ?? 'ambil'),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: sedangKirim ? null : kirim,
                    child: sedangKirim
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Kirim Pesanan'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    mitraController.dispose();
    itemController.dispose();

    if (berhasil == true) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesanan berhasil dikirim.')),
      );
      await _muatData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Pesanan KampusFood')),
      body: _bangunKonten(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaFormPesanan,
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text('Pesan'),
      ),
    );
  }

  Widget _bangunKonten() {
    if (_sedangMemuat) {
      return const Center(child: CircularProgressIndicator());
    }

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

    if (_daftar.isEmpty) {
      return const Center(child: Text('Belum ada pesanan. Tekan "Pesan" untuk membuat baru.'));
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
              leading: CircleAvatar(child: Text('${item.id}')),
              title: Text(item.namaMitra),
              subtitle: Text('${item.itemPesanan}\nMetode: ${item.metodePengambilan} • Pelanggan: ${item.pelangganId}'),
              isThreeLine: true,
              trailing: Chip(label: Text(item.status)),
            ),
          );
        },
      ),
    );
  }
}