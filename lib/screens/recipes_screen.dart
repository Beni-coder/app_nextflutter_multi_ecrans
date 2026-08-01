import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/recipes_provider.dart';
import '../router/app_router.dart';
import '../widgets/empty_state.dart';
import '../widgets/recipe_card.dart';
import '../widgets/responsive.dart';
import '../widgets/search_filter_bar.dart';

/// List screen with live search and category filtering. The layout adapts
/// to the available width: a single column on phones, a grid on tablets.
class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key, this.initialCategory});

  /// Optional category pre-selected when navigating from the home tiles.
  final RecipeCategory? initialCategory;

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  late String _query = '';
  late RecipeCategory? _category = widget.initialCategory;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<RecipesProvider>();
    final results = provider.search(query: _query, category: _category);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recettes'),
        actions: [
          IconButton(
            tooltip: 'Proposer une recette',
            icon: const Icon(Icons.add_rounded),
            onPressed: () => context.push(AppRoute.addRecipe),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: SearchFilterBar(
                query: _query,
                selectedCategory: _category,
                onChanged: (value) => setState(() => _query = value),
                onCategorySelected: (value) =>
                    setState(() => _category = value),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                '${results.length} recette${results.length > 1 ? 's' : ''}'
                '${_category != null ? ' · ${_category!.label}' : ''}',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ),
          if (results.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                emoji: '🔍',
                title: 'Aucune recette trouvée',
                message:
                    'Essayez un autre mot-clé ou changez de catégorie pour '
                    'élargir votre recherche.',
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: Responsive.isTablet(context) ? 320 : 600,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.82,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => RecipeCard(
                    recipe: results[index],
                    onTap: () => context.push(
                      AppRoute.recipe(results[index].id),
                    ),
                  ),
                  childCount: results.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
