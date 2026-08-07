import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';

/// A reusable favorite toggle button that reads and updates the
/// [FavoritesProvider]. Designed to be used on the detail screen and on
/// recipe cards.
class FavoriteToggle extends StatelessWidget {
  const FavoriteToggle({
    super.key,
    required this.recipeId,
    this.compact = false,
  });

  final String recipeId;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    // Listen so the heart icon updates immediately when toggled elsewhere.
    final isFavorite = context.select<FavoritesProvider, bool>(
      (p) => p.isFavorite(recipeId),
    );

    final icon = isFavorite
        ? Icons.favorite_rounded
        : Icons.favorite_border_rounded;
    final color = isFavorite ? Colors.red : null;

    void toggle() {
      context.read<FavoritesProvider>().toggle(recipeId);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFavorite ? 'Retiré des favoris' : 'Ajouté aux favoris',
          ),
          duration: const Duration(seconds: 1),
        ),
      );
    }

    if (compact) {
      return IconButton(
        tooltip: 'Favori',
        icon: Icon(icon, color: color),
        onPressed: toggle,
      );
    }

    return FilledButton.tonalIcon(
      onPressed: toggle,
      icon: Icon(icon, color: color),
      label: Text(isFavorite ? 'Dans vos favoris' : 'Ajouter aux favoris'),
    );
  }
}
