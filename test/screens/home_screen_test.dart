import 'package:app_multi_ecrans_avec_navigation/providers/recipes_provider.dart';
import 'package:app_multi_ecrans_avec_navigation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('HomeScreen', () {
    testWidgets('renders the welcome dashboard', (tester) async {
      await pumpScreen(
        tester,
        const HomeScreen(),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
        size: const Size(800, 1600),
      );

      expect(find.text('Bienvenue !'), findsOneWidget);
      expect(find.text('Recettes populaires'), findsOneWidget);
      expect(find.text('Explorer par catégorie'), findsOneWidget);
      expect(find.textContaining('recettes à découvrir'), findsOneWidget);
    });

    testWidgets('renders the three statistic cards', (tester) async {
      await pumpScreen(
        tester,
        const HomeScreen(),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
        size: const Size(800, 1600),
      );

      expect(find.text('Recettes'), findsWidgets);
      expect(find.text('Pays'), findsWidgets);
      expect(find.text('Catégories'), findsWidgets);
    });

    testWidgets('shows the add-recipe action button', (tester) async {
      await pumpScreen(
        tester,
        const HomeScreen(),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
        size: const Size(800, 1600),
      );

      expect(find.text('Ajouter'), findsOneWidget);
    });
  });
}
