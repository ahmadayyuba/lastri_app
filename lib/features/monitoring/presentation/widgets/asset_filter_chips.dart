import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';

enum AssetFilterOption {
  semua('Semua'),
  mobil('Mobil'),
  motor('Motor'),
  belumTercatat('Belum Tercatat');

  final String label;
  const AssetFilterOption(this.label);
}

class AssetFilterChips extends StatelessWidget {
  final AssetFilterOption selected;
  final ValueChanged<AssetFilterOption> onSelected;

  const AssetFilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: AssetFilterOption.values.map((option) {
          final isSelected = option == selected;
          return Padding(
            padding: const EdgeInsets.only(right: AppDimensions.spaceSm),
            child: InkWell(
              onTap: () => onSelected(option),
              borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
              child: Container(
                constraints: const BoxConstraints(
                  minHeight: AppDimensions.minTapTarget,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spaceLg,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? colors.secondary : colors.surface,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
                  border: Border.all(
                    color: isSelected ? colors.secondary : semantic.border,
                  ),
                ),
                child: Text(
                  option.label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? colors.onSecondary : colors.onSurface,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}