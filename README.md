# Saveurs d'Afrique — App multi-écrans avec navigation

[![CI](https://github.com/Beni-coder/app_nextflutter_multi_ecrans/actions/workflows/ci.yml/badge.svg)](https://github.com/Beni-coder/app_nextflutter_multi_ecrans/actions/workflows/ci.yml)
[![Flutter](https://img.shields.io/badge/Flutter-3.32%2B-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.12%2B-0175C2?logo=dart)](https://dart.dev)

Application **Flutter multi-écrans** autour des **recettes africaines**, conçue
pour valider la maîtrise des widgets, de la navigation déclarative
([GoRouter](https://pub.dev/packages/go_router)), de la gestion d'état
([Provider](https://pub.dev/packages/provider)) et du design responsive.

L'application propose un catalogue de plats africains (Thiéboudiène, Mafé,
Jollof Rice, Doro Wat, Couscous royal, etc.) que l'on peut rechercher,
filtrer, consulter en détail, marquer comme favori et enrichir via un
formulaire. Elle s'adapte au mobile comme à la tablette et propose un thème
clair / sombre.

---

## Fonctionnalités

| Exigence | Implémentation |
| --- | --- |
| ≥ 4 écrans distincts | **6 écrans** : Accueil, Liste, Détail, Formulaire, Favoris, Réglages |
| Navigation | **GoRouter** (`StatefulShellRoute` + routes nommées) |
| Écran liste avec recherche/filtrage | `RecipesScreen` (recherche texte + filtres par catégorie) |
| Écran détail avec passage de paramètres | `RecipeDetailScreen(recipeId: ...)` via `/recipe/:id` |
| Formulaire avec validation (≥ 3 champs) | `AddRecipeScreen` (nom, pays, description, ingrédients, étapes, durées...) |
| Thème clair/sombre | `ThemeProvider` (Système / Clair / Sombre) dans les Réglages |
| ≥ 8 widgets différents | `ListView`, `GridView`, `Stack`, `Card`, `Form`, `TextFormField`, `Chip`, `FilterChip`, `CircleAvatar`, `NavigationBar`, `NavigationRail`, `SliverAppBar`, `RadioGroup`, `SwitchListTile`, etc. |
| ≥ 3 widgets réutilisables (`widgets/`) | `RecipeCard`, `SearchFilterBar`, `SectionHeader`, `EmptyState`, `FavoriteToggle`, `StatCard`, `Responsive` |
| Responsive mobile / tablette | `NavigationBar` sur mobile, `NavigationRail` sur tablette/desktop, grilles adaptatives |
| Séparation UI / données | `models/`, `data/`, `providers/` — aucun widget ne contient de données en dur |

---

##  Architecture

```
lib/
├── main.dart                  # Point d'entrée + providers globaux
├── app.dart                   # MaterialApp.router + thème clair/sombre
├── router/
│   └── app_router.dart        # Configuration GoRouter (routes nommées)
├── models/
│   └── recipe.dart            # Modèle Recipe + enums (catégorie, difficulté)
├── data/
│   └── recipe_repository.dart # Interface RecipeRepository + impl. en mémoire
├── providers/
│   ├── theme_provider.dart    # ChangeNotifier pour le thème
│   ├── favorites_provider.dart# Gestion des favoris (dépend du repository)
│   └── recipes_provider.dart  # Catalogue live + recherche + ajout
├── screens/
│   ├── home_screen.dart
│   ├── recipes_screen.dart    # Liste + recherche + filtres
│   ├── recipe_detail_screen.dart
│   ├── add_recipe_screen.dart # Formulaire validé
│   ├── favorites_screen.dart
│   └── settings_screen.dart
└── widgets/                   # Widgets réutilisables (ne voient jamais la donnée)
    ├── recipe_card.dart
    ├── search_filter_bar.dart
    ├── section_header.dart
    ├── empty_state.dart
    ├── favorite_toggle.dart
    ├── stat_card.dart
    └── responsive.dart
```

### Flux de données et séparation des couches

Le projet suit une architecture en couches strictement séparées, où chaque
couche ne dépend que de la précédente et jamais de l'UI :

```
data (RecipeRepository)  →  providers (ChangeNotifier)  →  screens / widgets (UI)
   source de données            état applicatif              présentation pure
```

- **`data/`** expose un contrat abstrait `RecipeRepository` (méthodes `all`,
  `byId`, `search`, `countries`) et son implémentation par défaut
  `InMemoryRecipeRepository` (le catalogue de recettes). Définir la donnée
  derrière une interface permet de la remplacer (API, base de données) sans
  toucher au reste de l'application.
- **`providers/`** (thème, favoris, catalogue) dépendent uniquement de
  l'abstraction `RecipeRepository`, injectée par constructeur, et exposent
  l'état via `ChangeNotifier`.
- **`screens/`** et **`widgets/`** ne contiennent que de la présentation : ils
  reçoivent les données par paramètre constructeur ou via
  `context.watch` / `context.select`. **Aucun fichier de `widgets/` ou de
  `screens/` n'importe la couche `data/`** — la donnée n'est jamais codée en
  dur dans l'UI.

### Providers (état et logique métier)

La logique métier vit dans `lib/providers/` et est consommée par l'UI ; les
écrans n'implémentent ni la recherche ni l'ajout eux-mêmes.

| Provider | API principale | Utilisée par l'écran |
| --- | --- | --- |
| `ThemeProvider` | `mode` (get/set), `toggle()` | `SettingsScreen`, `app.dart` |
| `FavoritesProvider` | `toggle(id)`, `isFavorite(id)`, `recipes` | `FavoritesScreen`, `FavoriteToggle`, `RecipeDetailScreen` |
| `RecipesProvider` | `recipes`, `byId(id)`, **`search({query, category})`**, **`add({...})`** | `RecipesScreen`, `HomeScreen`, `RecipeDetailScreen`, `AddRecipeScreen` |

En particulier :

- **Recherche / filtrage** — `RecipesProvider.search({query, category})`
  (`lib/providers/recipes_provider.dart`) filtre sur le nom, le pays et la
  catégorie. L'écran `RecipesScreen` l'appelle directement :
  `provider.search(query: _query, category: _category)`
  (`lib/screens/recipes_screen.dart`), et la `SearchFilterBar` met à jour
  `_query` / `_category` en temps réel.
- **Ajout d'une recette** — `RecipesProvider.add({...})` crée la recette (id
  `user-<timestamp>`), l'ajoute au catalogue live et appelle
  `notifyListeners()`. Le formulaire `AddRecipeScreen` l'invoque à la
  soumission valide :
  `context.read<RecipesProvider>().add(...)` (`lib/screens/add_recipe_screen.dart`),
  puis navigue vers le détail de la recette créée.

### Navigation (GoRouter)
| Route nommée | Chemin | Écran | Type |
| --- | --- | --- | --- |
| `home` | `/` | Accueil | branche (shell) |
| `recipes` | `/recipes` | Liste (avec `?cat=` optionnel) | branche (shell) |
| `recipe` | `/recipe/:id` | Détail (paramètre `id`) | route poussée |
| `addRecipe` | `/add` | Formulaire d'ajout (`AddRecipeScreen`) | route poussée |
| `favorites` | `/favorites` | Favoris | branche (shell) |
| `settings` | `/settings` | Réglages | branche (shell) |

Toutes les routes sont définies et accessibles dans
`lib/router/app_router.dart`. Les 4 destinations principales sont des branches
d'une `StatefulShellRoute.indexedStack` (barre/rail persistant) ; `/recipe/:id`
et `/add` sont des routes « poussées » au-dessus du shell, accessibles depuis
l'accueil (FAB « Ajouter », cartes de recettes), la liste (`+`) et le détail.

La barre de navigation (`NavigationBar` / `NavigationRail`) est rendue
persistante grâce à une `StatefulShellRoute.indexedStack`.

### Modèle de données

`Recipe` (`lib/models/recipe.dart`) est un modèle immuable : `id`, `name`,
`country`, `category`, `difficulty`, `description`, `ingredients`, `steps`,
`prepTimeMinutes`, `cookTimeMinutes`, `servings`, `emoji`, `colorValue`,
`rating`, `isVegetarian`, plus les getters `totalTimeMinutes` et `color` et un
`copyWith`. **Tous les champs sont utilisés par l'UI** : en particulier
`rating` est **affiché** sur les cartes (`RecipeCard`) et sur l'écran de détail
(étoile + note), et **pilote le tri** de la section « Recettes populaires » de
l'accueil.

### Les 6 écrans (tous implémentés)

| Écran | Fichier | Rôle |
| --- | --- | --- |
| Accueil | `lib/screens/home_screen.dart` | Tableau de bord, bannière, statistiques, recettes populaires, accès par catégorie |
| Liste | `lib/screens/recipes_screen.dart` | Recherche texte + filtrage par catégorie, grille responsive |
| Détail | `lib/screens/recipe_detail_screen.dart` | Fiche recette (ingrédients, étapes), reçoit l'id par la route `/recipe/:id` |
| **Formulaire** | **`lib/screens/add_recipe_screen.dart`** | **Création d'une recette via un formulaire validé** |
| Favoris | `lib/screens/favorites_screen.dart` | Recettes marquées favorites (état `FavoritesProvider`) |
| Réglages | `lib/screens/settings_screen.dart` | Thème clair/sombre/système, à propos |

### Écran de formulaire — `AddRecipeScreen` (validation)

Accessible via le bouton flottant « Ajouter » de l'accueil et l'icône `+` de la
liste, à la route `/add`. C'est un `StatefulWidget` contenant un `Form` dont
**chaque champ est validé** (le formulaire compte **8 champs validés**, bien
au-delà des 3 requis) :

| Champ (`ValueKey`) | Règle de validation |
| --- | --- |
| `field_name` (nom) | requis, ≥ 2 caractères |
| `field_country` (pays/région) | requis, ≥ 2 caractères |
| `field_description` | requis, ≥ 15 caractères |
| `field_ingredients` | ≥ 2 lignes non vides (un ingrédient par ligne) |
| `field_steps` | ≥ 2 lignes non vides (une étape par ligne) |
| `field_prep` (préparation, min) | entier valide ≥ 0 |
| `field_cook` (cuisson, min) | entier valide ≥ 0 |
| `field_servings` (personnes) | entier valide ≥ 0 |

Comportement :
- à la soumission, `_formKey.currentState!.validate()` vérifie tous les champs ;
- en cas d'erreur, le formulaire affiche les messages sous chaque champ invalide
  et un `SnackBar` « Veuillez corriger les champs en rouge » ;
- si tout est valide, `RecipesProvider.add(...)` crée la recette (id généré
  `user-<timestamp>`) puis l'application navigue vers son écran de détail.

Ce comportement est vérifié par les tests
`test/screens/add_recipe_screen_test.dart` (erreurs de validation + création
réussie) et par le test d'intégration `test/widget_test.dart`
(`add recipe form creates a recipe and opens its detail`).

---

##  Captures d'écran

> Les captures sont dans le dossier `docs/screenshots/` et référencées ici.

| Accueil | Recherche / filtres | Détail | Formulaire |
| :---: | :---: | :---: | :---: |
| ![Accueil](docs/screenshots/home.png) | ![Recherche](docs/screenshots/search.png) | ![Détail](docs/screenshots/detail.png) | ![Formulaire](docs/screenshots/formulaire.png) |

| Thème sombre | Favoris | Réglages |
| :---: | :---: | :---: |
| ![Dark](docs/screenshots/dark.png) | ![Favoris](docs/screenshots/favorites.png) | ![Réglages](docs/screenshots/reglages.png) |

Pour générer les captures :
```bash
flutter run -d windows      # ou -d chrome / -d <device-id>
```

---

##  Lancement

### Pré-requis
- Flutter **3.32+** / Dart **3.12+** (`flutter --version`). Cette contrainte
  est également déclarée dans `pubspec.yaml` (`environment.sdk: ^3.12.2` et
  `environment.flutter: ">=3.32.0"`), donc `flutter pub get` échouera
  explicitement avec un SDK trop ancien.

### Installation & exécution
```bash
# 1. Récupérer les dépendances
flutter pub get

# 2. Lancer l'application
flutter run
```

### Cibles supportées
Mobile (Android, iOS), Web, Desktop (Windows, macOS, Linux).

### Tests & analyse
```bash
flutter test          # 78 tests (unitaires, widgets et intégration)
flutter analyze       # Analyse statique (0 problème attendu)
dart format lib test  # Formatage du code
```

**Configuration d'analyse stricte.** `analysis_options.yaml` active le jeu
recommandé `flutter_lints` **sans désactiver aucune règle**, active
`strict-casts`, et ajoute une trentaine de règles (par ex.
`prefer_const_constructors`, `prefer_final_locals`, `prefer_single_quotes`,
`require_trailing_commas`, `sort_child_properties_last`,
`use_full_hex_values_for_flutter_colors`, `unawaited_futures`, …). L'objectif
« 0 problème » est atteint en **respectant** les règles (et via
`dart fix --apply`), jamais en les silencant. La CI rejette toute régression.

Le projet est couvert par une suite de tests organisée par couche, ce qui
vérifie la logique métier comme le rendu de l'interface :

| Dossier de tests | Périmètre |
| --- | --- |
| `test/models/` | Modèle `Recipe` : getters, `copyWith`, enums. |
| `test/data/` | `RecipeRepository` : `all`, `byId`, `search`, `countries`. |
| `test/providers/` | `ThemeProvider`, `FavoritesProvider`, `RecipesProvider` : état, notifications, ajout/filtrage. |
| `test/widgets/` | `RecipeCard`, `SearchFilterBar`, `EmptyState`, `SectionHeader`, `StatCard`, `FavoriteToggle`. |
| `test/screens/` | `HomeScreen`, `RecipesScreen` (recherche/filtre), `RecipeDetailScreen`, `AddRecipeScreen` (validation), `FavoritesScreen`. |
| `test/widget_test.dart` | Intégration de bout en bout : navigation par GoRouter, ouverture d'un détail, soumission du formulaire d'ajout. |

La couverture fonctionnelle inclut notamment la **validation du formulaire**
(champs vides -> messages d'erreur, formulaire valide -> création + navigation
vers le détail), le **filtrage par catégorie et par recherche**, la gestion
des **favoris** et la **navigation** entre les écrans via la barre/le rail.

---

## Intégration continue (CI)

Le dépôt inclut un workflow GitHub Actions (`.github/workflows/ci.yml`) qui
s'exécute à chaque `push` / pull request sur `main`. Il effectue :

1. `flutter pub get`
2. `dart format --set-exit-if-changed lib test` (conformité du formatage)
3. `flutter analyze`
4. `flutter test`

Le badge en haut du README reflète l'état de cette chaîne. En cas d'échec en
local, exécutez `dart format lib test` puis `flutter analyze` avant de pousser.

---

##  Démonstration des exigences techniques

- **≥ 4 écrans distincts** : **6 écrans** implémentés et opérationnels
  (Accueil, Liste, Détail, **Formulaire (`AddRecipeScreen`)**, Favoris,
  Réglages) — voir le tableau « Les 6 écrans » plus haut.
- **Formulaire avec validation (≥ 3 champs)** : `AddRecipeScreen`
  (`lib/screens/add_recipe_screen.dart`) — **8 champs validés** (nom, pays,
  description, ingrédients, étapes, préparation, cuisson, personnes) avec
  messages d'erreur et création effective de la recette.
- **8+ widgets** : `ListView`, `GridView`, `Stack`, `Card`, `Form`,
  `TextFormField`, `Chip`, `FilterChip`, `CircleAvatar`, `NavigationBar`,
  `NavigationRail`, `SliverAppBar`/`CustomScrollView`...
- **3+ widgets réutilisables** : dossier `lib/widgets/` (7 composants).
- **Responsive** : `Responsive` bascule entre `NavigationBar` (mobile) et
  `NavigationRail` (tablette/desktop) et adapte le nombre de colonnes des grilles.
- **Validation** : nom (≥ 2 car.), pays (≥ 2 car.), description (≥ 15 car.),
  ingrédients (≥ 2 lignes), étapes (≥ 2 lignes), champs numériques validés.
- **Passage de paramètres** : `context.push('/recipe/${recipe.id}')` →
  `RecipeDetailScreen(recipeId: state.pathParameters['id']!)`.

---

##  Dépendances principales

- [`go_router`](https://pub.dev/packages/go_router) — navigation déclarative.
- [`provider`](https://pub.dev/packages/provider) — gestion d'état.

---

##  Licence

Projet initié par NEXTFLUTTER.COM — Cadre de la certification FLUTTER.
