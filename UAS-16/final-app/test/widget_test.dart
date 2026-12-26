import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aplikasi_surat_ukm/main.dart';

void main() {
  testWidgets('Aplikasi Surat UKM dapat ditampilkan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiSurat());

    expect(find.byType(MaterialApp), findsOneWidget);

    await tester.pump(const Duration(seconds: 8));
    await tester.pump();
  });
}
