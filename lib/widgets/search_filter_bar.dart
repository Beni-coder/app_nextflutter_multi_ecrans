import 'package:flutter/material.dart';

import '../models/recipe.dart';

/// Reusable search field + horizontal category filter row.
///
/// Emits changes through [onChanged] (query text) and [onCategorySelected].
/// The text value is controlled by the parent through [query]; this widget
/// only owns the underlying text controller to keep the cursor stable.
class SearchFilterBar extends StatefulWidget {
  const SearchFilterBar({
    super.key,
    required this.query,
    required this.selectedCategory,
    required this.onChanged,
    required this.onCategorySelected,
    this.hintText = 'Rechercher un plat, un pays...',
  });

  final String query;
  final RecipeCategory? selectedCategory;
  final ValueChanged<String> onChanged;
  final ValueChanged<RecipeCategory?> onCategorySelected;
  final String hintText;

  @override
  State<SearchFilterBar> createState() => _SearchFilterBarState();
}

class _SearchFilterBarState extends State<SearchFilterBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.query);
    _controller.addListener(_handleControllerChange);
  }

  @override
  void didUpdateWidget(covariant SearchFilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Keep the field in sync when the parent resets the query (e.g. clear).
    if (widget.query != _controller.text) {
      _controller.text = widget.query;
      _controller.selection = TextSelection.collapsed(
        offset: widget.query.length,
      );
    }
  }

  void _handleControllerChange() {
    if (_controller.text != widget.query) {
      widget.onChanged(_controller.text);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleControllerChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: widget.query.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Effacer',
                    icon: const Icon(Icons.clear_rounded),
                    onPressed: () => widget.onChanged(''),
                  ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            filled: true,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _CategoryChip(
                label: 'Tous',
                emoji: '🌐',
                selected: widget.selectedCategory == null,
                onTap: () => widget.onCategorySelected(null),
              ),
              const SizedBox(width: 8),
              for (final category in RecipeCategory.values) ...[
                _CategoryChip(
                  label: category.label,
                  emoji: category.emoji,
                  selected: widget.selectedCategory == category,
                  onTap: () => widget.onCategorySelected(
                    widget.selectedCategory == category ? null : category,
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.emoji,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String emoji;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelColor = selected
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurfaceVariant;
    return FilterChip(
      // Emoji in the avatar slot + plain text label avoids any Row inside
      // the chip label (which overflowed on smaller layouts).
      avatar: Text(emoji, style: const TextStyle(fontSize: 15)),
      label: Text(
        label,
        style: TextStyle(color: labelColor),
        overflow: TextOverflow.ellipsis,
      ),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: theme.colorScheme.primary,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
