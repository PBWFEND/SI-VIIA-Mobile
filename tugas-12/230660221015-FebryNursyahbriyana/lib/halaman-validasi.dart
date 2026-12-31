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
  final _catatanController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      // Jika valid, lanjutkan proses (misal kirim ke API)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesanan valid dan siap dikirim!')),
      );
    } else {
      // Jika tidak valid, form akan menampilkan pesan error di bawah input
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
    _catatanController.dispose();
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
              // VALIDATOR 1: Wajib isi & Panjang minimal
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
              const SizedBox(height: 16),

              // VALIDATOR 4: Batas Panjang Teks (Opsional tapi divalidasi)
              TextFormField(
                controller: _catatanController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan Tambahan (Opsional)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value != null && value.length > 100) {
                    return 'Catatan maksimal 100 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Kirim Pesanan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}