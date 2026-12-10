import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/status_pill.dart';
import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';

class AssetDetailPage extends StatelessWidget {
  final AssetUnitEntity asset;

  const AssetDetailPage({
    super.key,
    required this.asset,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: semantic.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          AppStrings.assetDetailTitle,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.spaceXl),
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.spaceXl),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        asset.name,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    StatusPill(
                      label: asset.statusLabel,
                      type: asset.status,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spaceLg),
                _DetailRow(
                  label: 'Acuan Perawatan',
                  value: switch (asset.trackingBasis) {
                    ServiceTrackingBasis.km => 'Kilometer (KM)',
                    ServiceTrackingBasis.tanggal => 'Tanggal Berkala',
                    ServiceTrackingBasis.belumDiatur => 'Belum Diatur',
                  },
                ),
                _DetailRow(
                  label: 'Servis Terakhir',
                  value: asset.lastServiceDateLabel ?? '-',
                ),
                if (asset.lastServiceKm != null)
                  _DetailRow(
                    label: 'KM Terakhir',
                    value: '${asset.lastServiceKm} KM',
                  ),
                if (asset.nextServiceDateLabel != null)
                  _DetailRow(
                    label: 'Jadwal Berikutnya',
                    value: asset.nextServiceDateLabel!,
                  ),
                if (asset.nextServiceKm != null)
                  _DetailRow(
                    label: 'Target KM Berikutnya',
                    value: '${asset.nextServiceKm} KM',
                  ),
              ],
            ),
          ),
          if (asset.note != null && asset.note!.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.spaceLg),
            Container(
              padding: const EdgeInsets.all(AppDimensions.spaceLg),
              decoration: BoxDecoration(
                color: semantic.noteBackground,
                borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
                border: Border.all(color: semantic.noteBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Catatan Papan Monitoring',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppDimensions.spaceXs),
                  Text(
                    asset.note!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spaceMd),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}