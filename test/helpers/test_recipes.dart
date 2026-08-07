import 'package:app_multi_ecrans_avec_navigation/models/recipe.dart';

/// A deterministic recipe used across widget tests so assertions never depend
/// on the real catalogue.
const Recipe sampleRecipe = Recipe(
  id: 'test-1',
  name: 'Test Mafé',
  country: 'Mali',
  category: RecipeCategory.platPrincipal,
  description: 'A test recipe description for unit tests.',
  ingredients: ['viande', 'pâte d\'arachide', 'riz'],
  steps: ['cuire la viande', 'ajouter la pâte', 'servir chaud'],
  prepTimeMinutes: 10,
  cookTimeMinutes: 20,
  servings: 4,
  difficulty: RecipeDifficulty.moyen,
  emoji: '🥜',
  colorValue: 0xFF8D6E63,
  rating: 4.5,
);
