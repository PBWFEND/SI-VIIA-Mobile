// ignore_for_file: file_names
// halaman-api.dart
// Tugas 9 — Implementasi Konsumsi REST API
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Antarmuka yang memakai AbsensiService (service-api.dart):
//   - Halaman daftar (GET): loading, sukses, error + tombol "Coba Lagi"
//   - Form kirim absen (POST): tombol dinonaktifkan selama pengiriman
// Tidak ada kode http.get atau http.post di file ini.
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; kode, penanganan
//          error, dan pengujian diverifikasi oleh penulis.
//
// Cara menjalankan (Flutter SDK, target Chrome):
//   flutter pub add http
//   salin service-api.dart dan halaman-api.dart ke folder lib/
//   flutter run -d chrome -t lib/halaman-api.dart

import 'package:flutter/material.dart';

import 'service-api.dart';

void main() {
  runApp(const MyApp());
}

const String ruteDaftar = '/';
const String ruteForm = '/form';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Absensi Pekerja DAMRI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: ruteDaftar,
      routes: {
        ruteDaftar: (context) => const HalamanApi(),
        ruteForm: (context) => const HalamanForm(),
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Halaman daftar: tiga kondisi dikendalikan oleh tiga variabel state.
// ---------------------------------------------------------------------------
class HalamanApi extends StatefulWidget {
  const HalamanApi({super.key});

  @override
  State<HalamanApi> createState() => _HalamanApiState();
}

class _HalamanApiState extends State<HalamanApi> {
  bool _sedangMemuat =
      true; // true sejak awal agar loading tampil di frame pertama
  String? _pesanError; // tidak null = kondisi error
  List<DataAbsensi> _daftar = [];

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  // GET: loading -> sukses atau error. Dipanggil juga oleh "Coba Lagi".
  Future<void> _muatData() async {
    setState(() {
      _sedangMemuat = true;
      _pesanError = null;
    });
    try {
      final hasil = await AbsensiService.ambilDaftar();
      if (!mounted) {
        return;
      }
      setState(() {
        _daftar = hasil;
        _sedangMemuat = false;
      });
    } on ApiException catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _pesanError = e.pesan;
        _sedangMemuat = false;
      });
    }
  }

  // Membuka form; bila POST berhasil, form mengembalikan DataAbsensi dari server.
  Future<void> _bukaForm() async {
    final hasil = await Navigator.pushNamed(context, ruteForm);
    if (!mounted) {
      return;
    }
    if (hasil is DataAbsensi) {
      // API tiruan tidak menyimpan data, sehingga item baru ditambahkan ke
      // daftar secara lokal agar langsung terlihat.
      setState(() {
        _daftar.insert(0, hasil);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Absensi Pekerja DAMRI'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Muat ulang',
            // Dinonaktifkan selama memuat agar permintaan tidak ganda.
            onPressed: _sedangMemuat ? null : _muatData,
          ),
        ],
      ),
      body: _bangunKonten(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaForm,
        icon: const Icon(Icons.fingerprint),
        label: const Text('Kirim Absen'),
      ),
    );
  }

  Widget _bangunKonten() {
    // 1. Loading
    if (_sedangMemuat) {
      return const Center(child: CircularProgressIndicator());
    }
    // 2. Error + retry
    if (_pesanError != null) {
      return PesanError(pesan: _pesanError!, onCobaLagi: _muatData);
    }
    // 3. Data kosong
    if (_daftar.isEmpty) {
      return const Center(child: Text('Belum ada data absensi.'));
    }
    // 4. Sukses
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 88),
      itemCount: _daftar.length,
      itemBuilder: (context, index) {
        return KartuAbsen(data: _daftar[index]);
      },
    );
  }
}

// Satu baris data absensi dari server.
class KartuAbsen extends StatelessWidget {
  const KartuAbsen({super.key, required this.data});

  final DataAbsensi data;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        isThreeLine: true,
        leading: CircleAvatar(child: Text('${data.pekerjaId}')),
        title: Text(
          data.lokasi,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: teks.titleMedium,
        ),
        subtitle: Text(
          data.catatan,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: teks.bodySmall?.copyWith(color: skema.onSurfaceVariant),
        ),
        trailing: Text('#${data.id}', style: teks.labelLarge),
      ),
    );
  }
}

// Kondisi error: pesan informatif + tombol "Coba Lagi".
class PesanError extends StatelessWidget {
  const PesanError({super.key, required this.pesan, required this.onCobaLagi});

  final String pesan;
  final VoidCallback onCobaLagi;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off, size: 64, color: skema.error),
            const SizedBox(height: 12),
            Text('Gagal memuat data', style: teks.titleMedium),
            const SizedBox(height: 4),
            Text(
              pesan,
              textAlign: TextAlign.center,
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: onCobaLagi, child: const Text('Coba Lagi')),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Form kirim absen (POST)
// ---------------------------------------------------------------------------
class HalamanForm extends StatefulWidget {
  const HalamanForm({super.key});

  @override
  State<HalamanForm> createState() => _HalamanFormState();
}

class _HalamanFormState extends State<HalamanForm> {
  final _formKey = GlobalKey<FormState>();
  final _lokasiController = TextEditingController();
  final _catatanController = TextEditingController();

  bool _sedangMengirim = false;
  String? _pesanError;

  @override
  void dispose() {
    _lokasiController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  String? _validasiLokasi(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Lokasi kerja wajib diisi.';
    }
    if (teks.length < 3) {
      return 'Lokasi kerja minimal 3 karakter.';
    }
    return null;
  }

  String? _validasiCatatan(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Catatan wajib diisi.';
    }
    if (teks.length < 5) {
      return 'Catatan minimal 5 karakter.';
    }
    return null;
  }

  // Urutan: validasi -> kirim (tombol nonaktif) -> feedback -> kembali.
  Future<void> _kirim() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() {
      _sedangMengirim = true;
      _pesanError = null;
    });
    try {
      final hasil = await AbsensiService.kirimAbsen(
        DataAbsensiBaru(
          lokasi: _lokasiController.text.trim(),
          catatan: _catatanController.text.trim(),
          pekerjaId: pekerjaIdSimulasi,
        ),
      );
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Absen terkirim ke server (ID ${hasil.id}).')),
      );
      Navigator.pop(context, hasil);
    } on ApiException catch (e) {
      if (!mounted) {
        return;
      }
      // Gagal: tombol aktif kembali agar pengguna dapat mencoba lagi.
      setState(() {
        _sedangMengirim = false;
        _pesanError = e.pesan;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Kirim Absen')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Data dikirim ke server dengan permintaan POST.',
              style: teks.bodyMedium,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _lokasiController,
              enabled: !_sedangMengirim,
              decoration: const InputDecoration(
                labelText: 'Lokasi kerja',
                hintText: 'mis. Pool Pupar',
                border: OutlineInputBorder(),
              ),
              validator: _validasiLokasi,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _catatanController,
              enabled: !_sedangMengirim,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Catatan',
                hintText: 'mis. Absen masuk shift pagi',
                border: OutlineInputBorder(),
              ),
              validator: _validasiCatatan,
            ),
            if (_pesanError != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  _pesanError!,
                  style: teks.bodyMedium?.copyWith(color: skema.error),
                ),
              ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _sedangMengirim
                        ? null
                        : () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    // null = tombol nonaktif selama pengiriman (mencegah kirim ganda).
                    onPressed: _sedangMengirim ? null : _kirim,
                    child: _sedangMengirim
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Kirim'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
