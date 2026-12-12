// Tugas 14 PAB: tampilan status yang konsisten di daftar dan detail.
// Nama: Galih Permana Sidik | NIM 230660221002 | SI-VIIA
//
// Status tidak hanya dibedakan lewat warna: setiap status punya ikon dan
// teks, sehingga tetap terbaca bagi pengguna yang sulit membedakan warna.
//
// Bantuan: Claude, menyusun ekstensi ikon dan warna dari ColorScheme.

import 'package:flutter/material.dart';

import '../models/laporan.dart';

extension TampilanStatus on StatusLaporan {
  IconData get ikon {
    switch (this) {
      case StatusLaporan.menunggu:
        return Icons.hourglass_empty;
      case StatusLaporan.diproses:
        return Icons.build_circle_outlined;
      case StatusLaporan.selesai:
        return Icons.check_circle_outline;
    }
  }

  Color latar(ColorScheme s) {
    switch (this) {
      case StatusLaporan.menunggu:
        return s.tertiaryContainer;
      case StatusLaporan.diproses:
        return s.secondaryContainer;
      case StatusLaporan.selesai:
        return s.primaryContainer;
    }
  }

  Color isi(ColorScheme s) {
    switch (this) {
      case StatusLaporan.menunggu:
        return s.onTertiaryContainer;
      case StatusLaporan.diproses:
        return s.onSecondaryContainer;
      case StatusLaporan.selesai:
        return s.onPrimaryContainer;
    }
  }
}

class ChipStatus extends StatelessWidget {
  const ChipStatus(this.status, {super.key});

  final StatusLaporan status;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: status.latar(skema),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.ikon, size: 16, color: status.isi(skema)),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyle(color: status.isi(skema), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

String formatTanggal(DateTime d) {
  final hari = d.day.toString().padLeft(2, '0');
  final bulan = d.month.toString().padLeft(2, '0');
  return '$hari/$bulan/${d.year}';
}
