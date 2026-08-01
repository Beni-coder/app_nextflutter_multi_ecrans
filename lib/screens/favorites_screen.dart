import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';
import '../router/app_router.dart';
import '../widgets/empty_state.dart';
import '../widgets/recipe_card.dart';
import '../widgets/responsive.dart';

/// Displays the user's favorite recipes in a responsive grid.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favorites = context.watch<FavoritesProvider>().recipes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoris'),
      ),
      body: favorites.isEmpty
          ? EmptyState(
              emoji: '❤️',
              title: 'Aucun favori pour l\'instant',
              message:
                  'Touchez le cœur sur une recette pour la retrouver ici.',
              actionLabel: 'Parcourir les recettes',
              onAction: () => context.go(AppRoute.recipes),
            )
          : CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                    child: Text(
                      '${favorites.length} recette${favorites.length > 1 ? 's' : ''} '
                      'enregistrée${favorites.length > 1 ? 's' : ''}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent:
                          Responsive.isTablet(context) ? 320 : 600,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.82,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => RecipeCard(
                        recipe: favorites[index],
                        onTap: () => context.push(
                          AppRoute.recipe(favorites[index].id),
                        ),
                      ),
                      childCount: favorites.length,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
