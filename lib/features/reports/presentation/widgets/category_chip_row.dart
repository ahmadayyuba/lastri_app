import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/features/reports/domain/report_category_entity.dart';

class CategoryChipRow extends StatelessWidget {
  final List<ReportCategoryEntity> categories;
  final ReportCategoryEntity? selectedCategory;
  final ValueChanged<ReportCategoryEntity> onSelected;

  const CategoryChipRow({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return Wrap(
      spacing: AppDimensions.spaceSm,
      runSpacing: AppDimensions.spaceSm,
      children: categories.map((category) {
        final isSelected = category.id == selectedCategory?.id;

        return InkWell(
          onTap: () => onSelected(category),
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            constraints: const BoxConstraints(
              minHeight: AppDimensions.minTapTarget,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spaceLg,
              vertical: AppDimensions.spaceSm,
            ),
            decoration: BoxDecoration(
              color: isSelected ? colors.primary : colors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
              border: Border.all(
                color: isSelected ? colors.primary : semantic.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  category.requiresAssetUnit
                      ? Icons.two_wheeler_rounded
                      : Icons.inventory_2_outlined,
                  size: AppDimensions.spaceLg,
                  color: isSelected ? colors.onPrimary : colors.onSurface,
                ),
                const SizedBox(width: AppDimensions.spaceSm),
                Text(
                  category.name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isSelected ? colors.onPrimary : colors.onSurface,
                      ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}