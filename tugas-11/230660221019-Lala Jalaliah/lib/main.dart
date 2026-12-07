
import 'dart:typed_data';

import 'package:flutter/material.dart';

import 'services/foto_service.dart';

void main() {
  runApp(const AplikasiTugas11());
}

class AplikasiTugas11 extends StatelessWidget {
  const AplikasiTugas11({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dokumentasi Surat UKM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const HalamanFotoSurat(),
    );
  }
}

class HalamanFotoSurat extends StatefulWidget {
  const HalamanFotoSurat({super.key});

  @override
  State<HalamanFotoSurat> createState() => _HalamanFotoSuratState();
}

class _HalamanFotoSuratState extends State<HalamanFotoSurat> {
  final FotoService _fotoService = FotoService();

  Uint8List? _fotoBytes;
  bool _sedangMemuat = false;
  String? _pesanError;

  Future<void> _ambilFoto() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final hasil = await _fotoService.ambilFoto();

      if (hasil != null) {
        final bytes = await hasil.readAsBytes();

        if (!mounted) return;

        setState(() {
          _fotoBytes = bytes;
          _sedangMemuat = false;
        });
      } else {
        if (!mounted) return;

        setState(() {
          _sedangMemuat = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _sedangMemuat = false;
        _pesanError =
            'Foto gagal diambil. Periksa izin kamera lalu coba lagi.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dokumentasi Surat UKM'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Ambil foto surat masuk sebagai dokumentasi.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: _sedangMemuat
                    ? const CircularProgressIndicator()
                    : _fotoBytes != null
                        ? Image.memory(
                            _fotoBytes!,
                            fit: BoxFit.contain,
                          )
                        : const Icon(
                            Icons.camera_alt,
                            size: 100,
                            color: Colors.deepPurple,
                          ),
              ),
            ),
            if (_pesanError != null) ...[
              Text(
                _pesanError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 12),
            ],
            FilledButton.icon(
              onPressed: _sedangMemuat ? null : _ambilFoto,
              icon: const Icon(Icons.camera_alt),
              label: Text(
                _fotoBytes == null
                    ? 'Ambil Foto Surat'
                    : 'Ambil Foto Lagi',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
