import 'package:flutter/material.dart';

class HalamanValidasi extends StatefulWidget {
  const HalamanValidasi({super.key});

  @override
  State<HalamanValidasi> createState() => _HalamanValidasiState();
}

class _HalamanValidasiState extends State<HalamanValidasi> {
  final _formKey = GlobalKey<FormState>();
  
  final _namaController = TextEditingController();
  final _hpController = TextEditingController();
  final _durasiController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      // Jika valid, tampilkan feedback
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data valid dan siap dikirim ke server!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Periksa kembali input Anda.')),
      );
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _hpController.dispose();
    _durasiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Peminjaman Aman')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // VALIDATOR 1: Wajib isi & Panjang minimal
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Peminjam',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final nama = value?.trim() ?? '';
                  if (nama.isEmpty) return 'Nama wajib diisi';
                  if (nama.length < 3) return 'Nama minimal 3 karakter';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // VALIDATOR 2: Format Angka & Awalan
              TextFormField(
                controller: _hpController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Nomor HP',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final hp = value?.trim() ?? '';
                  if (hp.isEmpty) return 'Nomor HP wajib diisi';
                  if (!hp.startsWith('08')) return 'Nomor HP harus diawali 08';
                  if (hp.length < 10 || hp.length > 13) {
                    return 'Panjang nomor HP harus 10-13 digit';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // VALIDATOR 3: Nilai Numerik > 0
              TextFormField(
                controller: _durasiController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Durasi Peminjaman (Jam)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Durasi wajib diisi';
                  final durasi = int.tryParse(value);
                  if (durasi == null) return 'Harus berupa angka';
                  if (durasi <= 0) return 'Durasi harus lebih dari 0 jam';
                  return null;
                },
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                child: const Text('Kirim Peminjaman'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}