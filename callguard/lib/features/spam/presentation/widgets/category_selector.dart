import 'package:flutter/material.dart';
import 'package:callguard/l10n/app_localizations.dart';

class CategorySelector extends StatelessWidget {
  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String> onCategorySelected;
  final AppLocalizations t;

  const CategorySelector({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.1,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        final isSelected = category == selectedCategory;
        final categoryInfo = _getCategoryInfo(category);

        return Material(
          color: isSelected
              ? categoryInfo.color.withValues(alpha: 0.2)
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => onCategorySelected(category),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? categoryInfo.color
                      : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    categoryInfo.icon,
                    color: isSelected
                        ? categoryInfo.color
                        : theme.colorScheme.onSurfaceVariant,
                    size: 28,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    categoryInfo.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected
                          ? categoryInfo.color
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  _CategoryInfo _getCategoryInfo(String category) {
    switch (category) {
      case 'spam':
        return _CategoryInfo(
          icon: Icons.report_rounded,
          color: Colors.red,
          label: t.report_category_spam,
        );
      case 'scam':
        return _CategoryInfo(
          icon: Icons.gpp_bad_rounded,
          color: Colors.deepOrange,
          label: t.report_category_scam,
        );
      case 'telemarketing':
        return _CategoryInfo(
          icon: Icons.phone_rounded,
          color: Colors.orange,
          label: t.report_category_telemarketing,
        );
      case 'fraud':
        return _CategoryInfo(
          icon: Icons.warning_rounded,
          color: Colors.red.shade900,
          label: t.report_category_fraud,
        );
      case 'business':
        return _CategoryInfo(
          icon: Icons.business_rounded,
          color: Colors.blue,
          label: t.report_category_business,
        );
      case 'personal':
        return _CategoryInfo(
          icon: Icons.person_rounded,
          color: Colors.green,
          label: t.report_category_personal,
        );
      default:
        return _CategoryInfo(
          icon: Icons.report_rounded,
          color: Colors.grey,
          label: category,
        );
    }
  }
}

class _CategoryInfo {
  final IconData icon;
  final Color color;
  final String label;

  const _CategoryInfo({
    required this.icon,
    required this.color,
    required this.label,
  });
}
