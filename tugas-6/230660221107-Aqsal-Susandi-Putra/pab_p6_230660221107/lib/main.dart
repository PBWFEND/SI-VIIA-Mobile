// form-interaksi.dart
// Tugas 6 — Navigation Flow dan Interaksi
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Kode ini menghubungkan layar utama Tugas 5 menjadi alur bernavigasi
// sesuai navigation-flow.md. Tiga route:
//   '/'         Beranda absensi          (initialRoute)  F-02, F-03, F-04, F-05
//   '/riwayat'  Halaman riwayat kehadiran (arguments)    F-06
//   '/login'    Halaman login             (form)         F-01
// Hanya API bawaan Flutter; tanpa package tambahan.
//
// Bantuan: Claude — menyusun kerangka kode dan komentar; kode telah dijalankan
//          dan dipahami oleh penulis.
//
// Cara menjalankan:
//   - DartPad (template App) : salin seluruh isi file ini lalu tekan Run, atau
//   - Flutter SDK            : salin ke lib/main.dart, lalu `flutter run -d chrome`

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ---------------------------------------------------------------------------
// Nama route: satu sumber kebenaran. Nama bersifat case-sensitive, jadi selalu
// dipakai lewat konstanta ini, bukan diketik ulang di setiap pemanggilan.
// ---------------------------------------------------------------------------
const String ruteBeranda = '/';
const String ruteRiwayat = '/riwayat';
const String ruteLogin = '/login';

// ---------------------------------------------------------------------------
// Model data sederhana (tanpa state; penyimpanan data menjadi materi Pertemuan 7)
// ---------------------------------------------------------------------------
class DataKehadiran {
  const DataKehadiran({
    required this.tanggal,
    required this.lokasi,
    required this.masuk,
    required this.pulang,
    required this.status,
    required this.sinkron,
  });

  final String tanggal;
  final String lokasi;
  final String masuk;
  final String pulang;
  final String status;
  final String sinkron;
}

// Data yang dikirim dari Beranda ke Halaman riwayat melalui arguments.
// Bersifat read-only: layar tujuan hanya menampilkan.
class ArgumenRiwayat {
  const ArgumenRiwayat({required this.daftar, this.terpilih});

  final List<DataKehadiran> daftar;
  final String? terpilih; // tanggal kartu yang diketuk (null = tanpa sorotan)
}

// Data contoh (fiktif).
const List<DataKehadiran> dataContoh = [
  DataKehadiran(
    tanggal: 'Selasa, 17 Nov 2026',
    lokasi: 'Pool Pupar',
    masuk: '07:58',
    pulang: '--:--',
    status: 'Hadir',
    sinkron: 'Menunggu kirim',
  ),
  DataKehadiran(
    tanggal: 'Senin, 16 Nov 2026',
    lokasi: 'Pool Pupar',
    masuk: '07:58',
    pulang: '16:02',
    status: 'Hadir',
    sinkron: 'Terkirim',
  ),
  DataKehadiran(
    tanggal: 'Jumat, 13 Nov 2026',
    lokasi: 'Pool Pupar',
    masuk: '07:50',
    pulang: '16:10',
    status: 'Hadir',
    sinkron: 'Terkirim',
  ),
  DataKehadiran(
    tanggal: 'Kamis, 12 Nov 2026',
    lokasi: '-',
    masuk: '--:--',
    pulang: '--:--',
    status: 'Izin',
    sinkron: 'Terkirim',
  ),
  DataKehadiran(
    tanggal: 'Rabu, 11 Nov 2026',
    lokasi: 'Pool Kemayoran',
    masuk: '08:12',
    pulang: '16:00',
    status: 'Terlambat',
    sinkron: 'Terkirim',
  ),
];

