import 'package:app_multi_ecrans_avec_navigation/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('EmptyState', () {
    testWidgets('renders emoji, title and message', (tester) async {
      await pumpWidget(
        tester,
        const EmptyState(
          emoji: '🔍',
          title: 'Aucun résultat',
          message: 'Essayez une autre recherche.',
        ),
      );

      expect(find.text('🔍'), findsOneWidget);
      expect(find.text('Aucun résultat'), findsOneWidget);
      expect(find.text('Essayez une autre recherche.'), findsOneWidget);
    });

    testWidgets('shows and triggers the optional action', (tester) async {
      var taps = 0;
      await pumpWidget(
        tester,
        EmptyState(
          emoji: '📭',
          title: 'Vide',
          message: 'Rien ici.',
          actionLabel: 'Recharger',
          onAction: () => taps++,
        ),
      );

      expect(find.text('Recharger'), findsOneWidget);
      await tester.tap(find.text('Recharger'));
      await tester.pumpAndSettle();

      expect(taps, 1);
    });

    testWidgets('hides the action when no callback is provided',
        (tester) async {
      await pumpWidget(
        tester,
        const EmptyState(
          emoji: '📭',
          title: 'Vide',
          message: 'Rien ici.',
        ),
      );

      expect(find.byIcon(Icons.refresh_rounded), findsNothing);
    });
  });
}
