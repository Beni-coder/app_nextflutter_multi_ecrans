import 'package:app_multi_ecrans_avec_navigation/providers/favorites_provider.dart';
import 'package:app_multi_ecrans_avec_navigation/screens/favorites_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import '../helpers/pump_test_app.dart';

void main() {
  group('FavoritesScreen', () {
    testWidgets('shows the empty state when there are no favorites', (
      tester,
    ) async {
      await pumpScreen(
        tester,
        const FavoritesScreen(),
        providers: [ChangeNotifierProvider(create: (_) => FavoritesProvider())],
      );

      expect(find.text("Aucun favori pour l'instant"), findsOneWidget);
    });

    testWidgets('lists a recipe once it has been favorited', (tester) async {
      final favorites = FavoritesProvider()..toggle('bissap');

      await pumpScreen(
        tester,
        const FavoritesScreen(),
        providers: [ChangeNotifierProvider.value(value: favorites)],
      );

      expect(find.text('Bissap'), findsOneWidget);
    });

    testWidgets('removes a recipe from the list when unfavorited', (
      tester,
    ) async {
      final favorites = FavoritesProvider()..toggle('yassa-poulet');

      await pumpScreen(
        tester,
        const FavoritesScreen(),
        providers: [ChangeNotifierProvider.value(value: favorites)],
      );
      expect(find.text('Yassa Poulet'), findsOneWidget);

      favorites.toggle('yassa-poulet');
      await tester.pumpAndSettle();

      expect(find.text('Yassa Poulet'), findsNothing);
    });
  });
}