// ---------------------------------------------------------------------------
// Aplikasi: tema terpusat + peta route bernama
// ---------------------------------------------------------------------------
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
      initialRoute: ruteBeranda,
      routes: {
        ruteBeranda: (context) => const HalamanUtama(),
        ruteRiwayat: (context) => const HalamanRiwayat(),
        ruteLogin: (context) => const HalamanLogin(),
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Route '/': Beranda absensi (layar utama, tanpa tombol kembali)
// ---------------------------------------------------------------------------
class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key, this.daftar = dataContoh});

  final List<DataKehadiran> daftar;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Absensi Pekerja DAMRI'),
        actions: [
          // Maju ke '/login' (F-01).
          IconButton(
            icon: const Icon(Icons.account_circle),
            tooltip: 'Masuk atau ganti akun',
            onPressed: () => Navigator.pushNamed(context, ruteLogin),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RingkasanHariIni(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 8, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Riwayat terbaru', style: teks.titleMedium),
                // Maju ke '/riwayat' membawa seluruh daftar (tanpa sorotan).
                TextButton(
                  onPressed: () => Navigator.pushNamed(
                    context,
                    ruteRiwayat,
                    arguments: ArgumenRiwayat(daftar: daftar),
                  ),
                  child: Text('Lihat semua (${daftar.length})'),
                ),
              ],
            ),
          ),
          Expanded(
            child: daftar.isEmpty
                ? const KeadaanKosong()
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: daftar.length,
                    itemBuilder: (context, index) {
                      final item = daftar[index];
                      return ItemKehadiran(
                        data: item,
                        // Maju ke '/riwayat' membawa daftar + tanggal terpilih.
                        onTap: () => Navigator.pushNamed(
                          context,
                          ruteRiwayat,
                          arguments: ArgumenRiwayat(
                            daftar: daftar,
                            terpilih: item.tanggal,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Absen masuk dicatat (contoh tampilan)'),
            ),
          );
        },
        icon: const Icon(Icons.fingerprint),
        label: const Text('Absen Masuk'),
      ),
    );
  }
}

// Ringkasan hari ini: judul tebal, keterangan lebih kecil dan redup.
class RingkasanHariIni extends StatelessWidget {
  const RingkasanHariIni({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      color: skema.primaryContainer,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selamat bekerja',
              style: teks.titleLarge?.copyWith(color: skema.onPrimaryContainer),
            ),
            const SizedBox(height: 4),
            Text(
              'Selasa, 17 November 2026',
              style: teks.bodyMedium?.copyWith(color: skema.onPrimaryContainer),
            ),
            const SizedBox(height: 8),
            Text(
              'Catat absen masuk dan pulang',
              style: teks.bodySmall?.copyWith(color: skema.onPrimaryContainer),
            ),
          ],
        ),
      ),
    );
  }
}

// Satu item riwayat (dipakai di Beranda dan Halaman riwayat).
// Bila onTap diisi, ListTile memberi feedback sentuhan dari tema.
class ItemKehadiran extends StatelessWidget {
  const ItemKehadiran({
    super.key,
    required this.data,
    this.onTap,
    this.ditandai = false,
  });

  final DataKehadiran data;
  final VoidCallback? onTap;
  final bool ditandai;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;
    final terkirim = data.sinkron == 'Terkirim';

    // Warna status dari tema dengan ternary, bukan ditulis langsung.
    final Color warnaStatus = data.status == 'Hadir'
        ? skema.primary
        : data.status == 'Terlambat'
        ? skema.error
        : skema.secondary;

    return Card(
      // Kartu yang diketuk dari Beranda disorot pada Halaman riwayat.
      color: ditandai ? skema.secondaryContainer : null,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        onTap: onTap,
        isThreeLine: true,
        leading: Icon(
          terkirim ? Icons.cloud_done : Icons.cloud_off,
          color: terkirim ? skema.primary : skema.tertiary,
        ),
        title: Text(data.tanggal, style: teks.titleMedium),
        subtitle: Text(
          '${data.lokasi}  •  Masuk ${data.masuk}  •  Pulang ${data.pulang}\n'
          '${data.sinkron}',
          style: teks.bodySmall?.copyWith(color: skema.onSurfaceVariant),
        ),
        trailing: Chip(
          label: Text(data.status),
          labelStyle: TextStyle(
            color: warnaStatus,
            fontWeight: FontWeight.bold,
          ),
          side: BorderSide(color: warnaStatus),
        ),
      ),
    );
  }
}

