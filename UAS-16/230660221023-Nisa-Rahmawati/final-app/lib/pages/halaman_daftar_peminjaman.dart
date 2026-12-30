import 'package:flutter/material.dart';

import '../models/detail_peminjaman_model.dart';
import '../services/perpustakaan_integrasi_service.dart';
import 'halaman_detail_peminjaman.dart';

class HalamanDaftarPeminjaman extends StatefulWidget {
  final PerpustakaanIntegrasiService? service;

  const HalamanDaftarPeminjaman({super.key, this.service});

  @override
  State<HalamanDaftarPeminjaman> createState() =>
      _HalamanDaftarPeminjamanState();
}

class _HalamanDaftarPeminjamanState extends State<HalamanDaftarPeminjaman> {
  late final PerpustakaanIntegrasiService _service;

  bool _sedangMemuat = true;
  String? _pesanError;
  List<DetailPeminjamanModel> _semuaTransaksi = [];
  StatusTransaksiPustaka? _filterStatus;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? PerpustakaanIntegrasiService();
    _muatData();
  }

  Future<void> _muatData() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await _service.ambilDaftarPeminjamanTerintegrasi();
      if (!mounted) return;
      setState(() {
        _semuaTransaksi = hasil;
        _sedangMemuat = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = e.toString().replaceAll('Exception: ', '');
        _sedangMemuat = false;
      });
    }
  }

  List<DetailPeminjamanModel> get _transaksiTersaring {
    if (_filterStatus == null) return _semuaTransaksi;
    return _semuaTransaksi.where((t) => t.status == _filterStatus).toList();
  }

  Future<void> _bukaDetail(DetailPeminjamanModel item) async {
    final diperbarui = await Navigator.push<DetailPeminjamanModel>(
      context,
      MaterialPageRoute(
        builder: (_) => HalamanDetailPeminjaman(transaksi: item),
      ),
    );
    if (diperbarui != null && mounted) {
      setState(() {
        final indeks =
            _semuaTransaksi.indexWhere((e) => e.id == diperbarui.id);
        if (indeks != -1) {
          _semuaTransaksi[indeks] = diperbarui;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistem Informasi Perpustakaan Kampus'),
        actions: [
          IconButton(
            tooltip: 'Muat Ulang Data API',
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            onPressed: _sedangMemuat ? null : _muatData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: tema.colorScheme.primaryContainer,
            child: Text(
              'Nisa Rahmawati (230660221023) • Candidate Release v1.0.0-rc.1',
              style: tema.textTheme.labelLarge?.copyWith(
                color: tema.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _chipFilter('Semua', null),
                const SizedBox(width: 8),
                _chipFilter(
                    'Sedang Dipinjam', StatusTransaksiPustaka.dipinjam),
                const SizedBox(width: 8),
                _chipFilter('Menunggu Verifikasi',
                    StatusTransaksiPustaka.menungguVerifikasiBerkas),
                const SizedBox(width: 8),
                _chipFilter('Bebas Pustaka',
                    StatusTransaksiPustaka.bebasPustakaTerverifikasi),
              ],
            ),
          ),
          Expanded(child: _bangunKontenUtama(tema)),
        ],
      ),
    );
  }

  Widget _chipFilter(String label, StatusTransaksiPustaka? status) {
    return ChoiceChip(
      label: Text(label),
      selected: _filterStatus == status,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      onSelected: (_) => setState(() => _filterStatus = status),
    );
  }

  Widget _bangunKontenUtama(ThemeData tema) {
    if (_sedangMemuat) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Memuat data anggota dan transaksi perpustakaan...'),
          ],
        ),
      );
    }

    if (_pesanError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_off, size: 52, color: tema.colorScheme.error),
              const SizedBox(height: 12),
              Text(_pesanError!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              SizedBox(
                width: 160, height: 48,
                child: FilledButton.icon(
                  onPressed: _muatData,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Coba Lagi'),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final daftar = _transaksiTersaring;
    if (daftar.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 52, color: Colors.grey),
            const SizedBox(height: 10),
            const Text('Tidak ada data transaksi pada kategori status ini.'),
            const SizedBox(height: 12),
            SizedBox(
              width: 160, height: 48,
              child: OutlinedButton(
                onPressed: () => setState(() => _filterStatus = null),
                child: const Text('Tampilkan Semua'),
              ),
            ),
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool layarLebar = constraints.maxWidth >= 700;
        if (!layarLebar) {
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: daftar.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) => _kartuTransaksi(daftar[i], tema),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 2.3,
          ),
          itemCount: daftar.length,
          itemBuilder: (_, i) => _kartuTransaksi(daftar[i], tema),
        );
      },
    );
  }

  Widget _kartuTransaksi(DetailPeminjamanModel item, ThemeData tema) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _bukaDetail(item),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '#${item.id} • ${item.judulBuku}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: tema.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.chevron_right, semanticLabel: 'Buka Detail'),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${item.namaPeminjam} (${item.nimPeminjam})',
                style: tema.textTheme.bodySmall,
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Chip(
                    label: Text(item.labelStatus,
                        style: const TextStyle(fontSize: 11.5)),
                    visualDensity: VisualDensity.compact,
                  ),
                  if (item.berkasLampiran != null)
                    Text(
                      '📎 ${item.berkasLampiran!.namaFile}',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: tema.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


