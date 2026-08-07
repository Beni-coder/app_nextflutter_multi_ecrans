import 'package:app_multi_ecrans_avec_navigation/providers/favorites_provider.dart';
import 'package:app_multi_ecrans_avec_navigation/widgets/favorite_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('FavoriteToggle', () {
    testWidgets('compact toggle reflects the provider state', (tester) async {
      final favorites = FavoritesProvider();
      await pumpWidget(
        tester,
        const FavoriteToggle(recipeId: 'bissap', compact: true),
        providers: [ChangeNotifierProvider.value(value: favorites)],
      );

      // Initially not a favorite -> outlined heart.
      expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);

      await tester.tap(find.byIcon(Icons.favorite_border_rounded));
      await tester.pumpAndSettle();

      // Now a favorite -> filled heart.
      expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
      expect(favorites.isFavorite('bissap'), isTrue);
    });

    testWidgets('shows the correct snackbar message', (tester) async {
      final favorites = FavoritesProvider();
      await pumpWidget(
        tester,
        const FavoriteToggle(recipeId: 'bissap', compact: true),
        providers: [ChangeNotifierProvider.value(value: favorites)],
      );

      await tester.tap(find.byIcon(Icons.favorite_border_rounded));
      await tester.pumpAndSettle();

      expect(find.text('Ajouté aux favoris'), findsOneWidget);
    });

    testWidgets('non-compact toggle renders a labelled button', (tester) async {
      await pumpWidget(
        tester,
        const FavoriteToggle(recipeId: 'bissap'),
        providers: [ChangeNotifierProvider(create: (_) => FavoritesProvider())],
      );

      expect(find.text('Ajouter aux favoris'), findsOneWidget);
    });
  });
}
