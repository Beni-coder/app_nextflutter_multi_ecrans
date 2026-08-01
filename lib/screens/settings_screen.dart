import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';

/// Settings & "About" screen. Hosts the light/dark theme switch and some
/// information about the project.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Réglages'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionCard(
            title: 'Apparence',
            icon: Icons.palette_outlined,
            children: [
              const _ThemeSelector(),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'À propos',
            icon: Icons.info_outline_rounded,
            children: [
              ListTile(
                leading: const CircleAvatar(child: Text('🍲')),
                title: const Text('Saveurs d\'Afrique'),
                subtitle: const Text('Version 1.0.0'),
                contentPadding: EdgeInsets.zero,
              ),
              ListTile(
                leading: const Icon(Icons.menu_book_rounded),
                title: const Text('Recettes'),
                subtitle: const Text(
                  'Catalogue de plats africains avec recherche, '
                  'détails et proposition de recettes.',
                ),
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Fonctionnalités',
            icon: Icons.star_outline_rounded,
            children: [
              for (final feature in const [
                'Navigation par GoRouter',
                'Thème clair / sombre',
                'Recherche et filtrage par catégorie',
                'Favoris persistants à l\'exécution',
                'Formulaire de recette validé',
                'Interface responsive mobile / tablette',
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        color: theme.colorScheme.primary,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(feature)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Projet Flutter pédagogique — multi-écrans avec navigation.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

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
                Icon(icon, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _ThemeSelector extends StatelessWidget {
  const _ThemeSelector();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final current = context.watch<ThemeProvider>().mode;
    final options = const [
      (ThemeMode.system, 'Système', Icons.brightness_auto_rounded),
      (ThemeMode.light, 'Clair', Icons.light_mode_rounded),
      (ThemeMode.dark, 'Sombre', Icons.dark_mode_rounded),
    ];
    return RadioGroup<ThemeMode>(
      groupValue: current,
      onChanged: (value) {
        if (value != null) {
          context.read<ThemeProvider>().mode = value;
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (mode, label, icon) in options)
            RadioListTile<ThemeMode>(
              contentPadding: EdgeInsets.zero,
              value: mode,
              toggleable: false,
              title: Row(
                children: [
                  Icon(
                    icon,
                    size: 20,
                    color: mode == current
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                  Text(label),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
