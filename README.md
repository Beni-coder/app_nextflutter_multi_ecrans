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

### Navigation (GoRouter)
| Route nommée | Chemin | Écran |
| --- | --- | --- |
| `home` | `/` | Accueil |
| `recipes` | `/recipes` | Liste (avec `?cat=` optionnel) |
| `recipe` | `/recipe/:id` | Détail (paramètre `id`) |
| `addRecipe` | `/add` | Formulaire d'ajout |
| `favorites` | `/favorites` | Favoris |
| `settings` | `/settings` | Réglages |

La barre de navigation (`NavigationBar` / `NavigationRail`) est rendue
persistante grâce à une `StatefulShellRoute.indexedStack`.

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
- Flutter **3.32+** / Dart **3.12+** (`flutter --version`)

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
