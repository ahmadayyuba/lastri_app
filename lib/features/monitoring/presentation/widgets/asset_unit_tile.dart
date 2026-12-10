import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/soft_icon_box.dart';
import 'package:lastri_app/core/widgets/status_pill.dart';
import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';

class AssetUnitTile extends StatelessWidget {
  final AssetUnitEntity asset;
  final VoidCallback onTap;

  const AssetUnitTile({
    super.key,
    required this.asset,
    required this.onTap,
  });

  String _buildScheduleSummary() {
    if (!asset.hasServiceRecord) {
      return 'Jadwal servis belum diatur';
    }
    if (asset.trackingBasis == ServiceTrackingBasis.km) {
      return 'Terakhir KM ${asset.lastServiceKm} • Berikutnya KM ${asset.nextServiceKm}';
    }
    return 'Terakhir ${asset.lastServiceDateLabel} • Berikutnya ${asset.nextServiceDateLabel}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    final (iconColor, iconBg) = switch (asset.status) {
      AssetStatusType.scheduled => (semantic.emeraldText, semantic.emeraldSoft),
      AssetStatusType.warning => (semantic.amberText, semantic.amberSoft),
      AssetStatusType.overdue => (semantic.dangerText, semantic.dangerSoft),
      AssetStatusType.empty => (colors.primary, semantic.onPrimaryMuted),
    };

    return Material(
      color: colors.surface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spaceLg),
          child: Row(
            children: [
              SoftIconBox(
                icon: asset.type == AssetType.mobil
                    ? Icons.directions_car_rounded
                    : Icons.two_wheeler_rounded,
                iconColor: iconColor,
                backgroundColor: iconBg,
              ),
              const SizedBox(width: AppDimensions.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      asset.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppDimensions.spaceXs),
                    Text(
                      _buildScheduleSummary(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimensions.spaceSm),
              StatusPill(
                label: asset.statusLabel,
                type: asset.status,
              ),
            ],
          ),
        ),
      ),
    );
  }
}