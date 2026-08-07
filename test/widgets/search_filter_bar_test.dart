import 'package:app_multi_ecrans_avec_navigation/models/recipe.dart';
import 'package:app_multi_ecrans_avec_navigation/widgets/search_filter_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('SearchFilterBar', () {
    testWidgets('renders the "Tous" chip and every category', (tester) async {
      await pumpWidget(
        tester,
        SearchFilterBar(
          query: '',
          selectedCategory: null,
          onChanged: (_) {},
          onCategorySelected: (_) {},
        ),
        size: const Size(1200, 800),
      );

      expect(find.text('Tous'), findsOneWidget);
      for (final category in RecipeCategory.values) {
        expect(find.text(category.label), findsOneWidget);
      }
    });

    testWidgets('forwards text changes through onChanged', (tester) async {
      String? captured;
      await pumpWidget(
        tester,
        SearchFilterBar(
          query: '',
          selectedCategory: null,
          onChanged: (value) => captured = value,
          onCategorySelected: (_) {},
        ),
      );

      await tester.enterText(find.byType(TextField), 'mafé');
      await tester.pump();

      expect(captured, 'mafé');
    });

    testWidgets('clear button resets the query through onChanged', (
      tester,
    ) async {
      String? captured;
      await pumpWidget(
        tester,
        SearchFilterBar(
          query: 'abc',
          selectedCategory: null,
          onChanged: (value) => captured = value,
          onCategorySelected: (_) {},
        ),
      );

      expect(find.byIcon(Icons.clear_rounded), findsOneWidget);
      await tester.tap(find.byIcon(Icons.clear_rounded));
      await tester.pumpAndSettle();

      expect(captured, '');
    });

    testWidgets('tapping "Tous" selects the null category', (tester) async {
      RecipeCategory? captured = RecipeCategory.dessert;
      await pumpWidget(
        tester,
        SearchFilterBar(
          query: '',
          selectedCategory: null,
          onChanged: (_) {},
          onCategorySelected: (value) => captured = value,
        ),
        size: const Size(1200, 800),
      );

      await tester.tap(find.text('Tous'));
      await tester.pumpAndSettle();

      expect(captured, isNull);
    });

    testWidgets('tapping a category chip selects it', (tester) async {
      RecipeCategory? captured;
      await pumpWidget(
        tester,
        SearchFilterBar(
          query: '',
          selectedCategory: null,
          onChanged: (_) {},
          onCategorySelected: (value) => captured = value,
        ),
        size: const Size(1200, 800),
      );

      await tester.tap(find.text('Plat principal'));
      await tester.pumpAndSettle();

      expect(captured, RecipeCategory.platPrincipal);
    });

    testWidgets('tapping the selected category again deselects it', (
      tester,
    ) async {
      RecipeCategory? captured = RecipeCategory.boisson;
      await pumpWidget(
        tester,
        SearchFilterBar(
          query: '',
          selectedCategory: RecipeCategory.boisson,
          onChanged: (_) {},
          onCategorySelected: (value) => captured = value,
        ),
        size: const Size(1200, 800),
      );

      await tester.tap(find.text('Boisson'));
      await tester.pumpAndSettle();

      expect(captured, isNull);
    });
  });
}
