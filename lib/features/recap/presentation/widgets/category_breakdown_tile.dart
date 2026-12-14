import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/soft_icon_box.dart';
import 'package:lastri_app/features/recap/domain/category_recap_summary.dart';

class CategoryBreakdownTile extends StatelessWidget {
  final CategoryRecapSummary summary;
  final int totalRecapCost;

  const CategoryBreakdownTile({
    super.key,
    required this.summary,
    required this.totalRecapCost,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;
    final ratio = totalRecapCost > 0
        ? (summary.totalCost / totalRecapCost).clamp(0.0, 1.0)
        : 0.0;
    final formattedCost =
        'Rp ${NumberFormat('#,###', 'id_ID').format(summary.totalCost)}';

    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceLg),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SoftIconBox(
                icon: Icons.pie_chart_rounded,
                iconColor: colors.primary,
                backgroundColor: semantic.onPrimaryMuted,
              ),
              const SizedBox(width: AppDimensions.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      summary.categoryName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppDimensions.spaceXs),
                    Text(
                      '${summary.reportCount} ${AppStrings.recapReportCountSuffix}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Text(
                formattedCost,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceMd),
          LayoutBuilder(
            builder: (context, constraints) {
              return Container(
                width: double.infinity,
                height: AppDimensions.spaceSm,
                decoration: BoxDecoration(
                  color: semantic.onPrimaryMuted,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
                ),
                alignment: Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  width: constraints.maxWidth * ratio,
                  height: AppDimensions.spaceSm,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
