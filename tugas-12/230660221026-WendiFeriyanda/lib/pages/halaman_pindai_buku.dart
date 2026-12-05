import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../services/pemindai_barcode_service.dart';

/// Halaman pemindaian barcode/ISBN.
///
/// Mengembalikan String kode barcode melalui Navigator.pop(context, kode).
/// Jika pengguna menekan tombol kembali, hasilnya null (aksi dibatalkan).
class HalamanPindaiBuku extends StatefulWidget {
  const HalamanPindaiBuku({super.key});

  @override
  State<HalamanPindaiBuku> createState() => _HalamanPindaiBukuState();
}

class _HalamanPindaiBukuState extends State<HalamanPindaiBuku> {
  late final PemindaiBarcodeService _service;
  String? _kodeDitemukan;
  bool _sedangMemproses = false;
  String? _pesanError;

  @override
  void initState() {
    super.initState();
    _service = PemindaiBarcodeService();
    _mulaiSesiPemindaian();
  }

  void _mulaiSesiPemindaian() {
    final hasil = _service.pindai();
    unawaited(_pantauHasil(hasil));
  }

  Future<void> _pantauHasil(Future<String?> hasil) async {
    try {
      final kode = await hasil;
      if (!mounted || kode == null) return;

      setState(() {
        _sedangMemproses = true;
        _kodeDitemukan = kode;
        _pesanError = null;
      });
      await _hentikanKamera();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _pesanError = 'Pemindai mengalami kendala. Periksa izin dan kamera.';
      });
    }
  }

  void _tanganiHasilScan(BarcodeCapture hasil) {
    if (_sedangMemproses || _kodeDitemukan != null) return;
    _service.terimaHasil(hasil);
  }

  Future<void> _hentikanKamera() async {
    try {
      await _service.hentikanKamera();
    } catch (_) {
      // Hasil scan tetap dapat digunakan walaupun proses stop terlambat.
    }
  }

  Future<void> _cobaLagi() async {
    setState(() {
      _kodeDitemukan = null;
      _sedangMemproses = false;
      _pesanError = null;
    });

    _mulaiSesiPemindaian();
    try {
      await _service.mulaiKamera();
    } catch (error, stackTrace) {
      _service.laporkanError(error, stackTrace);
    }
  }

  void _batalkan() {
    _service.batalkan();
    Navigator.of(context).pop();
  }

  void _gunakanKode() {
    final kode = _kodeDitemukan;
    if (kode == null) return;
    Navigator.of(context).pop(kode);
  }

  @override
  void dispose() {
    _service.batalkan();
    unawaited(_service.tutup());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final kode = _kodeDitemukan;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pindai Barcode Buku'),
        leading: IconButton(
          tooltip: 'Batal',
          onPressed: _batalkan,
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Arahkan kamera ke barcode atau ISBN pada buku.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: MobileScanner(
                        controller: _service.controller,
                        onDetect: _tanganiHasilScan,
                        placeholderBuilder: (context) => const Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 12),
                              Text('Menyiapkan kamera...'),
                            ],
                          ),
                        ),
                        errorBuilder: (context, error) {
                          _service.laporkanError(error);
                          final izinDitolak = error.errorCode ==
                              MobileScannerErrorCode.permissionDenied;
                          final tidakDidukung = error.errorCode ==
                              MobileScannerErrorCode.unsupported;

                          final judul = izinDitolak
                              ? 'Izin kamera ditolak'
                              : tidakDidukung
                                  ? 'Kamera tidak tersedia'
                                  : 'Pemindai tidak dapat dijalankan';

                          final pesan = izinDitolak
                              ? 'Izinkan akses kamera pada pengaturan browser atau perangkat, lalu coba lagi.'
                              : tidakDidukung
                                  ? 'Perangkat atau browser ini tidak menyediakan kamera yang dapat digunakan.'
                                  : 'Terjadi kendala saat membuka kamera. Periksa kamera dan izin akses.';

                          return ColoredBox(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.no_photography_outlined,
                                      size: 48,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      judul,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(pesan, textAlign: TextAlign.center),
                                    const SizedBox(height: 12),
                                    FilledButton.icon(
                                      onPressed: _cobaLagi,
                                      icon: const Icon(Icons.refresh),
                                      label: const Text('Coba Lagi'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    if (kode != null)
                      Positioned.fill(
                        child: ColoredBox(
                          color: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                          child: Center(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                    size: 60,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Barcode berhasil dipindai',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge,
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  SelectableText(
                                    kode,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall,
                                  ),
                                  const SizedBox(height: 20),
                                  SizedBox(
                                    width: double.infinity,
                                    child: FilledButton.icon(
                                      onPressed: _gunakanKode,
                                      icon: const Icon(Icons.search),
                                      label: const Text('Gunakan untuk Pencarian'),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  SizedBox(
                                    width: double.infinity,
                                    child: OutlinedButton.icon(
                                      onPressed: _cobaLagi,
                                      icon: const Icon(Icons.refresh),
                                      label: const Text('Pindai Ulang'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _pesanError ??
                  'Tekan tombol kembali untuk membatalkan. Pencarian sebelumnya akan tetap dipertahankan.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
