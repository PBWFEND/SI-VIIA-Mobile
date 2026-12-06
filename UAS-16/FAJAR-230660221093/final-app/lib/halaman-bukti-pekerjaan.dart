// ============================================================================
// PAB — Tugas 11: Integrasi Fitur Perangkat
// Berkas: halaman-bukti-pekerjaan.dart
// Halaman bukti pekerjaan teknisi: foto kondisi kaca sebelum dan sesudah
// pengerjaan (kamera/galeri), yang menjadi syarat menandai pekerjaan selesai.
// Domain project: Glazent.pro (usaha jasa glass cleaning & nanocoating)
// ============================================================================
//
// Bantuan: Claude — menyusun kerangka halaman (slot foto dengan state loading,
// berhasil, dibatalkan, izin ditolak, error + coba lagi) mengikuti materi
// Pertemuan 11, dengan tampilan melanjutkan Tugas 5-10.
//
// Berkas ini tidak memanggil image_picker secara langsung; seluruh akses fitur
// perangkat berada pada lib/services/foto_service.dart.
//
// Kaitan kebutuhan Tugas 4:
//   F-05 Teknisi mengunggah foto kondisi kaca sebelum dan sesudah pengerjaan.
//   F-06 Teknisi menandai pekerjaan selesai (hanya bila kedua foto tersedia).
// ============================================================================

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'services/foto_service.dart';

/// Halaman bukti pekerjaan. Hasil fitur perangkat (foto) dipakai pada alur
/// bisnis: pekerjaan baru dapat ditandai selesai bila foto sebelum dan
/// sesudah pengerjaan sudah dilampirkan.
class HalamanBuktiPekerjaan extends StatefulWidget {
  const HalamanBuktiPekerjaan({
    super.key,
    this.layanan = 'Cleaning Kaca Rumah',
    this.namaPelanggan = 'Rani',
    this.kota = 'Jl. Merdeka No. 10, Sumedang',
    this.teknisi = 'Dimas',
    this.sudahSelesai = false,
    this.fotoService,
    this.onSelesai,
  });

  final String layanan;
  final String namaPelanggan;
  final String kota;
  final String teknisi;

  /// `true` bila pesanan sudah berstatus selesai; kedua slot langsung dikunci.
  final bool sudahSelesai;

  /// Sumber fitur foto. Bila null, halaman memakai [FotoService] biasa.
  /// Parameter ini dipakai pengujian untuk mengganti sumber foto tanpa
  /// membuka kamera atau galeri.
  final FotoService? fotoService;

  /// Dipanggil setelah pekerjaan ditandai selesai, agar halaman pemanggil
  /// dapat memperbarui status pesanannya.
  final VoidCallback? onSelesai;

  @override
  State<HalamanBuktiPekerjaan> createState() => _HalamanBuktiPekerjaanState();
}

class _HalamanBuktiPekerjaanState extends State<HalamanBuktiPekerjaan> {
  late final FotoService _fotoService;
  late bool _selesai;

  bool _adaFotoSebelum = false;
  bool _adaFotoSesudah = false;

  bool get _bisaMenandaiSelesai =>
      _adaFotoSebelum && _adaFotoSesudah && !_selesai;

  @override
  void initState() {
    super.initState();
    _fotoService = widget.fotoService ?? FotoService();
    _selesai = widget.sudahSelesai;
  }

