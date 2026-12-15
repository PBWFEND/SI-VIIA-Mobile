import 'package:flutter/material.dart';

import 'halaman-api.dart';
import 'halaman_integrasi.dart';
import 'pages/halaman_pindai_buku.dart';

void main() {
  runApp(const SiRakusApp());
}

class SiRakusApp extends StatelessWidget {
  const SiRakusApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme =
        ColorScheme.fromSeed(seedColor: Colors.deepPurple);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: colorScheme.outlineVariant),
    );

    return MaterialApp(
      title: 'SI RAKUS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          centerTitle: false,
          backgroundColor: colorScheme.surface,
          foregroundColor: colorScheme.onSurface,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: colorScheme.surfaceContainerLowest,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: inputBorder,
          enabledBorder: inputBorder,
          focusedBorder: inputBorder.copyWith(
            borderSide: BorderSide(
              color: colorScheme.primary,
              width: 2,
            ),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
        ),
      ),
      home: const BerandaSiRakus(),
    );
  }
}

class BerandaSiRakus extends StatelessWidget {
  const BerandaSiRakus({super.key});

  /// Membuka scanner. Jika scan berhasil, katalog dibuka dengan
  /// kode barcode langsung terisi pada kolom pencarian.
  Future<void> _bukaPemindai(BuildContext context) async {
    final kode = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => const HalamanPindaiBuku(),
      ),
    );

    if (!context.mounted || kode == null || kode.trim().isEmpty) return;

    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => HalamanApi(kodeAwal: kode.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SI RAKUS'),
        centerTitle: false,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Gunakan dua kolom ketika ruang tersedia minimal 720 piksel.
          final bool duaKolom = constraints.maxWidth >= 720;
          final double paddingHorizontal =
              constraints.maxWidth < 480 ? 16 : 24;

          final menuModul = <Widget>[
            _MenuModulCard(
              icon: Icons.menu_book_outlined,
              title: 'Katalog Buku — Tugas 9',
              description:
                  'Mengambil katalog dari REST API, mencari buku, dan mengirim data contoh menggunakan POST.',
              buttonLabel: 'Buka Katalog',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const HalamanApi(),
                  ),
                );
              },
            ),
            _MenuModulCard(
              icon: Icons.hub_outlined,
              title: 'Integrasi Data — Tugas 10',
              description:
                  'Menggabungkan data pengguna dan aktivitas simulasi berdasarkan userId.',
              buttonLabel: 'Buka Integrasi',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const HalamanIntegrasi(),
                  ),
                );
              },
            ),
            _MenuModulCard(
              icon: Icons.qr_code_scanner,
              title: 'Pindai Barcode — Tugas 11',
              description:
                  'Memindai barcode/QR, lalu mengirim hasilnya ke pencarian katalog Tugas 9.',
              buttonLabel: 'Buka Pemindai',
              onPressed: () => _bukaPemindai(context),
            ),
          ];

          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    paddingHorizontal,
                    24,
                    paddingHorizontal,
                    24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sistem Rak Kampus',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Pilih modul yang ingin dibuka. Setiap modul menunjukkan '
                        'hasil pengembangan SI RAKUS dari Tugas 9 sampai Tugas 11.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 24),
                      GridView.count(
                        crossAxisCount: duaKolom ? 2 : 1,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        mainAxisExtent: duaKolom ? 210 : 184,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: menuModul,
                      ),
                      const SizedBox(height: 16),
                      Card(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        child: const Padding(
                          padding: EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.info_outline),
                              SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Catatan: katalog dan integrasi menggunakan API '
                                  'simulasi, bukan Libsys. Agar barcode ditemukan, '
                                  'data buku pada API harus memiliki kodeBarcode '
                                  'yang sama dengan hasil pemindaian.',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MenuModulCard extends StatelessWidget {
  const _MenuModulCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Tooltip(
                  message: title,
                  child: Icon(
                    icon,
                    size: 28,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonal(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(48, 48),
                ),
                onPressed: onPressed,
                child: Text(buttonLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
