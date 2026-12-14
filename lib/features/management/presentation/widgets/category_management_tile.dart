import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/soft_icon_box.dart';
import 'package:lastri_app/features/reports/domain/report_category_entity.dart';

class CategoryManagementTile extends StatelessWidget {
  final ReportCategoryEntity category;
  final ValueChanged<bool> onToggle;

  const CategoryManagementTile({
    super.key,
    required this.category,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;
    final isActive = category.isActive;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.all(AppDimensions.spaceLg),
      decoration: BoxDecoration(
        color: isActive ? colors.surface : semantic.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        border: Border.all(
          color: isActive ? semantic.border : semantic.surfaceSubtle,
        ),
      ),
      child: Row(
        children: [
          SoftIconBox(
            icon: category.requiresAssetUnit
                ? Icons.two_wheeler_rounded
                : Icons.inventory_2_outlined,
            iconColor: isActive ? colors.primary : semantic.textSecondary,
            backgroundColor:
                isActive ? semantic.onPrimaryMuted : semantic.border,
          ),
          const SizedBox(width: AppDimensions.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: isActive
                            ? colors.onSurface
                            : semantic.textSecondary,
                      ),
                ),
                const SizedBox(height: AppDimensions.spaceXs),
                Text(
                  category.requiresAssetUnit
                      ? AppStrings.requiresUnitBadge
                      : AppStrings.generalCategoryBadge,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimensions.spaceSm),
          Switch(
            value: isActive,
            onChanged: onToggle,
          ),
        ],
      ),
    );
  }
}
