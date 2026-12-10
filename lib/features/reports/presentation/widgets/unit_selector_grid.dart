import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';

class UnitSelectorGrid extends StatelessWidget {
  final List<AssetUnitEntity> assets;
  final AssetUnitEntity? selectedAsset;
  final ValueChanged<AssetUnitEntity> onSelected;

  const UnitSelectorGrid({
    super.key,
    required this.assets,
    required this.selectedAsset,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: assets.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppDimensions.spaceSm,
        crossAxisSpacing: AppDimensions.spaceSm,
        childAspectRatio: 2.7,
      ),
      itemBuilder: (context, index) {
        final unit = assets[index];
        final isSelected = unit.id == selectedAsset?.id;

        return InkWell(
          onTap: () => onSelected(unit),
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spaceMd,
            ),
            decoration: BoxDecoration(
              color: isSelected ? colors.secondary : colors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
              border: Border.all(
                color: isSelected ? colors.secondary : semantic.border,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  unit.type == AssetType.mobil
                      ? Icons.directions_car_rounded
                      : Icons.two_wheeler_rounded,
                  size: AppDimensions.spaceLg,
                  color: isSelected ? colors.onSecondary : colors.primary,
                ),
                const SizedBox(width: AppDimensions.spaceSm),
                Expanded(
                  child: Text(
                    unit.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? colors.onSecondary
                              : colors.onSurface,
                        ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
