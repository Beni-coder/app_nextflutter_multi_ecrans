import 'package:app_multi_ecrans_avec_navigation/models/recipe.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_recipes.dart';

void main() {
  group('RecipeCategory', () {
    test('exposes localized labels and emojis', () {
      expect(RecipeCategory.platPrincipal.label, 'Plat principal');
      expect(RecipeCategory.platPrincipal.emoji, '🍽️');
      expect(RecipeCategory.accompagnement.label, 'Accompagnement');
      expect(RecipeCategory.boisson.label, 'Boisson');
      expect(RecipeCategory.values.length, 5);
    });
  });

  group('RecipeDifficulty', () {
    test('exposes localized labels', () {
      expect(RecipeDifficulty.facile.label, 'Facile');
      expect(RecipeDifficulty.moyen.label, 'Moyen');
      expect(RecipeDifficulty.difficile.label, 'Difficile');
    });
  });

  group('Recipe', () {
    test('totalTimeMinutes sums preparation and cooking times', () {
      expect(sampleRecipe.totalTimeMinutes, 30); // 10 + 20
      const r = Recipe(
        id: 'x',
        name: 'n',
        country: 'c',
        category: RecipeCategory.entree,
        description: 'd',
        ingredients: [],
        steps: [],
        prepTimeMinutes: 5,
        cookTimeMinutes: 0,
        servings: 1,
        difficulty: RecipeDifficulty.facile,
        emoji: 'e',
        colorValue: 0xFF000000,
        rating: 0,
      );
      expect(r.totalTimeMinutes, 5);
    });

    test('color getter reconstructs the Color from colorValue', () {
      expect(sampleRecipe.color, const Color(0xFF8D6E63));
    });

    test('isVegetarian defaults to false', () {
      const r = Recipe(
        id: 'x',
        name: 'n',
        country: 'c',
        category: RecipeCategory.dessert,
        description: 'd',
        ingredients: [],
        steps: [],
        prepTimeMinutes: 0,
        cookTimeMinutes: 0,
        servings: 1,
        difficulty: RecipeDifficulty.facile,
        emoji: 'e',
        colorValue: 0xFF000000,
        rating: 0,
      );
      expect(r.isVegetarian, isFalse);
      expect(sampleRecipe.isVegetarian, isFalse);
    });

    test('copyWith overrides provided fields and keeps the others', () {
      final updated = sampleRecipe.copyWith(
        name: 'Nouveau nom',
        prepTimeMinutes: 99,
        difficulty: RecipeDifficulty.difficile,
      );

      expect(updated.name, 'Nouveau nom');
      expect(updated.prepTimeMinutes, 99);
      expect(updated.difficulty, RecipeDifficulty.difficile);

      // Unchanged fields are preserved.
      expect(updated.id, sampleRecipe.id);
      expect(updated.country, sampleRecipe.country);
      expect(updated.colorValue, sampleRecipe.colorValue);
      expect(updated.isVegetarian, sampleRecipe.isVegetarian);
      expect(updated.ingredients, sampleRecipe.ingredients);
    });
  });
}
