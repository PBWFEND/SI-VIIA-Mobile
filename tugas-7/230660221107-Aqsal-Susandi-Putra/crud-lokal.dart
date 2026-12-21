// crud-lokal.dart
// Tugas 7 — MVP Awal dengan Data Lokal
// Aplikasi : Absensi Pekerja DAMRI
// Nama     : Aqsal Susandi Putra
// NIM      : 230660221107
//
// Entitas  : Kehadiran (satu catatan absen per hari kerja)
// CRUD     : Create  -> absen masuk dari form              (F-02)
//            Read    -> daftar riwayat dari state          (F-06)
//            Update  -> absen pulang (F-03) dan status kirim (F-05)
//            Delete  -> hapus absen yang belum terkirim, dengan konfirmasi
// Data disimpan di memori (State) — hilang saat aplikasi ditutup. Persistensi
// dicatat pada catatan-keputusan-data.md. Hanya API bawaan Flutter.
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
// Konstanta
// ---------------------------------------------------------------------------
const String ruteDaftar = '/';
const String ruteFormAbsen = '/form-absen';

// Batas jam masuk: asumsi prototype (jadwal sebenarnya berbeda tiap trayek).
const String batasJamMasuk = '08:00';

const String statusHadir = 'Hadir';
const String statusTerlambat = 'Terlambat';
const String statusMenunggu = 'Menunggu kirim';
const String statusTerkirim = 'Terkirim';

const List<String> _namaHari = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];
const List<String> _namaBulan = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

String _dua(int angka) => angka.toString().padLeft(2, '0');

// Tanggal hari ini, mis. "Selasa, 17 Nov 2026".
String tanggalSekarang() {
  final n = DateTime.now();
  return '${_namaHari[n.weekday - 1]}, ${n.day} ${_namaBulan[n.month - 1]} ${n.year}';
}

// Jam saat ini, mis. "07:58".
String jamSekarang() {
  final n = DateTime.now();
  return '${_dua(n.hour)}:${_dua(n.minute)}';
}

// ---------------------------------------------------------------------------
// Model data: satu catatan kehadiran. Semua field final; perubahan data
// dilakukan dengan membuat objek baru (copyWith), bukan mengubah objek lama.
// ---------------------------------------------------------------------------
class Kehadiran {
  const Kehadiran({
    required this.id,
    required this.tanggal,
    required this.lokasi,
    required this.masuk,
    required this.pulang,
    required this.status,
    required this.sinkron,
  });

  final String id; // kunci unik untuk update dan delete
  final String tanggal; // sistem
  final String lokasi; // form
  final String masuk; // sistem
  final String? pulang; // sistem; null = belum absen pulang
  final String status; // perhitungan dari jam masuk
  final String sinkron; // sistem: Menunggu kirim / Terkirim

  bool get sudahPulang => pulang != null;
  bool get menungguKirim => sinkron == statusMenunggu;

  // Objek baru dengan sebagian field diganti; field lain disalin dari objek ini.
  Kehadiran copyWith({String? pulang, String? sinkron}) {
    return Kehadiran(
      id: id,
      tanggal: tanggal,
      lokasi: lokasi,
      masuk: masuk,
      pulang: pulang ?? this.pulang,
      status: status,
      sinkron: sinkron ?? this.sinkron,
    );
  }

  @override
  String toString() => 'Kehadiran $tanggal — $lokasi (masuk $masuk)';
}

// Data awal (fiktif) agar daftar tidak kosong saat pertama dibuka.
const List<Kehadiran> dataAwal = [
  Kehadiran(
    id: 'awal-1',
    tanggal: 'Senin, 16 Nov 2026',
    lokasi: 'Pool Pupar',
    masuk: '07:58',
    pulang: '16:02',
    status: statusHadir,
    sinkron: statusTerkirim,
  ),
  Kehadiran(
    id: 'awal-2',
    tanggal: 'Jumat, 13 Nov 2026',
    lokasi: 'Pool Pupar',
    masuk: '07:50',
    pulang: '16:10',
    status: statusHadir,
    sinkron: statusTerkirim,
  ),
  Kehadiran(
    id: 'awal-3',
    tanggal: 'Rabu, 11 Nov 2026',
    lokasi: 'Pool Kemayoran',
    masuk: '08:12',
    pulang: '16:00',
    status: statusTerlambat,
    sinkron: statusTerkirim,
  ),
];

