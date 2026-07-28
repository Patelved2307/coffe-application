import 'package:flutter/material.dart';

import '../models/product.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final ProductCategory? selectedCategory;
  final ValueChanged<ProductCategory?> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        ChoiceChip(
          label: const Text('All'),
          selected: selectedCategory == null,
          onSelected: (_) => onCategorySelected(null),
        ),
        for (final category in ProductCategory.values)
          ChoiceChip(
            label: Text(category.label),
            selected: selectedCategory == category,
            onSelected: (_) => onCategorySelected(category),
          ),
      ],
    );
  }
}
