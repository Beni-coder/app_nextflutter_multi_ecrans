import 'package:app_multi_ecrans_avec_navigation/models/recipe.dart';
import 'package:app_multi_ecrans_avec_navigation/providers/recipes_provider.dart';
import 'package:app_multi_ecrans_avec_navigation/screens/recipes_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('RecipesScreen', () {
    testWidgets('shows the full catalogue count with no filter', (
      tester,
    ) async {
      await pumpScreen(
        tester,
        const RecipesScreen(),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
        size: const Size(1200, 1600),
      );

      expect(find.text('16 recettes'), findsOneWidget);
    });

    testWidgets('displays the empty state for an unmatched search', (
      tester,
    ) async {
      await pumpScreen(
        tester,
        const RecipesScreen(),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
      );

      await tester.enterText(find.byType(TextField), 'zzzzzintrouvable');
      await tester.pumpAndSettle();

      expect(find.text('Aucune recette trouvée'), findsOneWidget);
    });

    testWidgets('filters by name when typing a query', (tester) async {
      await pumpScreen(
        tester,
        const RecipesScreen(),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
      );

      await tester.enterText(find.byType(TextField), 'mafé');
      await tester.pumpAndSettle();

      expect(find.text('1 recette'), findsOneWidget);
      expect(find.text('Mafé'), findsOneWidget);
    });

    testWidgets('filters by category when a chip is selected', (tester) async {
      await pumpScreen(
        tester,
        const RecipesScreen(),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
        size: const Size(1200, 1600),
      );

      final boissonChip = find.descendant(
        of: find.byType(FilterChip),
        matching: find.text('Boisson'),
      );
      await tester.ensureVisible(boissonChip);
      await tester.tap(boissonChip);
      await tester.pumpAndSettle();

      expect(find.textContaining('2 recettes'), findsOneWidget);
      expect(find.text('Bissap'), findsOneWidget);
      expect(find.text('Bouye (Pain de singe)'), findsOneWidget);
    });

    testWidgets('respects an initial category filter', (tester) async {
      await pumpScreen(
        tester,
        const RecipesScreen(initialCategory: RecipeCategory.dessert),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
      );

      expect(find.textContaining('Dessert'), findsWidgets);
    });
  });
}
