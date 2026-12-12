// Tugas 14 PAB: halaman daftar laporan (beranda).
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Daftar membaca LaporanRepository, bukan memanggil API sendiri. Empat kondisi
// ditangani terpisah: memuat, ada data, kosong, dan error. Data kosong tidak
// dianggap error. Pada lebar >= 720 px daftar menjadi dua kolom.
//
// Bantuan: Claude, menyusun kondisi halaman, filter, dan tata letak responsif.

import 'package:flutter/material.dart';

import '../data/laporan_repository.dart';
import '../models/laporan.dart';
import '../rute.dart';
import 'tampilan_status.dart';
import 'tema.dart';

class HalamanDaftar extends StatefulWidget {
  const HalamanDaftar({super.key, required this.repo});

  final LaporanRepository repo;

  @override
  State<HalamanDaftar> createState() => _HalamanDaftarState();
}

class _HalamanDaftarState extends State<HalamanDaftar> {
  static const double _titikHenti = 720;

  StatusLaporan? _filter;

  @override
  void initState() {
    super.initState();
    widget.repo.muat();
  }

  Future<void> _buatLaporan() async {
    final hasil = await Navigator.pushNamed<Laporan>(context, Rute.form);
    if (!mounted || hasil == null) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Laporan berhasil dikirim.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SiLapor Kampus')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _buatLaporan,
        icon: const Icon(Icons.add),
        label: const Text('Buat Laporan'),
      ),
      body: ListenableBuilder(
        listenable: widget.repo,
        builder: (context, _) {
          final repo = widget.repo;
          final semua = repo.daftar;

          if (repo.memuat && semua.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (repo.pesanError != null && semua.isEmpty) {
            return _tampilanError(repo.pesanError!);
          }
          if (semua.isEmpty) {
            return const _PesanTengah(
              ikon: Icons.inbox_outlined,
              teks: 'Belum ada laporan. Buat laporan pertama Anda.',
            );
          }

          final tampil = _filter == null
              ? semua
              : semua.where((l) => l.status == _filter).toList();

          return Column(
            children: [
              _barisFilter(repo),
              Expanded(
                child: tampil.isEmpty
                    ? _PesanTengah(
                        ikon: Icons.filter_list_off,
                        teks: 'Tidak ada laporan berstatus '
                            '${_filter!.label.toLowerCase()}.',
                      )
                    : RefreshIndicator(
                        onRefresh: () => repo.muat(senyap: true),
                        child: _isiDaftar(tampil),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _tampilanError(String pesan) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Jarak.l),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: Jarak.m),
            Text(pesan, textAlign: TextAlign.center),
            const SizedBox(height: Jarak.m),
            FilledButton.icon(
              onPressed: widget.repo.muat,
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _barisFilter(LaporanRepository repo) {
    final pilihan = <StatusLaporan?>[null, ...StatusLaporan.values];
    return Padding(
      padding: const EdgeInsets.fromLTRB(Jarak.m, Jarak.s, Jarak.m, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: Jarak.s,
          runSpacing: Jarak.s,
          children: [
            for (final p in pilihan)
              ChoiceChip(
                label: Text('${p?.label ?? 'Semua'} (${repo.jumlah(p)})'),
                selected: _filter == p,
                onSelected: (_) => setState(() => _filter = p),
              ),
          ],
        ),
      ),
    );
  }

  Widget _isiDaftar(List<Laporan> data) {
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth >= _titikHenti) {
          return GridView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(Jarak.m),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 88,
              crossAxisSpacing: Jarak.m,
              mainAxisSpacing: Jarak.m,
            ),
            itemCount: data.length,
            itemBuilder: (_, i) => _KartuLaporan(laporan: data[i]),
          );
        }
        return ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(Jarak.m),
          itemCount: data.length,
          separatorBuilder: (_, __) => const SizedBox(height: Jarak.s),
          itemBuilder: (_, i) => _KartuLaporan(laporan: data[i]),
        );
      },
    );
  }
}

class _KartuLaporan extends StatelessWidget {
  const _KartuLaporan({required this.laporan});

  final Laporan laporan;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        onTap: () =>
            Navigator.pushNamed(context, Rute.detail, arguments: laporan.id),
        title: Text(laporan.judul, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          laporan.namaPelapor,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: ChipStatus(laporan.status),
      ),
    );
  }
}

class _PesanTengah extends StatelessWidget {
  const _PesanTengah({required this.ikon, required this.teks});

  final IconData ikon;
  final String teks;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Jarak.l),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 48, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: Jarak.m),
            Text(teks, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
