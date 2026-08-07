import 'package:app_multi_ecrans_avec_navigation/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('SectionHeader', () {
    testWidgets('renders title and subtitle', (tester) async {
      await pumpWidget(
        tester,
        const SectionHeader(
          title: 'Populaires',
          subtitle: 'Les mieux notées',
        ),
      );

      expect(find.text('Populaires'), findsOneWidget);
      expect(find.text('Les mieux notées'), findsOneWidget);
    });

    testWidgets('renders and triggers the action', (tester) async {
      var taps = 0;
      await pumpWidget(
        tester,
        SectionHeader(
          title: 'Titre',
          actionLabel: 'Voir tout',
          onAction: () => taps++,
        ),
      );

      expect(find.text('Voir tout'), findsOneWidget);
      await tester.tap(find.text('Voir tout'));
      await tester.pumpAndSettle();

      expect(taps, 1);
    });

    testWidgets('hides the action when no label is provided',
        (tester) async {
      await pumpWidget(
        tester,
        const SectionHeader(title: 'Titre'),
      );

      expect(find.byType(TextButton), findsNothing);
    });
  });
}
