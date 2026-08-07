import 'package:app_multi_ecrans_avec_navigation/app.dart';
import 'package:app_multi_ecrans_avec_navigation/main.dart';
import 'package:app_multi_ecrans_avec_navigation/widgets/recipe_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// End-to-end integration tests that exercise the real application (GoRouter
/// + providers) on a phone-sized surface.
void main() {
  Future<void> bootApp(
    WidgetTester tester, {
    Size size = const Size(420, 900),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(withProviders(const SaveursDAfriqueApp()));
    await tester.pumpAndSettle();
  }

  testWidgets('bottom navigation switches between the main tabs', (
    tester,
  ) async {
    await bootApp(tester);

    expect(find.text('Bienvenue !'), findsOneWidget);

    // Accueil -> Recettes
    await tester.tap(find.byIcon(Icons.restaurant_menu_outlined));
    await tester.pumpAndSettle();
    expect(find.text('16 recettes'), findsOneWidget);

    // Recettes -> Favoris
    await tester.tap(find.byIcon(Icons.favorite_border_rounded));
    await tester.pumpAndSettle();
    expect(find.text("Aucun favori pour l'instant"), findsOneWidget);

    // Favoris -> Reglages
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Apparence'), findsOneWidget);

    // Reglages -> Accueil
    await tester.tap(find.byIcon(Icons.home_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Bienvenue !'), findsOneWidget);
  });

  testWidgets('tapping a recipe opens its detail and can go back', (
    tester,
  ) async {
    await bootApp(tester);

    await tester.tap(find.byType(RecipeCard).first);
    await tester.pumpAndSettle();

    expect(find.text('Ingrédients'), findsOneWidget);
    expect(find.text('Préparation'), findsWidgets);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    expect(find.text('Bienvenue !'), findsOneWidget);
  });

  testWidgets('add recipe form creates a recipe and opens its detail', (
    tester,
  ) async {
    await bootApp(tester);

    await tester.tap(find.text('Ajouter'));
    await tester.pumpAndSettle();
    expect(find.text('Proposer une recette'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('field_name')),
      'Plat Intégration',
    );
    await tester.enterText(
      find.byKey(const ValueKey('field_country')),
      'Testland',
    );
    await tester.enterText(
      find.byKey(const ValueKey('field_description')),
      'Une description assez longue pour etre valide.',
    );
    await tester.enterText(
      find.byKey(const ValueKey('field_ingredients')),
      'ingredient un\ningredient deux',
    );
    await tester.enterText(
      find.byKey(const ValueKey('field_steps')),
      'premiere etape\nseconde etape',
    );

    await tester.ensureVisible(find.byKey(const ValueKey('submit_recipe')));
    await tester.tap(find.byKey(const ValueKey('submit_recipe')));
    await tester.pumpAndSettle();

    expect(find.text('Recette publiée avec succès !'), findsOneWidget);
    expect(find.text('Plat Intégration'), findsOneWidget);
    expect(find.text('Ingrédients'), findsOneWidget);
  });
}
