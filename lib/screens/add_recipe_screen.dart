import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/recipes_provider.dart';
import '../router/app_router.dart';

const _emojiChoices = [
  '🍴', '🍚', '🍗', '🐟', '🥜', '🌶️', '🍲', '🍛',
  '🥗', '🍰', '🍪', '🥤', '🌺', '🍌', '🥣', '🟤',
];

const _colorChoices = [
  Color(0xFFE53935),
  Color(0xFFD84315),
  Color(0xFFEF6C00),
  Color(0xFFFFA726),
  Color(0xFFFBC02D),
  Color(0xFF7CB342),
  Color(0xFF2E7D32),
  Color(0xFF00897B),
  Color(0xFFAFB42B),
  Color(0xFF8E63A0),
  Color(0xFF6D4C41),
  Color(0xFF455A64),
];

/// Form to propose a new recipe. At least three fields are validated
/// (name, country, description, ingredients, steps, durations...).
class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  final _nameController = TextEditingController();
  final _countryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _stepsController = TextEditingController();
  final _prepTimeController = TextEditingController(text: '15');
  final _cookTimeController = TextEditingController(text: '30');
  final _servingsController = TextEditingController(text: '4');

  RecipeCategory _category = RecipeCategory.platPrincipal;
  RecipeDifficulty _difficulty = RecipeDifficulty.moyen;
  String _emoji = '🍴';
  Color _color = const Color(0xFFD84315);
  bool _isVegetarian = false;

  @override
  void dispose() {
    _scrollController.dispose();
    for (final c in [
      _nameController,
      _countryController,
      _descriptionController,
      _ingredientsController,
      _stepsController,
      _prepTimeController,
      _cookTimeController,
      _servingsController,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Proposer une recette'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _AppearancePicker(
                emoji: _emoji,
                color: _color,
                onEmojiChanged: (e) => setState(() => _emoji = e),
                onColorChanged: (c) => setState(() => _color = c),
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('field_name'),
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nom de la recette *',
                  hintText: 'Ex : Mafé de bœuf',
                  prefixIcon: Icon(Icons.restaurant_menu_rounded),
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: _required(min: 2, field: 'le nom'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('field_country'),
                controller: _countryController,
                decoration: const InputDecoration(
                  labelText: 'Pays ou région *',
                  hintText: 'Ex : Mali',
                  prefixIcon: Icon(Icons.public_rounded),
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: _required(min: 2, field: 'le pays'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _CategoryPicker(
                      label: 'Catégorie',
                      value: _category.label,
                      icon: Icons.category_rounded,
                      onTap: () => _pickCategory(context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _CategoryPicker(
                      label: 'Difficulté',
                      value: _difficulty.label,
                      icon: Icons.trending_up_rounded,
                      onTap: () => _pickDifficulty(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('field_description'),
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description *',
                  hintText: 'Décrivez le plat, son origine, son goût...',
                  prefixIcon: Icon(Icons.info_outline_rounded),
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
                validator: _required(min: 15, field: 'la description'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('field_ingredients'),
                controller: _ingredientsController,
                decoration: const InputDecoration(
                  labelText: 'Ingrédients *',
                  helperText: 'Un ingrédient par ligne',
                  hintText: '500 g de viande\n2 oignons\n...',
                  prefixIcon: Icon(Icons.shopping_basket_outlined),
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 4,
                validator: (value) {
                  final list = _splitLines(value);
                  if (list.length < 2) {
                    return 'Indiquez au moins 2 ingrédients (un par ligne).';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                key: const ValueKey('field_steps'),
                controller: _stepsController,
                decoration: const InputDecoration(
                  labelText: 'Étapes *',
                  helperText: 'Une étape par ligne',
                  hintText: 'Couper la viande...\nFaire revenir les oignons...',
                  prefixIcon: Icon(Icons.format_list_numbered_rounded),
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 4,
                validator: (value) {
                  final list = _splitLines(value);
                  if (list.length < 2) {
                    return 'Décrivez au moins 2 étapes (une par ligne).';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _NumberField(
                      key: const ValueKey('field_prep'),
                      controller: _prepTimeController,
                      label: 'Prép. (min) *',
                      icon: Icons.access_time_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _NumberField(
                      key: const ValueKey('field_cook'),
                      controller: _cookTimeController,
                      label: 'Cuisson (min) *',
                      icon: Icons.local_fire_department_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _NumberField(
                      key: const ValueKey('field_servings'),
                      controller: _servingsController,
                      label: 'Pers. *',
                      icon: Icons.people_alt_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Recette végétarienne'),
                secondary: Icon(
                  Icons.eco_rounded,
                  color: _isVegetarian ? Colors.green : null,
                ),
                value: _isVegetarian,
                onChanged: (v) => setState(() => _isVegetarian = v),
              ),
              const SizedBox(height: 8),
              Text(
                '* champs obligatoires',
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                key: const ValueKey('submit_recipe'),
                onPressed: _submit,
                icon: const Icon(Icons.check_rounded),
                label: const Text('Publier la recette'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => context.pop(),
                child: const Text('Annuler'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickCategory(BuildContext context) async {
    final result = await showModalBottomSheet<RecipeCategory>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Choisir une catégorie',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final c in RecipeCategory.values)
              ListTile(
                leading: Text(c.emoji, style: const TextStyle(fontSize: 22)),
                title: Text(c.label),
                trailing: _category == c
                    ? const Icon(Icons.check, color: Colors.green)
                    : null,
                onTap: () => Navigator.pop(context, c),
              ),
          ],
        ),
      ),
    );
    if (result != null) setState(() => _category = result);
  }

  Future<void> _pickDifficulty(BuildContext context) async {
    final result = await showModalBottomSheet<RecipeDifficulty>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Choisir la difficulté',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final d in RecipeDifficulty.values)
              ListTile(
                leading: const Icon(Icons.trending_up_rounded),
                title: Text(d.label),
                trailing: _difficulty == d
                    ? const Icon(Icons.check, color: Colors.green)
                    : null,
                onTap: () => Navigator.pop(context, d),
              ),
          ],
        ),
      ),
    );
    if (result != null) setState(() => _difficulty = result);
  }

  void _submit() {
    final messenger = ScaffoldMessenger.of(context);
    if (!_formKey.currentState!.validate()) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Veuillez corriger les champs en rouge.'),
        ),
      );
      return;
    }

    final recipe = context.read<RecipesProvider>().add(
          name: _nameController.text.trim(),
          country: _countryController.text.trim(),
          category: _category,
          description: _descriptionController.text.trim(),
          ingredients: _splitLines(_ingredientsController.text),
          steps: _splitLines(_stepsController.text),
          prepTimeMinutes: int.parse(_prepTimeController.text),
          cookTimeMinutes: int.parse(_cookTimeController.text),
          servings: int.parse(_servingsController.text),
          difficulty: _difficulty,
          emoji: _emoji,
          colorValue: _color.toARGB32(),
          isVegetarian: _isVegetarian,
        );

    messenger.showSnackBar(
      const SnackBar(content: Text('Recette publiée avec succès !')),
    );
    // Replace the form by the freshly created recipe detail.
    context.go(AppRoute.home);
    context.push(AppRoute.recipe(recipe.id));
  }

  static List<String> _splitLines(String? value) {
    if (value == null || value.trim().isEmpty) return const [];
    return value
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  /// Builds a validator that requires a non-empty value of a minimum length.
  static String? Function(String?) _required({
    required int min,
    required String field,
  }) {
    return (value) {
      final text = value?.trim() ?? '';
      if (text.isEmpty) return 'Veuillez renseigner $field.';
      if (text.length < min) {
        return 'Trop court : $min caractères minimum pour $field.';
      }
      return null;
    };
  }
}

class _AppearancePicker extends StatelessWidget {
  const _AppearancePicker({
    required this.emoji,
    required this.color,
    required this.onEmojiChanged,
    required this.onColorChanged,
  });

  final String emoji;
  final Color color;
  final ValueChanged<String> onEmojiChanged;
  final ValueChanged<Color> onColorChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Text(emoji, style: const TextStyle(fontSize: 30)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Apparence de la recette',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Emoji'),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final e in _emojiChoices)
                  ChoiceChip(
                    label: Text(e, style: const TextStyle(fontSize: 18)),
                    selected: e == emoji,
                    onSelected: (_) => onEmojiChanged(e),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Couleur'),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in _colorChoices)
                  InkWell(
                    onTap: () => onColorChanged(c),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: color == c
                            ? Border.all(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.6),
                                width: 3,
                              )
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryPicker extends StatelessWidget {
  const _CategoryPicker({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                value,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            Icon(
              Icons.arrow_drop_down_rounded,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: key,
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        final n = int.tryParse(value ?? '');
        if (n == null || n < 0) return 'Invalide';
        return null;
      },
    );
  }
}
