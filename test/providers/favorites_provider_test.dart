import 'package:app_multi_ecrans_avec_navigation/providers/favorites_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FavoritesProvider', () {
    test('starts empty', () {
      final provider = FavoritesProvider();
      expect(provider.favoriteIds, isEmpty);
      expect(provider.recipes, isEmpty);
      expect(provider.isFavorite('bissap'), isFalse);
    });

    test('toggle adds a favorite and notifies listeners', () {
      final provider = FavoritesProvider();
      var notifications = 0;
      provider.addListener(() => notifications++);

      provider.toggle('bissap');

      expect(notifications, 1);
      expect(provider.isFavorite('bissap'), isTrue);
      expect(provider.favoriteIds, ['bissap']);
      expect(provider.recipes, hasLength(1));
      expect(provider.recipes.single.id, 'bissap');
    });

    test('toggle removes an existing favorite and notifies listeners', () {
      final provider = FavoritesProvider()..toggle('bissap');
      var notifications = 0;
      provider.addListener(() => notifications++);

      provider.toggle('bissap');

      expect(notifications, 1);
      expect(provider.isFavorite('bissap'), isFalse);
      expect(provider.favoriteIds, isEmpty);
      expect(provider.recipes, isEmpty);
    });

    test('recipes are sorted alphabetically by name', () {
      final provider = FavoritesProvider()
        ..toggle('yassa-poulet')
        ..toggle('bissap');

      final names = provider.recipes.map((r) => r.name).toList();
      expect(names, ['Bissap', 'Yassa Poulet']);
    });

    test(
      'favorite ids with no matching recipe are filtered out of recipes',
      () {
        final provider = FavoritesProvider()..toggle('unknown-id');

        expect(provider.favoriteIds, ['unknown-id']);
        expect(provider.recipes, isEmpty);
      },
    );

    test('favoriteIds is unmodifiable', () {
      final provider = FavoritesProvider()..toggle('bissap');
      expect(() => provider.favoriteIds.add('x'), throwsUnsupportedError);
    });
  });
}
