import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/hero_watermark_card.dart';
import 'package:lastri_app/core/widgets/metric_tile_card.dart';
import 'package:lastri_app/features/recap/domain/monthly_recap_entity.dart';

class RecapSummaryHero extends StatelessWidget {
  final MonthlyRecapEntity recap;

  const RecapSummaryHero({
    super.key,
    required this.recap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;
    final formattedCost =
        'Rp ${NumberFormat('#,###', 'id_ID').format(recap.totalCost)}';

    return Column(
      children: [
        HeroWatermarkCard(
          eyebrow: AppStrings.recapTotalCostEyebrow,
          title: formattedCost,
          subtitle: recap.periodLabel,
          watermarkIcon: Icons.account_balance_wallet_rounded,
        ),
        const SizedBox(height: AppDimensions.spaceMd),
        Row(
          children: [
            Expanded(
              child: MetricTileCard(
                value: '${recap.totalReports}',
                label: AppStrings.recapTotalReportsLabel,
                backgroundColor: colors.secondary,
                watermarkIcon: Icons.receipt_long_rounded,
              ),
            ),
            const SizedBox(width: AppDimensions.spaceMd),
            Expanded(
              child: MetricTileCard(
                value: '${recap.verifiedReports}',
                label: AppStrings.recapVerifiedCountLabel,
                backgroundColor: semantic.emerald,
                watermarkIcon: Icons.verified_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
