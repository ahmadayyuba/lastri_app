import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/app_state_view.dart';
import 'package:lastri_app/core/widgets/dark_action_card.dart';
import 'package:lastri_app/core/widgets/hero_watermark_card.dart';
import 'package:lastri_app/core/widgets/metric_tile_card.dart';
import 'package:lastri_app/core/widgets/status_pill.dart';
import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';
import 'package:lastri_app/features/monitoring/presentation/pages/asset_detail_page.dart';
import 'package:lastri_app/features/monitoring/presentation/widgets/asset_alert_banner.dart';
import 'package:lastri_app/features/monitoring/presentation/widgets/asset_filter_chips.dart';
import 'package:lastri_app/features/monitoring/presentation/widgets/asset_unit_tile.dart';

class MonitoringPage extends StatefulWidget {
  final List<AssetUnitEntity> assets;
  final bool isAdmin;
  final VoidCallback onPrimaryActionTap;

  const MonitoringPage({
    super.key,
    required this.assets,
    required this.isAdmin,
    required this.onPrimaryActionTap,
  });

  @override
  State<MonitoringPage> createState() => _MonitoringPageState();
}

class _MonitoringPageState extends State<MonitoringPage> {
  AssetFilterOption _selectedFilter = AssetFilterOption.semua;

  List<AssetUnitEntity> get _filteredAssets => widget.assets.where((asset) {
        return switch (_selectedFilter) {
          AssetFilterOption.semua => true,
          AssetFilterOption.mobil => asset.type == AssetType.mobil,
          AssetFilterOption.motor => asset.type == AssetType.motor,
          AssetFilterOption.belumTercatat => !asset.hasServiceRecord,
        };
      }).toList();

  void _openDetail(AssetUnitEntity asset) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AssetDetailPage(asset: asset),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final semantic = context.appColors;
    final scheduledCount =
        widget.assets.where((item) => item.hasServiceRecord).length;
    final unrecordedCount = widget.assets.length - scheduledCount;
    final warningAssets = widget.assets
        .where((item) => item.status == AssetStatusType.warning)
        .toList();
    final visibleAssets = _filteredAssets;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.spaceXl,
        AppDimensions.spaceMd,
        AppDimensions.spaceXl,
        AppDimensions.bottomDockClearance,
      ),
      children: [
        HeroWatermarkCard(
          eyebrow: widget.isAdmin
              ? AppStrings.monitoringEyebrowAdmin
              : AppStrings.monitoringEyebrowPelapor,
          title: widget.isAdmin
              ? '${widget.assets.length} Unit Terdaftar'
              : '$scheduledCount Unit Terjadwal',
          subtitle:
              widget.isAdmin ? null : AppStrings.monitoringSubtitlePelapor,
          watermarkIcon: widget.isAdmin
              ? Icons.build_circle_outlined
              : Icons.two_wheeler_rounded,
          actionLabel: widget.isAdmin
              ? AppStrings.openRecapAction
              : AppStrings.sendReportAction,
          onAction: widget.onPrimaryActionTap,
        ),
        if (widget.isAdmin) ...[
          const SizedBox(height: AppDimensions.spaceLg),
          Row(
            children: [
              Expanded(
                child: MetricTileCard(
                  value: '$unrecordedCount',
                  label: AppStrings.unrecordedMetricLabel,
                  backgroundColor: semantic.amber,
                  watermarkIcon: Icons.pending_actions_rounded,
                  onTap: () => setState(
                    () => _selectedFilter = AssetFilterOption.belumTercatat,
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.spaceMd),
              Expanded(
                child: MetricTileCard(
                  value: '$scheduledCount',
                  label: AppStrings.scheduledMetricLabel,
                  backgroundColor: semantic.emerald,
                  watermarkIcon: Icons.event_available_rounded,
                  onTap: () => setState(
                    () => _selectedFilter = AssetFilterOption.semua,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceLg),
          DarkActionCard(
            title: AppStrings.monthlyReportCardTitle,
            subtitle: AppStrings.monthlyReportCardSubtitle,
            actionTooltip: AppStrings.openRecapAction,
            onTap: widget.onPrimaryActionTap,
          ),
        ],
        if (warningAssets.isNotEmpty) ...[
          const SizedBox(height: AppDimensions.spaceLg),
          AssetAlertBanner(
            warningAssets: warningAssets,
            onAssetTap: _openDetail,
          ),
        ],
        const SizedBox(height: AppDimensions.spaceXl),
        AssetFilterChips(
          selected: _selectedFilter,
          onSelected: (option) => setState(() => _selectedFilter = option),
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        if (visibleAssets.isEmpty)
          AppStateView.empty(
            title: AppStrings.emptyFilterTitle,
            message: AppStrings.emptyFilterMessage,
            actionLabel: AssetFilterOption.semua.label,
            onAction: () =>
                setState(() => _selectedFilter = AssetFilterOption.semua),
          )
        else
          ...visibleAssets.map(
            (asset) => Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.spaceMd),
              child: AssetUnitTile(
                asset: asset,
                onTap: () => _openDetail(asset),
              ),
            ),
          ),
      ],
    );
  }
}