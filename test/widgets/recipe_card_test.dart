import 'package:app_multi_ecrans_avec_navigation/widgets/recipe_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_test_app.dart';
import '../helpers/test_recipes.dart';

void main() {
  group('RecipeCard', () {
    testWidgets('renders name, country, time, servings and rating',
        (tester) async {
      await pumpWidget(tester, RecipeCard(recipe: sampleRecipe));

      expect(find.text('Test Mafé'), findsOneWidget);
      expect(find.text('Mali'), findsOneWidget);
      expect(find.text('30 min'), findsOneWidget); // 10 + 20
      expect(find.text('4 pers.'), findsOneWidget);
      expect(find.text('4.5'), findsOneWidget);
    });

    testWidgets('shows the category badge', (tester) async {
      await pumpWidget(tester, RecipeCard(recipe: sampleRecipe));
      expect(find.text('Plat principal'), findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      var taps = 0;
      await pumpWidget(
        tester,
        RecipeCard(recipe: sampleRecipe, onTap: () => taps++),
      );

      await tester.tap(find.text('Test Mafé'));
      await tester.pumpAndSettle();

      expect(taps, 1);
    });

    testWidgets('renders a trailing widget when provided', (tester) async {
      await pumpWidget(
        tester,
        RecipeCard(
          recipe: sampleRecipe,
          trailing: const Icon(Icons.bookmark),
        ),
      );

      expect(find.byIcon(Icons.bookmark), findsOneWidget);
    });
  });
}