// Keadaan kosong: layar tidak pernah kosong tanpa penjelasan.
class KeadaanKosong extends StatelessWidget {
  const KeadaanKosong({super.key});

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
            Icon(Icons.event_busy, size: 64, color: skema.outline),
            const SizedBox(height: 12),
            Text('Belum ada riwayat kehadiran', style: teks.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Tekan tombol "Absen Masuk" untuk mencatat kehadiran pertama.',
              textAlign: TextAlign.center,
              style: teks.bodyMedium?.copyWith(color: skema.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Route '/riwayat': Halaman riwayat kehadiran (layar dalam, read-only)
// ---------------------------------------------------------------------------
class HalamanRiwayat extends StatelessWidget {
  const HalamanRiwayat({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    // arguments bertipe Object?: periksa tipenya dahulu, sediakan cabang null.
    final args = ModalRoute.of(context)?.settings.arguments;
    final argumen = args is ArgumenRiwayat ? args : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Kehadiran')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: argumen == null
                // Cabang null: teks pengganti, bukan error.
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        'Data riwayat tidak tersedia. '
                        'Buka riwayat dari Beranda absensi.',
                        textAlign: TextAlign.center,
                        style: teks.bodyMedium?.copyWith(
                          color: skema.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8),
                    itemCount: argumen.daftar.length,
                    itemBuilder: (context, index) {
                      final item = argumen.daftar[index];
                      return ItemKehadiran(
                        data: item,
                        ditandai: item.tanggal == argumen.terpilih,
                      );
                    },
                  ),
          ),
          // Jalan kembali eksplisit (pop) pada layar yang dibuka lewat push.
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kembali'),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Route '/login': Halaman login (form + validator; StatefulWidget agar
// controller dapat dibersihkan pada dispose)
// ---------------------------------------------------------------------------
class HalamanLogin extends StatefulWidget {
  const HalamanLogin({super.key});

  @override
  State<HalamanLogin> createState() => _HalamanLoginState();
}

class _HalamanLoginState extends State<HalamanLogin> {
  // Satu form memiliki tepat satu key.
  final _formKey = GlobalKey<FormState>();
  final _nomorController = TextEditingController();
  final _sandiController = TextEditingController();

  @override
  void dispose() {
    // Controller memegang sumber daya: wajib dibersihkan.
    _nomorController.dispose();
    _sandiController.dispose();
    super.dispose();
  }

  // Validator: mengembalikan pesan bila tidak valid, null bila valid.
  String? _validasiNomor(String? value) {
    final teks = value?.trim() ?? '';
    if (teks.isEmpty) {
      return 'Nomor pegawai wajib diisi.';
    }
    if (!RegExp(r'^\d+$').hasMatch(teks)) {
      return 'Nomor pegawai hanya boleh berisi angka.';
    }
    if (teks.length < 6 || teks.length > 12) {
      return 'Nomor pegawai terdiri atas 6 sampai 12 digit.';
    }
    return null;
  }

  String? _validasiSandi(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Kata sandi wajib diisi.';
    }
    if (value.length < 8) {
      return 'Kata sandi minimal 8 karakter.';
    }
    return null;
  }

  // Urutan aksi: validasi -> feedback -> kembali.
  void _masuk() {
    if (!_formKey.currentState!.validate()) {
      return; // Berhenti; pesan validator tampil di bawah field.
    }
    final nomor = _nomorController.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Masuk sebagai pegawai $nomor (simulasi).')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Masuk')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Masuk agar absen tercatat atas nama Anda.',
              style: teks.bodyMedium,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nomorController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nomor pegawai',
                hintText: '6 sampai 12 digit angka',
                border: OutlineInputBorder(),
              ),
              validator: _validasiNomor,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _sandiController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Kata sandi',
                hintText: 'Minimal 8 karakter',
                border: OutlineInputBorder(),
              ),
              validator: _validasiSandi,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                // Jalan kembali eksplisit (pop) tanpa mengirim form.
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _masuk,
                    child: const Text('Masuk'),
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