// ---------------------------------------------------------------------------
// Aplikasi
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
      initialRoute: ruteDaftar,
      routes: {
        ruteDaftar: (context) => const HalamanKehadiran(),
        ruteFormAbsen: (context) => const HalamanFormAbsen(),
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Layar daftar: StatefulWidget. Data (_daftar) disimpan pada State.
// ---------------------------------------------------------------------------
class HalamanKehadiran extends StatefulWidget {
  const HalamanKehadiran({super.key});

  @override
  State<HalamanKehadiran> createState() => _HalamanKehadiranState();
}

class _HalamanKehadiranState extends State<HalamanKehadiran> {
  // STATE: salinan yang dapat diubah dari data awal (const list tidak dapat diubah).
  final List<Kehadiran> _daftar = List.of(dataAwal);

  int get _jumlahMenunggu => _daftar.where((d) => d.menungguKirim).length;

  // Ringkasan hari ini dihitung dari state, sehingga ikut diperbarui oleh setState.
  String get _teksHariIni {
    final hariIni = _daftar.where((d) => d.tanggal == tanggalSekarang());
    if (hariIni.isEmpty) {
      return 'Belum absen masuk hari ini';
    }
    final d = hariIni.first;
    return d.sudahPulang
        ? 'Masuk ${d.masuk}, pulang ${d.pulang}'
        : 'Sudah absen masuk pukul ${d.masuk}';
  }

  void _tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  // ---------------- CREATE ----------------
  // Membuka form; form mengembalikan Kehadiran baru lewat Navigator.pop.
  Future<void> _bukaFormAbsen() async {
    // Satu catatan absen masuk per hari (sesuai user flow Tugas 4).
    if (_daftar.any((d) => d.tanggal == tanggalSekarang())) {
      _tampilkanPesan('Absen masuk hari ini sudah tercatat.');
      return;
    }
    final hasil = await Navigator.pushNamed(context, ruteFormAbsen);
    if (!mounted) {
      return;
    }
    if (hasil is Kehadiran) {
      _tambah(hasil);
    }
  }

  void _tambah(Kehadiran baru) {
    setState(() {
      _daftar.insert(0, baru); // terbaru di atas
    });
    _tampilkanPesan('Absen masuk ${baru.masuk} dicatat (menunggu kirim).');
  }

  // ---------------- UPDATE ----------------
  // Absen pulang: objek lama diganti objek baru pada posisi yang ditemukan lewat id.
  void _absenPulang(String id) {
    setState(() {
      final index = _daftar.indexWhere((d) => d.id == id);
      if (index != -1) {
        _daftar[index] = _daftar[index].copyWith(pulang: jamSekarang());
      }
    });
    _tampilkanPesan('Absen pulang dicatat.');
  }

  // Simulasi sinkronisasi: seluruh data "Menunggu kirim" menjadi "Terkirim".
  void _sinkronkan() {
    final jumlah = _jumlahMenunggu;
    if (jumlah == 0) {
      _tampilkanPesan('Tidak ada data yang menunggu kirim.');
      return;
    }
    setState(() {
      final diperbarui = _daftar
          .map((d) => d.menungguKirim ? d.copyWith(sinkron: statusTerkirim) : d)
          .toList();
      _daftar
        ..clear()
        ..addAll(diperbarui);
    });
    _tampilkanPesan('$jumlah absen terkirim (simulasi).');
  }

  // ---------------- DELETE ----------------
  void _hapus(String id) {
    setState(() {
      _daftar.removeWhere((d) => d.id == id);
    });
  }

  // Konfirmasi dahulu karena penghapusan bersifat permanen.
  Future<void> _konfirmasiHapus(Kehadiran data) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus catatan absen?'),
        content: Text(
          'Catatan absen ${data.tanggal} di ${data.lokasi} akan dihapus.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (!mounted) {
      return;
    }
    if (yakin == true) {
      _hapus(data.id);
      _tampilkanPesan('Catatan absen dihapus.');
    }
  }

  // ---------------- READ ----------------
  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Absensi Pekerja DAMRI'),
        actions: [
          IconButton(
            icon: const Icon(Icons.cloud_upload),
            tooltip: 'Kirim data tertunda (simulasi)',
            onPressed: _sinkronkan,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RingkasanHariIni(ringkasan: _teksHariIni),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Riwayat kehadiran', style: teks.titleMedium),
                Text(
                  '${_daftar.length} data  •  $_jumlahMenunggu menunggu kirim',
                  style: teks.bodySmall,
                ),
              ],
            ),
          ),
          Expanded(
            child: _daftar.isEmpty
                ? const KeadaanKosong()
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: _daftar.length,
                    itemBuilder: (context, index) {
                      final item = _daftar[index];
                      return ItemKehadiran(
                        data: item,
                        // Aksi hanya tersedia bila relevan untuk data tersebut.
                        onPulang: item.sudahPulang
                            ? null
                            : () => _absenPulang(item.id),
                        onHapus: item.menungguKirim
                            ? () => _konfirmasiHapus(item)
                            : null,
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaFormAbsen,
        icon: const Icon(Icons.fingerprint),
        label: const Text('Absen Masuk'),
      ),
    );
  }
}

