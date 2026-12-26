
import 'package:flutter_test/flutter_test.dart';
import 'package:si_faskam_app/main.dart';

void main() {
  testWidgets('SI-FASKAM berhasil ditampilkan', (WidgetTester tester) async {
    await tester.pumpWidget(const SiFaskamApp());

    expect(find.text('SI-FASKAM'), findsOneWidget);
    expect(find.text('Daftar Pengaduan'), findsOneWidget);
    expect(find.text('Buat Pengaduan'), findsOneWidget);
  });
}
