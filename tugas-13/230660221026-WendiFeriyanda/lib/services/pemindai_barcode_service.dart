import 'dart:async';

import 'package:mobile_scanner/mobile_scanner.dart';

/// Service untuk mengatur pemindai barcode buku.
///
/// Service mengelola controller, mengubah hasil barcode menjadi String,
/// mengembalikan null ketika dibatalkan, dan meneruskan error ke pemanggil.
class PemindaiBarcodeService {
  PemindaiBarcodeService()
      : controller = MobileScannerController(
          detectionSpeed: DetectionSpeed.noDuplicates,
          formats: const [
            BarcodeFormat.ean13,
            BarcodeFormat.ean8,
            BarcodeFormat.code128,
            BarcodeFormat.qrCode,
          ],
        );

  final MobileScannerController controller;
  Completer<String?>? _hasilScan;

  /// Memulai sesi menunggu hasil scan.
  /// Panggil sebelum menampilkan/menjalankan kamera.
  Future<String?> pindai() {
    if (_hasilScan != null && !_hasilScan!.isCompleted) {
      return _hasilScan!.future;
    }

    _hasilScan = Completer<String?>();
    return _hasilScan!.future;
  }

  /// Menerima hasil deteksi dari widget MobileScanner.
  void terimaHasil(BarcodeCapture hasil) {
    if (_hasilScan == null || _hasilScan!.isCompleted) return;

    for (final barcode in hasil.barcodes) {
      final nilai = barcode.rawValue?.trim();
      if (nilai != null && nilai.isNotEmpty) {
        _hasilScan!.complete(nilai);
        return;
      }
    }
  }

  /// Menyelesaikan sesi dengan null ketika pengguna membatalkan.
  void batalkan() {
    if (_hasilScan != null && !_hasilScan!.isCompleted) {
      _hasilScan!.complete(null);
    }
  }

  /// Meneruskan error kamera/package kepada halaman.
  void laporkanError(Object error, [StackTrace? stackTrace]) {
    if (_hasilScan != null && !_hasilScan!.isCompleted) {
      _hasilScan!.completeError(error, stackTrace ?? StackTrace.current);
    }
  }

  Future<void> mulaiKamera() => controller.start();

  Future<void> hentikanKamera() => controller.stop();

  Future<void> tutup() => controller.dispose();
}
