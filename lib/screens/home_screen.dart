import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/recipes_provider.dart';
import '../router/app_router.dart';
import '../widgets/recipe_card.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_card.dart';

/// Landing screen: a dashboard with a hero banner, stats and curated
/// sections that link to the rest of the app.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final recipes = context.watch<RecipesProvider>().recipes;
    final topRated = _topRated(recipes);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 200,
            automaticallyImplyLeading: false,
            title: const Text('Saveurs d\'Afrique'),
            actions: [
              IconButton(
                tooltip: 'Rechercher',
                icon: const Icon(Icons.search_rounded),
                onPressed: () => context.go(AppRoute.recipes),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _HeroBanner(recipes: recipes),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Bienvenue !',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Explorez la richesse de la cuisine africaine, du '
                    'Thiéboudiène au Doro Wat.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  _StatsRow(recipes: recipes),
                  const SizedBox(height: 24),
                  SectionHeader(
                    title: 'Recettes populaires',
                    subtitle: 'Les mieux notées de notre catalogue',
                    actionLabel: 'Tout voir',
                    onAction: () => context.go(AppRoute.recipes),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 252,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: topRated.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final recipe = topRated[index];
                  return SizedBox(
                    width: 240,
                    child: RecipeCard(
                      recipe: recipe,
                      onTap: () => context.push(
                        AppRoute.recipe(recipe.id),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SectionHeader(
                title: 'Explorer par catégorie',
                subtitle: 'Trouvez l\'inspiration pour chaque moment',
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _CategoryTile(
                  category: RecipeCategory.values[index],
                  count: recipes
                      .where((r) => r.category == RecipeCategory.values[index])
                      .length,
                ),
                childCount: RecipeCategory.values.length,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoute.addRecipe),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Ajouter'),
      ),
    );
  }

  List<Recipe> _topRated(List<Recipe> recipes) {
    final sorted = [...recipes]
      ..sort((a, b) => b.rating.compareTo(a.rating));
    return sorted.take(6).toList();
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.recipes});

  final List<Recipe> recipes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                theme.colorScheme.primary,
                theme.colorScheme.tertiary,
              ],
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.15),
          ),
        ),
        Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 56),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: kToolbarHeight),
                      Text(
                        '🍲 Saveurs d\'Afrique',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${recipes.length} recettes à découvrir',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.recipes});

  final List<Recipe> recipes;

  @override
  Widget build(BuildContext context) {
    final countries = recipes.map((r) => r.country).toSet().length;
    final categories = recipes.map((r) => r.category).toSet().length;
    return Row(
      children: [
        Expanded(
          child: StatCard(
            icon: Icons.menu_book_rounded,
            value: '${recipes.length}',
            label: 'Recettes',
            color: Colors.orange,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.public_rounded,
            value: '$countries',
            label: 'Pays',
            color: Colors.green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            icon: Icons.category_rounded,
            value: '$categories',
            label: 'Catégories',
            color: Colors.deepPurple,
          ),
        ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category, required this.count});

  final RecipeCategory category;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(
          '${AppRoute.recipes}?cat=${category.name}',
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(category.emoji, style: const TextStyle(fontSize: 26)),
              const SizedBox(height: 4),
              Flexible(
                child: Text(
                  category.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '$count recette${count > 1 ? 's' : ''}',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
