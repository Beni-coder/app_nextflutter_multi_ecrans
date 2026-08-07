import 'package:app_multi_ecrans_avec_navigation/providers/favorites_provider.dart';
import 'package:app_multi_ecrans_avec_navigation/providers/recipes_provider.dart';
import 'package:app_multi_ecrans_avec_navigation/screens/recipe_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('RecipeDetailScreen', () {
    testWidgets('displays the recipe content for a known id', (tester) async {
      await pumpScreen(
        tester,
        const RecipeDetailScreen(recipeId: 'bissap'),
        providers: [
          ChangeNotifierProvider(create: (_) => RecipesProvider()),
          ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ],
        size: const Size(800, 1600),
      );

      expect(find.text('Bissap'), findsOneWidget);
      expect(find.text('Sénégal'), findsWidgets);
      expect(find.text('Ingrédients'), findsOneWidget);
      expect(find.text('Préparation'), findsWidgets);
      expect(find.text("Fleurs d'hibiscus séchées"), findsOneWidget);
    });

    testWidgets('shows the fallback UI for an unknown id', (tester) async {
      await pumpScreen(
        tester,
        const RecipeDetailScreen(recipeId: 'does-not-exist'),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
      );

      expect(find.text('Recette introuvable'), findsOneWidget);
      expect(find.text('Voir les recettes'), findsOneWidget);
    });
  });
}
