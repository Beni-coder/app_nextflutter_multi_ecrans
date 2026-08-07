import 'package:app_multi_ecrans_avec_navigation/data/recipe_repository.dart';
import 'package:app_multi_ecrans_avec_navigation/models/recipe.dart';
import 'package:app_multi_ecrans_avec_navigation/providers/recipes_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RecipesProvider', () {
    test('is seeded with the whole built-in catalogue', () {
      final provider = RecipesProvider();
      expect(
        provider.recipes.length,
        const InMemoryRecipeRepository().all().length,
      );
    });

    test('recipes getter is unmodifiable', () {
      final provider = RecipesProvider();
      expect(
        () => provider.recipes.add(provider.recipes.first),
        throwsUnsupportedError,
      );
    });

    test('byId finds a known recipe and returns null otherwise', () {
      final provider = RecipesProvider();
      expect(provider.byId('bissap')?.name, 'Bissap');
      expect(provider.byId('unknown'), isNull);
    });

    test('search filters by query and category', () {
      final provider = RecipesProvider();
      final boissons = provider.search(
        query: '',
        category: RecipeCategory.boisson,
      );
      expect(boissons, isNotEmpty);
      expect(
        boissons.every((r) => r.category == RecipeCategory.boisson),
        isTrue,
      );

      final thiieb = provider.search(query: 'thiéb', category: null);
      expect(thiieb, hasLength(1));
      expect(thiieb.single.name, 'Thiéboudiène');
    });

    group('add', () {
      test('appends a recipe and notifies listeners', () {
        final provider = RecipesProvider();
        final countBefore = provider.recipes.length;
        var notifications = 0;
        provider.addListener(() => notifications++);

        final added = provider.add(
          name: 'Mon Mafé',
          country: 'Test',
          category: RecipeCategory.platPrincipal,
          description: 'description',
          ingredients: ['a', 'b'],
          steps: ['s1', 's2'],
          prepTimeMinutes: 5,
          cookTimeMinutes: 10,
          servings: 2,
          difficulty: RecipeDifficulty.facile,
          emoji: '🍲',
          colorValue: 0xFF112233,
        );

        expect(notifications, 1);
        expect(provider.recipes.length, countBefore + 1);
        expect(added.id, startsWith('user-'));
        expect(provider.byId(added.id), isNotNull);
      });

      test('new recipe is searchable by its name', () {
        final provider = RecipesProvider();
        final added = provider.add(
          name: 'Plat Très Spécial',
          country: 'Test',
          category: RecipeCategory.dessert,
          description: 'description',
          ingredients: ['a', 'b'],
          steps: ['s1', 's2'],
          prepTimeMinutes: 1,
          cookTimeMinutes: 2,
          servings: 3,
          difficulty: RecipeDifficulty.moyen,
          emoji: '🍰',
          colorValue: 0xFF000000,
        );

        final results = provider.search(query: 'très spécial', category: null);
        expect(results.single.id, added.id);
      });

      test('falls back to a default emoji when none is provided', () {
        final provider = RecipesProvider();
        final added = provider.add(
          name: 'Sans emoji',
          country: 'Test',
          category: RecipeCategory.boisson,
          description: 'description',
          ingredients: ['a', 'b'],
          steps: ['s1', 's2'],
          prepTimeMinutes: 1,
          cookTimeMinutes: 1,
          servings: 1,
          difficulty: RecipeDifficulty.facile,
          emoji: '',
          colorValue: 0xFF000000,
        );
        expect(added.emoji, '🍴');
      });

      test('stores all provided fields correctly', () {
        final provider = RecipesProvider();
        final added = provider.add(
          name: 'Complet',
          country: 'Pays',
          category: RecipeCategory.entree,
          description: 'Une bonne description.',
          ingredients: ['i1', 'i2', 'i3'],
          steps: ['e1', 'e2'],
          prepTimeMinutes: 7,
          cookTimeMinutes: 9,
          servings: 5,
          difficulty: RecipeDifficulty.difficile,
          emoji: '🥗',
          colorValue: 0x11223344,
          isVegetarian: true,
        );

        expect(added.category, RecipeCategory.entree);
        expect(added.difficulty, RecipeDifficulty.difficile);
        expect(added.prepTimeMinutes, 7);
        expect(added.cookTimeMinutes, 9);
        expect(added.totalTimeMinutes, 16);
        expect(added.servings, 5);
        expect(added.ingredients, ['i1', 'i2', 'i3']);
        expect(added.steps, ['e1', 'e2']);
        expect(added.isVegetarian, isTrue);
        expect(added.rating, 0);
      });
    });
  });
}
