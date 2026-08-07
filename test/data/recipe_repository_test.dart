import 'package:app_multi_ecrans_avec_navigation/data/recipe_repository.dart';
import 'package:app_multi_ecrans_avec_navigation/models/recipe.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RecipeRepository.all', () {
    test('returns a non-empty catalogue', () {
      expect(RecipeRepository.all(), isNotEmpty);
    });

    test('returns recipes sorted alphabetically by name', () {
      final recipes = RecipeRepository.all();
      for (var i = 1; i < recipes.length; i++) {
        final prev = recipes[i - 1].name.toLowerCase();
        final current = recipes[i].name.toLowerCase();
        expect(prev.compareTo(current), lessThanOrEqualTo(0));
      }
    });

    test('returns a copy: mutating it does not affect later calls', () {
      final first = RecipeRepository.all();
      final lengthBefore = first.length;
      first.clear();
      final second = RecipeRepository.all();
      expect(second.length, lengthBefore,
          reason: 'The internal catalogue must not be mutated.');
    });
  });

  group('RecipeRepository.byId', () {
    test('finds a known recipe by id', () {
      final recipe = RecipeRepository.byId('bissap');
      expect(recipe, isNotNull);
      expect(recipe!.name, 'Bissap');
      expect(recipe.country, 'Sénégal');
    });

    test('returns null for an unknown id', () {
      expect(RecipeRepository.byId('does-not-exist'), isNull);
    });
  });

  group('RecipeRepository.search', () {
    test('empty query returns the whole catalogue', () {
      expect(
        RecipeRepository.search(query: '', category: null).length,
        RecipeRepository.all().length,
      );
    });

    test('query matches the name (case-insensitive)', () {
      final results = RecipeRepository.search(query: 'thiéb', category: null);
      expect(results, hasLength(1));
      expect(results.single.name, 'Thiéboudiène');
    });

    test('query matches the country', () {
      final results =
          RecipeRepository.search(query: 'sénégal', category: null);
      expect(results, isNotEmpty);
      expect(results.every((r) => r.country == 'Sénégal'), isTrue);
    });

    test('query matches the category label', () {
      final results =
          RecipeRepository.search(query: 'boisson', category: null);
      expect(results, isNotEmpty);
      expect(results.every((r) => r.category == RecipeCategory.boisson),
          isTrue);
    });

    test('category filter restricts the results', () {
      final results = RecipeRepository.search(
        query: '',
        category: RecipeCategory.dessert,
      );
      expect(results, isNotEmpty);
      expect(results.every((r) => r.category == RecipeCategory.dessert),
          isTrue);
    });

    test('combined query and category filter', () {
      final results = RecipeRepository.search(
        query: 'bissap',
        category: RecipeCategory.boisson,
      );
      expect(results, hasLength(1));
      expect(results.single.id, 'bissap');
    });

    test('query that matches nothing returns an empty list', () {
      final results =
          RecipeRepository.search(query: 'zzzzzintrouvable', category: null);
      expect(results, isEmpty);
    });

    test('whitespace-only query behaves like an empty query', () {
      expect(
        RecipeRepository.search(query: '   ', category: null).length,
        RecipeRepository.all().length,
      );
    });
  });

  group('RecipeRepository.countries', () {
    test('returns sorted, distinct, non-empty list of countries', () {
      final countries = RecipeRepository.countries();
      expect(countries, isNotEmpty);
      expect(countries.toSet().length, countries.length,
          reason: 'countries must be distinct');
      for (var i = 1; i < countries.length; i++) {
        expect(
          countries[i - 1].compareTo(countries[i]),
          lessThanOrEqualTo(0),
        );
      }
    });

    test('contains known countries', () {
      final countries = RecipeRepository.countries();
      expect(countries, containsAll(['Sénégal', 'Mali', 'Cameroun']));
    });
  });
}
