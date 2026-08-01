import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../data/recipe_repository.dart';

/// Holds the user's favorite recipes as a set of ids.
///
/// Acts as a simple in-memory store. Widgets consume it through `provider`
/// so no recipe data is hardcoded in the UI.
class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = {};

  List<String> get favoriteIds => List.unmodifiable(_favoriteIds);

  /// The actual [Recipe] objects corresponding to the favorite ids.
  List<Recipe> get recipes {
    final result = _favoriteIds
        .map(RecipeRepository.byId)
        .whereType<Recipe>()
        .toList()
      ..sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
    return result;
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggle(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }
}