// Ringkasan hari ini: judul tebal, keterangan lebih kecil.
class RingkasanHariIni extends StatelessWidget {
  const RingkasanHariIni({super.key, required this.ringkasan});

  final String ringkasan;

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
              tanggalSekarang(),
              style: teks.bodyMedium?.copyWith(color: skema.onPrimaryContainer),
            ),
            const SizedBox(height: 8),
            Text(
              ringkasan,
              style: teks.bodySmall?.copyWith(color: skema.onPrimaryContainer),
            ),
          ],
        ),
      ),
    );
  }
}

// Satu item riwayat. Tombol aksi hanya tampil bila callback-nya diisi.
class ItemKehadiran extends StatelessWidget {
  const ItemKehadiran({
    super.key,
    required this.data,
    this.onPulang,
    this.onHapus,
  });

  final Kehadiran data;
  final VoidCallback? onPulang;
  final VoidCallback? onHapus;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;
    final terkirim = data.sinkron == statusTerkirim;
    final pulang = data.pulang ?? '--:--';

    // Warna status dari tema dengan ternary, bukan ditulis langsung.
    final Color warnaStatus = data.status == statusHadir
        ? skema.primary
        : data.status == statusTerlambat
        ? skema.error
        : skema.secondary;

    final aksi = <Widget>[
      if (onPulang != null)
        TextButton.icon(
          onPressed: onPulang,
          icon: const Icon(Icons.logout),
          label: const Text('Absen Pulang'),
        ),
      if (onHapus != null)
        TextButton.icon(
          onPressed: onHapus,
          icon: const Icon(Icons.delete_outline),
          label: const Text('Hapus'),
        ),
    ];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Column(
        children: [
          ListTile(
            isThreeLine: true,
            leading: Icon(
              terkirim ? Icons.cloud_done : Icons.cloud_off,
              color: terkirim ? skema.primary : skema.tertiary,
            ),
            title: Text(data.tanggal, style: teks.titleMedium),
            subtitle: Text(
              '${data.lokasi}  •  Masuk ${data.masuk}  •  '
              'Pulang $pulang\n${data.sinkron}',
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
          if (aksi.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: aksi,
              ),
            ),
        ],
      ),
    );
  }
}

// Keadaan kosong: tampil bila seluruh data dihapus.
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
              'Tekan tombol "Absen Masuk" untuk mencatat kehadiran.',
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
// Form absen masuk (Create). Tanggal, jam, status, dan id dibuat oleh sistem;
// pengguna hanya mengisi lokasi kerja.
// ---------------------------------------------------------------------------
class HalamanFormAbsen extends StatefulWidget {
  const HalamanFormAbsen({super.key});

  @override
  State<HalamanFormAbsen> createState() => _HalamanFormAbsenState();
}

class _HalamanFormAbsenState extends State<HalamanFormAbsen> {
  final _formKey = GlobalKey<FormState>();
  final _lokasiController = TextEditingController();

  @override
  void dispose() {
    _lokasiController.dispose();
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

  // Urutan: validasi -> buat data -> kembali membawa data (setState ada di layar daftar).
  void _simpan() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final masuk = jamSekarang();
    final baru = Kehadiran(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      tanggal: tanggalSekarang(),
      lokasi: _lokasiController.text.trim(),
      masuk: masuk,
      pulang: null,
      status: masuk.compareTo(batasJamMasuk) > 0
          ? statusTerlambat
          : statusHadir,
      sinkron: statusMenunggu,
    );
    Navigator.pop(context, baru);
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Absen Masuk')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Tanggal dan jam masuk dicatat otomatis saat Anda menekan Simpan.',
              style: teks.bodyMedium,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _lokasiController,
              decoration: const InputDecoration(
                labelText: 'Lokasi kerja',
                hintText: 'mis. Pool Pupar',
                border: OutlineInputBorder(),
              ),
              validator: _validasiLokasi,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _simpan,
                    child: const Text('Simpan'),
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
