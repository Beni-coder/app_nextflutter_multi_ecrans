import 'package:app_multi_ecrans_avec_navigation/app.dart';
import 'package:app_multi_ecrans_avec_navigation/main.dart';
import 'package:app_multi_ecrans_avec_navigation/models/recipe.dart';
import 'package:app_multi_ecrans_avec_navigation/providers/recipes_provider.dart';
import 'package:app_multi_ecrans_avec_navigation/widgets/empty_state.dart';
import 'package:app_multi_ecrans_avec_navigation/widgets/search_filter_bar.dart';
import 'package:app_multi_ecrans_avec_navigation/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App boots and shows the home screen', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      withProviders(const SaveursDAfriqueApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Bienvenue !'), findsOneWidget);
    expect(find.text('Recettes populaires'), findsOneWidget);
  });

  testWidgets('SectionHeader renders title, subtitle and action',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SectionHeader(
            title: 'Titre',
            subtitle: 'Sous-titre',
            actionLabel: 'Voir',
            onAction: () {},
          ),
        ),
      ),
    );
    expect(find.text('Titre'), findsOneWidget);
    expect(find.text('Sous-titre'), findsOneWidget);
    expect(find.text('Voir'), findsOneWidget);
  });

  testWidgets('EmptyState renders its message', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: EmptyState(
            emoji: '🔍',
            title: 'Rien',
            message: 'Aucun résultat',
          ),
        ),
      ),
    );
    expect(find.text('Rien'), findsOneWidget);
    expect(find.text('Aucun résultat'), findsOneWidget);
  });

  test('RecipesProvider filters by category and query', () {
    final provider = RecipesProvider();
    expect(provider.recipes, isNotEmpty);

    final onlyBoissons = provider.search(
      query: '',
      category: RecipeCategory.boisson,
    );
    expect(onlyBoissons, isNotEmpty);
    expect(onlyBoissons.every((r) => r.category == RecipeCategory.boisson),
        isTrue);

    final thiieb = provider.search(query: 'thiéb', category: null);
    expect(thiieb, isNotEmpty);
  });

  testWidgets('SearchFilterBar renders without overflow', (tester) async {
    // Narrow width stresses the horizontal chip list (regression guard for
    // the chip label Row overflow seen on Chrome).
    tester.view.physicalSize = const Size(320, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: SearchFilterBar(
              query: '',
              selectedCategory: null,
              onChanged: (_) {},
              onCategorySelected: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // The first chip is always visible and interactable.
    expect(find.text('Tous'), findsOneWidget);
    await tester.tap(find.text('Tous'));
    await tester.pumpAndSettle();
  });
}
