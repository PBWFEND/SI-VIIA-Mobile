import 'package:flutter_test/flutter_test.dart';

import 'package:pab_p1_230660221010/main.dart';

void main() {
  testWidgets(
    'SiRuang Kampus berhasil ditampilkan',
    (WidgetTester tester) async {
      await tester.pumpWidget(const SiRuangApp());

      expect(find.byType(SiRuangApp), findsOneWidget);
    },
  );
}