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
  final _nominalController = TextEditingController();
  
  // BUG FIX: Menambahkan state untuk mencegah klik ganda
  bool _sedangMenyimpan = false; 

  Future<void> _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _sedangMenyimpan = true; // Nonaktifkan tombol
      });

      // Simulasi proses pengiriman ke server (tunggu 2 detik)
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      setState(() {
        _sedangMenyimpan = false; // Aktifkan kembali tombol
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesanan valid dan siap dikirim!')),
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
    _nominalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Pesanan Aman')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Pemesan',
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
              TextFormField(
                controller: _nominalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Nominal Pembayaran (Rp)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Nominal wajib diisi';
                  final nominal = int.tryParse(value);
                  if (nominal == null) return 'Harus berupa angka';
                  if (nominal <= 0) return 'Nominal harus lebih dari 0';
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                // BUG FIX: Jika _sedangMenyimpan true, tombol jadi nonaktif (null)
                onPressed: _sedangMenyimpan ? null : _submitForm,
                child: _sedangMenyimpan 
                    ? const CircularProgressIndicator() 
                    : const Text('Kirim Pesanan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}