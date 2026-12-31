import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'services/device_feature_service.dart';

class HalamanFitur extends StatefulWidget {
  const HalamanFitur({super.key});

  @override
  State<HalamanFitur> createState() => _HalamanFiturState();
}

class _HalamanFiturState extends State<HalamanFitur> {
  final DeviceFeatureService _service = DeviceFeatureService();
  
  bool _sedangMemuat = false;
  String? _pesanError;
  Uint8List? _gambarBytes; // Menggunakan bytes agar kompatibel di Web & Mobile

  Future<void> _prosesPilihGambar(ImageSource source) async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });

    try {
      final XFile? file = source == ImageSource.camera
          ? await _service.ambilFotoKamera()
          : await _service.pilihDariGaleri();

      if (file != null) {
        // Baca file menjadi bytes
        final bytes = await file.readAsBytes();
        setState(() {
          _gambarBytes = bytes;
        });
      } else {
        // file == null berarti pengguna membatalkan aksi. 
        // State sebelumnya (_gambarBytes) dipertahankan, tidak dianggap error.
      }
    } catch (e) {
      setState(() {
        _pesanError = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      setState(() {
        _sedangMemuat = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lampiran Foto Peminjaman')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tampilkan Preview Gambar
              if (_gambarBytes != null)
                Container(
                  height: 250,
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.memory(
                      _gambarBytes!,
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              else
                const Text(
                  'Belum ada foto yang dilampirkan.',
                  style: TextStyle(color: Colors.grey),
                ),

              // Pesan Error
              if (_pesanError != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16, top: 16),
                  child: Text(
                    _pesanError!,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ),

              const SizedBox(height: 20),

              // Indikator Loading
              if (_sedangMemuat)
                const CircularProgressIndicator()
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => _prosesPilihGambar(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Kamera'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _prosesPilihGambar(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Galeri'),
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