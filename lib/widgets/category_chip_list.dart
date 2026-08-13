import 'package:flutter/material.dart';

import '../models/destination.dart';

/// Liste horizontale de filtres par catégorie ("Toutes" + une par
/// [DestinationCategory]). Purement présentationnel : la logique de
/// filtrage reste dans l'écran appelant.
class CategoryChipList extends StatelessWidget {
  final DestinationCategory? selectedCategory;
  final ValueChanged<DestinationCategory?> onSelected;

  const CategoryChipList({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: const Text('Toutes'),
              selected: selectedCategory == null,
              onSelected: (_) => onSelected(null),
            ),
          ),
          for (final category in DestinationCategory.values)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                avatar: Icon(category.icon, size: 16),
                label: Text(category.label),
                selected: selectedCategory == category,
                onSelected: (_) => onSelected(category),
              ),
            ),
        ],
      ),
    );
  }
}
