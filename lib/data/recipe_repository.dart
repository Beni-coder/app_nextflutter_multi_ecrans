import 'package:flutter/material.dart';

import '../models/recipe.dart';

/// In-memory source of truth for recipe data.
///
/// Keeping the data here (and not inside widgets) enforces a clean separation
/// between the data layer and the UI. Widgets always receive data through this
/// repository or through constructor parameters.
class RecipeRepository {
  const RecipeRepository._();

  static const List<Recipe> _recipes = [
    Recipe(
      id: 'thieboudienne',
      name: 'Thiéboudiène',
      country: 'Sénégal',
      category: RecipeCategory.platPrincipal,
      description:
          'Le plat national sénégalais : du riz brisé mijoté au poisson '
          'frais et aux légumes, subtilement parfumé au nététou et aux épices.',
      ingredients: [
        '4 morceaux de poisson (mérou ou dorade)',
        '500 g de riz brisé',
        '1 chou',
        '3 carottes',
        '2 aubergines',
        '4 gombos',
        'Oignons, ail, persil',
        'Nététou (pâte de néré)',
        'Tomate concentrée',
        'Huile, sel, poivre',
      ],
      steps: [
        'Farcir le poisson avec un hachis d\'oignon, ail, persil et nététou.',
        'Faire dorer le poisson dans l\'huile, puis le réserver.',
        'Faire revenir oignons et tomate concentrée, ajouter l\'eau et les épices.',
        'Cuire les légumes et le poisson dans le bouillon.',
        'Retirer le tout et cuire le riz dans le bouillon restant.',
        'Dresser le riz, le poisson et les légumes.',
      ],
      prepTimeMinutes: 30,
      cookTimeMinutes: 60,
      servings: 6,
      difficulty: RecipeDifficulty.difficile,
      emoji: '🐟',
      colorValue: 0xFFE53935,
      rating: 4.8,
    ),
    Recipe(
      id: 'yassa-poulet',
      name: 'Yassa Poulet',
      country: 'Sénégal',
      category: RecipeCategory.platPrincipal,
      description:
          'Poulet mariné puis grillé, mijoté dans une sauce fondante '
          'd\'oignons confits au citron et à la moutarde. Servi avec du riz.',
      ingredients: [
        '1 poulet découpé',
        '8 oignons',
        '4 citrons',
        'Moutarde',
        'Ail, laurier, poivre',
        'Huile, sel',
        'Riz',
      ],
      steps: [
        'Mariner le poulet avec citron, moutarde, ail et poivre (2 h).',
        'Griller le poulet au four ou à la poêle.',
        'Faire confire les oignons émincés dans l\'huile.',
        'Ajouter la marinade et un peu d\'eau, puis le poulet.',
        'Mijoter 25 minutes et servir avec le riz.',
      ],
      prepTimeMinutes: 20,
      cookTimeMinutes: 45,
      servings: 4,
      difficulty: RecipeDifficulty.moyen,
      emoji: '🍗',
      colorValue: 0xFFFFA726,
      rating: 4.7,
    ),
    Recipe(
      id: 'mafe',
      name: 'Mafé',
      country: 'Mali',
      category: RecipeCategory.platPrincipal,
      description:
          'Ragoût onctueux à base de pâte d\'arachide, mijoté avec de la '
          'viande de bœuf et des légumes. Un classique d\'Afrique de l\'Ouest.',
      ingredients: [
        '600 g de bœuf',
        '150 g de pâte d\'arachide',
        'Tomate concentrée',
        'Patates douces',
        'Carottes, courgettes',
        'Oignons, ail',
        'Riz',
      ],
      steps: [
        'Faire dorer la viande avec oignon et ail.',
        'Ajouter la tomate concentrée et l\'eau.',
        'Délayer la pâte d\'arachide et l\'incorporer.',
        'Ajouter les légumes et mijoter 45 minutes.',
        'Servir chaud avec le riz.',
      ],
      prepTimeMinutes: 15,
      cookTimeMinutes: 60,
      servings: 5,
      difficulty: RecipeDifficulty.moyen,
      emoji: '🥜',
      colorValue: 0xFF8D6E63,
      rating: 4.6,
    ),
    Recipe(
      id: 'jollof-rice',
      name: 'Jollof Rice',
      country: 'Nigeria',
      category: RecipeCategory.platPrincipal,
      description:
          'Le célèbre riz africain mijoté dans une sauce tomate épicée. '
          'Festif et parfumé, il fait l\'objet d\'une grande rivalité régionale.',
      ingredients: [
        '500 g de riz parfumé',
        'Tomates fraîches et concentrée',
        'Poivrons rouges',
        'Oignons, ail',
        'Piment, thym, bouillon',
        'Poulet ou poisson',
        'Huile',
      ],
      steps: [
        'Mixer tomates, poivrons et oignons en sauce.',
        'Faire revenir la sauce avec épices et bouillon.',
        'Ajouter le riz lavé et l\'eau juste nécessaire.',
        'Couvrir et cuire à feu doux jusqu\'à absorption.',
        'Servir avec poulet ou poisson.',
      ],
      prepTimeMinutes: 20,
      cookTimeMinutes: 35,
      servings: 6,
      difficulty: RecipeDifficulty.moyen,
      emoji: '🍛',
      colorValue: 0xFFEF6C00,
      rating: 4.9,
    ),
    Recipe(
      id: 'poulet-dg',
      name: 'Poulet DG',
      country: 'Cameroun',
      category: RecipeCategory.platPrincipal,
      description:
          '« Poulet Directeur Général » : poulet sauté aux plantains mûrs '
          'frits et légumes colorés. Un plat de fête camerounais.',
      ingredients: [
        '1 poulet',
        '4 plantains mûrs',
        'Carottes, poivrons',
        'Tomates, oignons',
        'Ail, gingembre, piment',
        'Persil, huile',
      ],
      steps: [
        'Mariner le poulet avec ail, gingembre et épices.',
        'Frire les plantains coupés et les réserver.',
        'Faire dorer le poulet, ajouter les légumes émincés.',
        'Mijoter 25 minutes à couvert.',
        'Incorporer les plantains en fin de cuisson.',
      ],
      prepTimeMinutes: 20,
      cookTimeMinutes: 40,
      servings: 5,
      difficulty: RecipeDifficulty.moyen,
      emoji: '🍌',
      colorValue: 0xFFD4AC0D,
      rating: 4.8,
    ),
    Recipe(
      id: 'ndole',
      name: 'Ndolè',
      country: 'Cameroun',
      category: RecipeCategory.platPrincipal,
      description:
          'Le plat emblématique camerounais à base de feuilles de ndolè '
          'amer, d\'arachides moulues, de viande ou de poisson fumé.',
      ingredients: [
        '500 g de feuilles de ndolè',
        '200 g d\'arachides',
        'Viande et poisson fumé',
        'Crevettes',
        'Oignons, ail',
        'Huile, sel',
      ],
      steps: [
        'Faire bouillir les feuilles de ndolè pour réduire l\'amertume.',
        'Moudre les arachides en pâte.',
        'Cuire viande et poisson avec oignons.',
        'Ajouter la pâte d\'arachide et les feuilles.',
        'Incorporer les crevettes et mijoter.',
      ],
      prepTimeMinutes: 30,
      cookTimeMinutes: 90,
      servings: 6,
      difficulty: RecipeDifficulty.difficile,
      emoji: '🍃',
      colorValue: 0xFF2E7D32,
      rating: 4.7,
    ),
    Recipe(
      id: 'attieke',
      name: 'Attiéké',
      country: 'Côte d\'Ivoire',
      category: RecipeCategory.accompagnement,
      description:
          'Semoule de manioc fermenté, légère et fondante, servie '
          'généralement avec poisson grillé, tomates et oignons.',
      ingredients: [
        '500 g d\'attiéké',
        'Tomates et oignons',
        'Piment, persil',
        'Huile, sel',
        'Poisson grillé',
      ],
      steps: [
        'Réchauffer l\'attiéké à la vapeur.',
        'Préparer la sauce tomate-oignon crue.',
        'Griller le poisson.',
        'Servir l\'attiéké garni de sauce et de poisson.',
      ],
      prepTimeMinutes: 10,
      cookTimeMinutes: 15,
      servings: 4,
      difficulty: RecipeDifficulty.facile,
      emoji: '🍚',
      colorValue: 0xFFFFB300,
      rating: 4.5,
      isVegetarian: true,
    ),
    Recipe(
      id: 'alloco',
      name: 'Alloco',
      country: 'Côte d\'Ivoire',
      category: RecipeCategory.accompagnement,
      description:
          'Bananes plantain mûres frites, dorées et sucrées-salées. '
          'Un incontournable de la street food ivoirienne.',
      ingredients: [
        '4 bananes plantain mûres',
        'Huile de friture',
        'Sel',
        'Piment (optionnel)',
      ],
      steps: [
        'Éplucher et couper les plantain en morceaux.',
        'Chauffer l\'huile.',
        'Frire jusqu\'à dorure.',
        'Égoutter et saler. Servir chaud.',
      ],
      prepTimeMinutes: 5,
      cookTimeMinutes: 10,
      servings: 4,
      difficulty: RecipeDifficulty.facile,
      emoji: '🍌',
      colorValue: 0xFFF9A825,
      rating: 4.7,
      isVegetarian: true,
    ),
    Recipe(
      id: 'fufu',
      name: 'Fufu',
      country: 'Ghana',
      category: RecipeCategory.accompagnement,
      description:
          'Pâte ferme et élastique à base de manioc et de plantain, '
          'pilonnée et servie avec une soupe (lumiè, arachide, feuilles).',
      ingredients: [
        'Manioc',
        'Plantain',
        'Eau',
        'Soupe d\'accompagnement',
      ],
      steps: [
        'Cuire le manioc et le plantain.',
        'Pilonner jusqu\'à obtenir une pâte lisse.',
        'Façonner en boules.',
        'Servir avec la soupe de votre choix.',
      ],
      prepTimeMinutes: 15,
      cookTimeMinutes: 30,
      servings: 4,
      difficulty: RecipeDifficulty.moyen,
      emoji: '🥣',
      colorValue: 0xFFAFB42B,
      rating: 4.3,
      isVegetarian: true,
    ),
    Recipe(
      id: 'doro-wat',
      name: 'Doro Wat',
      country: 'Éthiopie',
      category: RecipeCategory.platPrincipal,
      description:
          'Ragoût de poulet épicé à l\'oiseau (berbéré) accompagné '
          'd\'œufs durs, servi sur la galette injera.',
      ingredients: [
        '1 poulet',
        'Oignons (beaucoup)',
        'Pâte de berbéré',
        'Beurre clarifié (niter kibbeh)',
        'Œufs durs',
        'Injera',
      ],
      steps: [
        'Faire confire les oignons sans matière grasse.',
        'Ajouter beurre, berbéré et mijoter.',
        'Cuire le poulet dans la sauce épicée.',
        'Ajouter les œufs durs en fin de cuisson.',
        'Servir sur injera.',
      ],
      prepTimeMinutes: 30,
      cookTimeMinutes: 90,
      servings: 5,
      difficulty: RecipeDifficulty.difficile,
      emoji: '🌶️',
      colorValue: 0xFFC62828,
      rating: 4.9,
    ),
    Recipe(
      id: 'couscous-royal',
      name: 'Couscous Royal',
      country: 'Maroc',
      category: RecipeCategory.platPrincipal,
      description:
          'Semoule de blé vapeur servie avec agneau, poulet, merguez '
          'et un bouillon de légumes parfumé aux épices du Maghreb.',
      ingredients: [
        '500 g de semoule',
        'Agneau, poulet, merguez',
        'Courgettes, carottes, navets',
        'Pois chiches',
        'Épices (ras el hanout)',
        'Bouillon',
      ],
      steps: [
        'Préparer le bouillon de viandes et légumes.',
        'Cuire la semoule en trois vapeurs.',
        'Égrener et beurrer la semoule.',
        'Dresser en dôme, garnir de viandes et légumes.',
      ],
      prepTimeMinutes: 30,
      cookTimeMinutes: 120,
      servings: 8,
      difficulty: RecipeDifficulty.difficile,
      emoji: '🍲',
      colorValue: 0xFFE65100,
      rating: 4.9,
    ),
    Recipe(
      id: 'beignets-haricots',
      name: 'Beignets Haricots',
      country: 'Cameroun',
      category: RecipeCategory.entree,
      description:
          'Petits beignets dorés à la farine de blé, servis avec une '
          'sauce de haricots mijotée au petit-déjeuner.',
      ingredients: [
        'Farine de blé',
        'Levure',
        'Sucre, sel',
        'Haricots blancs',
        'Oignons, tomate, épices',
      ],
      steps: [
        'Préparer une pâte à beignets et la laisser lever.',
        'Frire les beignets par cuillerées.',
        'Cuire les haricots avec oignons et tomate.',
        'Servir les beignets avec la sauce de haricots.',
      ],
      prepTimeMinutes: 20,
      cookTimeMinutes: 30,
      servings: 4,
      difficulty: RecipeDifficulty.facile,
      emoji: '🟤',
      colorValue: 0xFF6D4C41,
      rating: 4.4,
      isVegetarian: true,
    ),
    Recipe(
      id: 'bissap',
      name: 'Bissap',
      country: 'Sénégal',
      category: RecipeCategory.boisson,
      description:
          'Boisson rouge rafraîchissante infusée à partir de fleurs '
          'd\'hibiscus séchées, menthe et sucre. Servie bien fraîche.',
      ingredients: [
        'Fleurs d\'hibiscus séchées',
        'Eau',
        'Sucre',
        'Menthe fraîche',
        'Vanille (optionnel)',
      ],
      steps: [
        'Faire bouillir l\'eau et infuser les fleurs 15 minutes.',
        'Filtrer et ajouter menthe et vanille.',
        'Sucrer selon le goût.',
        'Réfrigérer et servir avec des glaçons.',
      ],
      prepTimeMinutes: 5,
      cookTimeMinutes: 20,
      servings: 6,
      difficulty: RecipeDifficulty.facile,
      emoji: '🌺',
      colorValue: 0xFFC2185B,
      rating: 4.8,
      isVegetarian: true,
    ),
    Recipe(
      id: 'bouye',
      name: 'Bouye (Pain de singe)',
      country: 'Sénégal',
      category: RecipeCategory.boisson,
      description:
          'Boisson crémeuse sucrée faite à partir de la pulpe du fruit '
          'du baobab, riche en vitamine C.',
      ingredients: [
        'Pulpe de baobab',
        'Eau',
        'Sucre',
        'Lait concentré (optionnel)',
      ],
      steps: [
        'Mélanger la pulpe de baobab avec l\'eau.',
        'Laisser reposer puis filtrer.',
        'Sucrer et parfumer au lait concentré.',
        'Servir frais.',
      ],
      prepTimeMinutes: 10,
      cookTimeMinutes: 0,
      servings: 4,
      difficulty: RecipeDifficulty.facile,
      emoji: '🥭',
      colorValue: 0xFF8E63A0,
      rating: 4.6,
      isVegetarian: true,
    ),
    Recipe(
      id: 'thiacry',
      name: 'Thiacry',
      country: 'Sénégal',
      category: RecipeCategory.dessert,
      description:
          'Semoule de mil ou de blé sucrée, cuite dans du lait '
          'caillé (lakh) et parfumée à la vanille.',
      ingredients: [
        'Semoule de mil',
        'Lait caillé',
        'Sucre',
        'Vanille',
        'Raisins secs',
      ],
      steps: [
        'Cuire la semoule à l\'eau avec vanille.',
        'Sucrer en fin de cuisson.',
        'Laisser tiédir puis mélanger au lait caillé.',
        'Parsemer de raisins secs et servir frais.',
      ],
      prepTimeMinutes: 5,
      cookTimeMinutes: 20,
      servings: 4,
      difficulty: RecipeDifficulty.facile,
      emoji: '🥛',
      colorValue: 0xFFFBC02D,
      rating: 4.5,
      isVegetarian: true,
    ),
    Recipe(
      id: 'chin-chin',
      name: 'Chin Chin',
      country: 'Nigeria',
      category: RecipeCategory.dessert,
      description:
          'Petits biscuits frits croustillants parfumés à la muscade '
          'et à la vanille. Snack sucré très populaire.',
      ingredients: [
        'Farine',
        'Sucre',
        'Œufs',
        'Beurre',
        'Lait',
        'Muscade, vanille',
        'Huile de friture',
      ],
      steps: [
        'Pétrir une pâte ferme avec tous les ingrédients.',
        'Abaisser et découper en petits losanges.',
        'Frire jusqu\'à dorure.',
        'Égoutter et conserver au sec.',
      ],
      prepTimeMinutes: 25,
      cookTimeMinutes: 20,
      servings: 8,
      difficulty: RecipeDifficulty.moyen,
      emoji: '🍪',
      colorValue: 0xFFBF360C,
      rating: 4.6,
      isVegetarian: true,
    ),
  ];

  /// Returns all recipes, sorted alphabetically by name.
  static List<Recipe> all() {
    final list = [..._recipes];
    list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return list;
  }

  /// Returns a recipe by its [id], or `null` if not found.
  static Recipe? byId(String id) {
    for (final recipe in _recipes) {
      if (recipe.id == id) return recipe;
    }
    return null;
  }

  /// Filters recipes by a search query and an optional category.
  ///
  /// The query matches against the name and the country.
  static List<Recipe> search({
    required String query,
    RecipeCategory? category,
  }) {
    final normalized = query.trim().toLowerCase();
    return all().where((recipe) {
      final matchesQuery = normalized.isEmpty ||
          recipe.name.toLowerCase().contains(normalized) ||
          recipe.country.toLowerCase().contains(normalized) ||
          recipe.category.label.toLowerCase().contains(normalized);
      final matchesCategory =
          category == null || recipe.category == category;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  /// The list of distinct countries present in the catalogue.
  static List<String> countries() {
    final set = _recipes.map((r) => r.country).toSet().toList();
    set.sort();
    return set;
  }
}

/// A warm, African-inspired seed color used for the theme.
const Color kSeedColor = Color(0xFFD84315);
