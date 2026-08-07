import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/recipe.dart';
import '../screens/add_recipe_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/recipe_detail_screen.dart';
import '../screens/recipes_screen.dart';
import '../screens/settings_screen.dart';

/// Centralized route paths so screens never hardcode path strings.
class AppRoute {
  const AppRoute._();

  static const String home = '/';
  static const String recipes = '/recipes';
  static const String favorites = '/favorites';
  static const String settings = '/settings';
  static const String addRecipe = '/add';

  static String recipe(String id) => '/recipe/$id';
}

/// Identifier for each bottom navigation branch.
enum NavBranch { home, recipes, favorites, settings }

/// Builds the [GoRouter] used by the app.
GoRouter buildAppRouter() {
  return GoRouter(
    initialLocation: AppRoute.home,
    debugLogDiagnostics: false,
    routes: [
      // Full-screen routes pushed above the shell.
      GoRoute(
        path: '/recipe/:id',
        name: 'recipe',
        builder: (context, state) =>
            RecipeDetailScreen(recipeId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoute.addRecipe,
        name: 'addRecipe',
        builder: (context, state) => const AddRecipeScreen(),
      ),
      // Tabbed area with a persistent bottom navigation bar.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.home,
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.recipes,
                name: 'recipes',
                builder: (context, state) {
                  final cat = state.uri.queryParameters['cat'];
                  return RecipesScreen(
                    initialCategory: _categoryFromQuery(cat),
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.favorites,
                name: 'favorites',
                builder: (context, state) => const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoute.settings,
                name: 'settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page introuvable')),
      body: Center(child: Text(state.error?.toString() ?? 'Route inconnue.')),
    ),
  );
}

RecipeCategory? _categoryFromQuery(String? value) {
  if (value == null) return null;
  for (final c in RecipeCategory.values) {
    if (c.name == value) return c;
  }
  return null;
}

/// Scaffold that hosts the bottom navigation bar and renders the active
/// branch. Shows a side NavigationRail on tablets/desktop for a richer UX.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _destinations = [
    (NavBranch.home, 'Accueil', Icons.home_rounded, Icons.home_outlined),
    (
      NavBranch.recipes,
      'Recettes',
      Icons.restaurant_menu_rounded,
      Icons.restaurant_menu_outlined,
    ),
    (
      NavBranch.favorites,
      'Favoris',
      Icons.favorite_rounded,
      Icons.favorite_border_rounded,
    ),
    (
      NavBranch.settings,
      'Réglages',
      Icons.settings_rounded,
      Icons.settings_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final useRail = width >= 600;
    final child = navigationShell;

    if (useRail) {
      return Scaffold(
        body: Row(
          children: [
            _SideNavigationRail(
              navigationShell: navigationShell,
              onTap: _goBranch,
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        ),
      );
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _goBranch,
        destinations: [
          for (final d in _destinations)
            NavigationDestination(
              icon: Icon(d.$4),
              selectedIcon: Icon(d.$3),
              label: d.$2,
            ),
        ],
      ),
    );
  }

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}

class _SideNavigationRail extends StatelessWidget {
  const _SideNavigationRail({
    required this.navigationShell,
    required this.onTap,
  });

  final StatefulNavigationShell navigationShell;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: navigationShell.currentIndex,
      onDestinationSelected: onTap,
      extended: MediaQuery.sizeOf(context).width >= 1000,
      leading: const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 24,
              child: Text('🍲', style: TextStyle(fontSize: 24)),
            ),
          ],
        ),
      ),
      destinations: [
        for (final d in AppShell._destinations)
          NavigationRailDestination(
            icon: Icon(d.$4),
            selectedIcon: Icon(d.$3),
            label: Text(d.$2),
          ),
      ],
    );
  }
}