  void _tandaiSelesai() {
    setState(() {
      _selesai = true;
    });
    widget.onSelesai?.call();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Pekerjaan ditandai selesai. Foto bukti tersimpan pada sesi ini.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: const Text(
          'Bukti Pekerjaan',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 32),
            children: [
              RingkasanTugas(
                layanan: widget.layanan,
                namaPelanggan: widget.namaPelanggan,
                kota: widget.kota,
                teknisi: widget.teknisi,
                selesai: _selesai,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: colorScheme.primary.withValues(alpha: 0.18),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 20,
                      color: colorScheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Lampirkan foto kondisi kaca sebelum dan sesudah '
                        'pengerjaan. Kedua foto diperlukan untuk menandai '
                        'pekerjaan selesai.',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SlotFoto(
                judul: 'Foto Sebelum Pengerjaan',
                fotoService: _fotoService,
                aktif: !_selesai,
                onFotoBerubah: (ada) {
                  setState(() {
                    _adaFotoSebelum = ada;
                  });
                },
              ),
              SlotFoto(
                judul: 'Foto Sesudah Pengerjaan',
                fotoService: _fotoService,
                aktif: !_selesai,
                onFotoBerubah: (ada) {
                  setState(() {
                    _adaFotoSesudah = ada;
                  });
                },
              ),
              const SizedBox(height: 4),
              FilledButton.icon(
                key: const Key('tandai-selesai'),
                onPressed: _bisaMenandaiSelesai ? _tandaiSelesai : null,
                icon: Icon(
                  _selesai ? Icons.check_circle_rounded : Icons.check_rounded,
                ),
                label: Text(_selesai ? 'Pekerjaan Selesai' : 'Tandai Selesai'),
              ),
              if (!_selesai && !_bisaMenandaiSelesai)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Lampirkan foto sebelum dan sesudah pengerjaan untuk '
                    'menandai pekerjaan selesai.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              const SizedBox(height: 14),
              Text(
                'Foto hanya tersimpan pada state aplikasi dan belum dikirim '
                'ke server.',
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.outline,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ringkasan tugas yang sedang dikerjakan teknisi, sekaligus status
/// penyelesaiannya.
class RingkasanTugas extends StatelessWidget {
  const RingkasanTugas({
    super.key,
    required this.layanan,
    required this.namaPelanggan,
    required this.kota,
    required this.teknisi,
    required this.selesai,
  });

  final String layanan;
  final String namaPelanggan;
  final String kota;
  final String teknisi;
  final bool selesai;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F6CBD), Color(0xFF0A3F7A)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F6CBD).withValues(alpha: 0.22),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.cleaning_services_rounded,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        layanan,
                        style: textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Text(
                        selesai ? 'selesai' : 'dijadwalkan',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Pelanggan: $namaPelanggan • $kota',
                  style: textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Teknisi: $teknisi',
                  style: textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Satu slot foto. Mengelola state fitur perangkat: loading, berhasil,
/// dibatalkan, izin ditolak, dan error (dengan tombol coba lagi).
class SlotFoto extends StatefulWidget {
  const SlotFoto({
    super.key,
    required this.judul,
    required this.fotoService,
    required this.onFotoBerubah,
    this.aktif = true,
  });

  final String judul;
  final FotoService fotoService;

  /// Dipanggil dengan `true` saat foto tersedia dan `false` saat dihapus.
  final ValueChanged<bool> onFotoBerubah;

  /// `false` mengunci slot (mis. setelah pekerjaan ditandai selesai).
  final bool aktif;

  @override
  State<SlotFoto> createState() => _SlotFotoState();
}

class _SlotFotoState extends State<SlotFoto> {
  MemoryImage? _gambar;
  String? _namaFoto;
  bool _sedangMemuat = false;
  String? _pesanError;
  Future<XFile?> Function()? _percobaanTerakhir;

  /// Alur satu kali pemilihan foto:
  ///   loading -> sumber foto -> (null = dibatalkan) -> validasi -> berhasil.
  /// Pada pembatalan dan validasi gagal, foto sebelumnya dipertahankan.
  Future<void> _pilih(Future<XFile?> Function() sumber) async {
    _percobaanTerakhir = sumber;
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final foto = await sumber();
      if (!mounted) return;

      // Dibatalkan: bukan error. State sebelumnya dipertahankan.
      if (foto == null) {
        setState(() {
          _sedangMemuat = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Pemilihan ${widget.judul.toLowerCase()} dibatalkan.',
            ),
          ),
        );
        return;
      }

      final pesanValidasi = await widget.fotoService.validasi(foto);
      if (!mounted) return;
      if (pesanValidasi != null) {
        setState(() {
          _sedangMemuat = false;
          _pesanError = pesanValidasi;
        });
        return;
      }

      final bytes = await foto.readAsBytes();
      if (!mounted) return;
      setState(() {
        _gambar = MemoryImage(bytes);
        _namaFoto = foto.name;
        _sedangMemuat = false;
        _pesanError = null;
      });
      widget.onFotoBerubah(true);
    } on FotoException catch (e) {
      // Mencakup IzinDitolakException (subkelas FotoException): pesannya sudah
      // menjelaskan penyebab dan langkah yang perlu dilakukan pengguna.
      if (!mounted) return;
      setState(() {
        _sedangMemuat = false;
        _pesanError = e.pesan;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _sedangMemuat = false;
        _pesanError = 'Terjadi kesalahan tak terduga. Coba lagi.';
      });
    }
  }

  void _hapus() {
    setState(() {
      _gambar = null;
      _namaFoto = null;
      _pesanError = null;
    });
    widget.onFotoBerubah(false);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final bisaMemilih = widget.aktif && !_sedangMemuat;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.judul,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (_gambar != null)
                  Icon(
                    Icons.check_circle_rounded,
                    color: colorScheme.primary,
                    size: 20,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (_sedangMemuat) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 12),
            ],
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 180,
                width: double.infinity,
                child: _gambar == null
                    ? ColoredBox(
                        color: colorScheme.surfaceContainerHighest,
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.image_outlined,
                                size: 40,
                                color: colorScheme.outline,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Belum ada foto',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Image(image: _gambar!, fit: BoxFit.cover),
              ),
            ),
            if (_namaFoto != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  _namaFoto!,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            if (_pesanError != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _pesanError!,
                      style: TextStyle(color: colorScheme.error),
                    ),
                    TextButton.icon(
                      key: ValueKey('coba-lagi-${widget.judul}'),
                      onPressed: bisaMemilih && _percobaanTerakhir != null
                          ? () => _pilih(_percobaanTerakhir!)
                          : null,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  key: ValueKey('galeri-${widget.judul}'),
                  onPressed: bisaMemilih
                      ? () => _pilih(widget.fotoService.pilihDariGaleri)
                      : null,
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Galeri'),
                ),
                OutlinedButton.icon(
                  key: ValueKey('kamera-${widget.judul}'),
                  onPressed: bisaMemilih
                      ? () => _pilih(widget.fotoService.ambilDenganKamera)
                      : null,
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Kamera'),
                ),
                if (_gambar != null)
                  TextButton.icon(
                    key: ValueKey('hapus-${widget.judul}'),
                    onPressed: bisaMemilih ? _hapus : null,
                    icon: const Icon(Icons.delete_outline_rounded),
                    label: const Text('Hapus'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
