import 'package:app_multi_ecrans_avec_navigation/widgets/stat_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('StatCard', () {
    testWidgets('renders value, label and icon', (tester) async {
      await pumpWidget(
        tester,
        const StatCard(
          icon: Icons.menu_book_rounded,
          value: '42',
          label: 'Recettes',
          color: Colors.orange,
        ),
      );

      expect(find.text('42'), findsOneWidget);
      expect(find.text('Recettes'), findsOneWidget);
      expect(find.byIcon(Icons.menu_book_rounded), findsOneWidget);
    });
  });
}
