import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../data/recipe_repository.dart';
import '../models/recipe.dart';

/// Owns the live list of recipes: the built-in catalogue plus any recipes
/// added by the user at runtime through the form.
///
/// This is the single source of truth consumed by the list, the detail and
/// the home screens, keeping the data layer separate from the widgets. It
/// depends only on the [RecipeRepository] abstraction, never on a concrete
/// implementation.
class RecipesProvider extends ChangeNotifier {
  RecipesProvider({RecipeRepository? repository})
    : repository = repository ?? const InMemoryRecipeRepository() {
    _recipes.addAll(this.repository.all());
  }

  final RecipeRepository repository;
  final List<Recipe> _recipes = [];

  List<Recipe> get recipes => List.unmodifiable(_recipes);

  Recipe? byId(String id) {
    for (final recipe in _recipes) {
      if (recipe.id == id) return recipe;
    }
    return null;
  }

  List<Recipe> search({required String query, RecipeCategory? category}) {
    final normalized = query.trim().toLowerCase();
    return _recipes.where((recipe) {
      final matchesQuery =
          normalized.isEmpty ||
          recipe.name.toLowerCase().contains(normalized) ||
          recipe.country.toLowerCase().contains(normalized) ||
          recipe.category.label.toLowerCase().contains(normalized);
      final matchesCategory = category == null || recipe.category == category;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  /// Adds a new recipe, returning the created recipe (with a generated id).
  Recipe add({
    required String name,
    required String country,
    required RecipeCategory category,
    required String description,
    required List<String> ingredients,
    required List<String> steps,
    required int prepTimeMinutes,
    required int cookTimeMinutes,
    required int servings,
    required RecipeDifficulty difficulty,
    required String emoji,
    required int colorValue,
    bool isVegetarian = false,
  }) {
    final recipe = Recipe(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      country: country,
      category: category,
      description: description,
      ingredients: ingredients,
      steps: steps,
      prepTimeMinutes: prepTimeMinutes,
      cookTimeMinutes: cookTimeMinutes,
      servings: servings,
      difficulty: difficulty,
      emoji: emoji.isEmpty ? '🍴' : emoji,
      colorValue: colorValue,
      rating: 0,
      isVegetarian: isVegetarian,
    );
    _recipes.add(recipe);
    notifyListeners();
    return recipe;
  }
}

/// Used by the form to remember the emoji + color picked by the user.
@immutable
class RecipeAppearance {
  const RecipeAppearance({required this.emoji, required this.colorValue});

  final String emoji;
  final int colorValue;

  RecipeAppearance copyWith({String? emoji, int? colorValue}) {
    return RecipeAppearance(
      emoji: emoji ?? this.emoji,
      colorValue: colorValue ?? this.colorValue,
    );
  }
}
