import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/soft_icon_box.dart';
import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';

class AssetAlertBanner extends StatelessWidget {
  final List<AssetUnitEntity> warningAssets;
  final ValueChanged<AssetUnitEntity> onAssetTap;

  const AssetAlertBanner({
    super.key,
    required this.warningAssets,
    required this.onAssetTap,
  });

  @override
  Widget build(BuildContext context) {
    if (warningAssets.isEmpty) return const SizedBox.shrink();

    final semantic = context.appColors;
    final colors = context.colorScheme;
    final primaryWarning = warningAssets.first;

    return Material(
      color: semantic.amberSoft,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: InkWell(
        onTap: () => onAssetTap(primaryWarning),
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceLg),
          child: Row(
            children: [
              SoftIconBox(
                icon: Icons.warning_amber_rounded,
                iconColor: semantic.amberText,
                backgroundColor: colors.surface,
              ),
              const SizedBox(width: AppDimensions.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.alertBannerTitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: semantic.amberText,
                          ),
                    ),
                    const SizedBox(height: AppDimensions.spaceXs),
                    Text(
                      '${primaryWarning.name} (${primaryWarning.note})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: semantic.amberText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}