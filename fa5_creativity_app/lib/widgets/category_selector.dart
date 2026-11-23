import 'package:flutter/material.dart';

class CategorySelector extends StatelessWidget {
  final List<String> categories;
  final Map<String, IconData> categoryIcons;
  final String selectedCategory;
  final bool isLoading;
  final ValueChanged<String> onCategorySelected;

  const CategorySelector({
    super.key,
    required this.categories,
    required this.categoryIcons,
    required this.selectedCategory,
    required this.isLoading,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CHOOSE YOUR CONCERN',
          style: textTheme.labelLarge?.copyWith(
            letterSpacing: 1.2,
            fontWeight: FontWeight.bold,
            color: colors.primary,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: categories.map((category) {
            final isSelected = selectedCategory == category;

            return ChoiceChip(
              showCheckmark: false,
              avatar: Icon(
                categoryIcons[category],
                size: 18,
                color: isSelected ? colors.onPrimary : colors.primary,
              ),
              label: Text(
                category,
                style: TextStyle(
                  color: isSelected
                      ? colors.onPrimary
                      : colors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              selected: isSelected,
              onSelected: isLoading
                  ? null
                  : (_) => onCategorySelected(category),
              selectedColor: colors.primary,
              backgroundColor: colors.surface,
              side: BorderSide(
                color: isSelected ? colors.primary : colors.outline,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
