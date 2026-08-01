import 'package:flutter/material.dart';

/// Catalogue of recipe categories used for filtering across the app.
enum RecipeCategory {
  platPrincipal('Plat principal', '🍽️'),
  accompagnement('Accompagnement', '🍚'),
  entree('Entrée', '🥗'),
  dessert('Dessert', '🍰'),
  boisson('Boisson', '🥤');

  const RecipeCategory(this.label, this.emoji);

  final String label;
  final String emoji;
}

/// Difficulty level of a recipe.
enum RecipeDifficulty {
  facile('Facile'),
  moyen('Moyen'),
  difficile('Difficile');

  const RecipeDifficulty(this.label);

  final String label;
}

/// Immutable data model representing an African recipe.
///
/// The model is intentionally kept free of any UI logic so that widgets only
/// render data and never hardcode it.
class Recipe {
  const Recipe({
    required this.id,
    required this.name,
    required this.country,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.servings,
    required this.difficulty,
    required this.emoji,
    required this.colorValue,
    required this.rating,
    this.isVegetarian = false,
  });

  final String id;
  final String name;
  final String country;
  final RecipeCategory category;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final int servings;
  final RecipeDifficulty difficulty;
  final String emoji;
  final int colorValue;
  final double rating;
  final bool isVegetarian;

  /// Total time to prepare and cook the recipe, in minutes.
  int get totalTimeMinutes => prepTimeMinutes + cookTimeMinutes;

  Color get color => Color(colorValue);

  Recipe copyWith({
    String? name,
    String? country,
    RecipeCategory? category,
    String? description,
    List<String>? ingredients,
    List<String>? steps,
    int? prepTimeMinutes,
    int? cookTimeMinutes,
    int? servings,
    RecipeDifficulty? difficulty,
    String? emoji,
    double? rating,
  }) {
    return Recipe(
      id: id,
      name: name ?? this.name,
      country: country ?? this.country,
      category: category ?? this.category,
      description: description ?? this.description,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
      cookTimeMinutes: cookTimeMinutes ?? this.cookTimeMinutes,
      servings: servings ?? this.servings,
      difficulty: difficulty ?? this.difficulty,
      emoji: emoji ?? this.emoji,
      colorValue: colorValue,
      rating: rating ?? this.rating,
      isVegetarian: isVegetarian,
    );
  }
}
