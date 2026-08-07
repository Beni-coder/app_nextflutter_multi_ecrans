import 'package:app_multi_ecrans_avec_navigation/providers/recipes_provider.dart';
import 'package:app_multi_ecrans_avec_navigation/screens/add_recipe_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('AddRecipeScreen validation', () {
    testWidgets('shows validation errors on empty submit', (tester) async {
      await pumpScreen(
        tester,
        const AddRecipeScreen(),
        providers: [ChangeNotifierProvider(create: (_) => RecipesProvider())],
        size: const Size(800, 1600),
      );

      await tester.ensureVisible(find.byKey(const ValueKey('submit_recipe')));
      await tester.tap(find.byKey(const ValueKey('submit_recipe')));
      await tester.pumpAndSettle();

      expect(
        find.text('Veuillez corriger les champs en rouge.'),
        findsOneWidget,
      );
      expect(find.text('Veuillez renseigner le nom.'), findsOneWidget);
      expect(find.text('Veuillez renseigner le pays.'), findsOneWidget);
      expect(find.text('Veuillez renseigner la description.'), findsOneWidget);
      expect(
        find.text('Indiquez au moins 2 ingrédients (un par ligne).'),
        findsOneWidget,
      );
      expect(
        find.text('Décrivez au moins 2 étapes (une par ligne).'),
        findsOneWidget,
      );
    });

    testWidgets(
      'a fully filled valid form is published and navigates to the detail',
      (tester) async {
        final provider = RecipesProvider();
        final countBefore = provider.recipes.length;

        final router = GoRouter(
          initialLocation: '/add',
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => const Scaffold(body: Text('HOME')),
            ),
            GoRoute(path: '/add', builder: (_, _) => const AddRecipeScreen()),
            GoRoute(
              path: '/recipe/:id',
              builder: (_, state) =>
                  Scaffold(body: Text('DETAIL-${state.pathParameters['id']}')),
            ),
          ],
        );

        tester.view.physicalSize = const Size(800, 1600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          ChangeNotifierProvider<RecipesProvider>.value(
            value: provider,
            child: MaterialApp.router(routerConfig: router),
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(const ValueKey('field_name')),
          'Plat Valide',
        );
        await tester.enterText(
          find.byKey(const ValueKey('field_country')),
          'Testland',
        );
        await tester.enterText(
          find.byKey(const ValueKey('field_description')),
          'Une description suffisamment longue pour etre valide.',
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

        // The recipe was added to the provider.
        expect(provider.recipes.length, countBefore + 1);

        // We navigated to the detail of the freshly created recipe.
        expect(find.text('Recette publiée avec succès !'), findsOneWidget);
        expect(
          find.byWidgetPredicate(
            (w) => w is Text && (w.data ?? '').startsWith('DETAIL-user-'),
          ),
          findsOneWidget,
        );
      },
    );
  });
}
