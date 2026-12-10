import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/soft_icon_box.dart';
import 'package:lastri_app/core/widgets/status_pill.dart';
import 'package:lastri_app/features/reports/domain/report_entity.dart';

class ReportItemCard extends StatelessWidget {
  final ReportEntity report;
  final bool showVerifyButton;
  final VoidCallback? onVerify;

  const ReportItemCard({
    super.key,
    required this.report,
    this.showVerifyButton = false,
    this.onVerify,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;
    final isVerified = report.status == ReportVerificationStatus.terverifikasi;
    final dateText = DateFormat('dd MMM yyyy, HH:mm').format(report.reportedAt);
    final Widget? costWidget = report.costAmount > 0
        ? Text(
            'Rp ${NumberFormat('#,###', 'id_ID').format(report.costAmount)}',
            style: Theme.of(context).textTheme.titleMedium,
          )
        : null;
    final Widget? noteWidget =
        (report.note != null && report.note!.isNotEmpty)
            ? Padding(
                padding: const EdgeInsets.only(top: AppDimensions.spaceSm),
                child: Text(
                  report.note!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              )
            : null;
    final Widget? verifyButton =
        (showVerifyButton && !isVerified && onVerify != null)
            ? Padding(
                padding: const EdgeInsets.only(top: AppDimensions.spaceMd),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(
                      double.infinity,
                      AppDimensions.minTapTarget,
                    ),
                  ),
                  onPressed: onVerify,
                  child: const Text(AppStrings.verifyReportButton),
                ),
              )
            : null;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 10 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SoftIconBox(
                  icon: report.assetUnitName != null
                      ? Icons.build_rounded
                      : Icons.receipt_long_rounded,
                  iconColor: isVerified ? semantic.emeraldText : colors.primary,
                  backgroundColor: isVerified
                      ? semantic.emeraldSoft
                      : semantic.onPrimaryMuted,
                ),
                const SizedBox(width: AppDimensions.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        report.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppDimensions.spaceXs),
                      Text(
                        '${report.categoryName}${report.assetUnitName != null ? ' • ${report.assetUnitName}' : ''}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                StatusPill(
                  label: report.status.label,
                  type: isVerified
                      ? AssetStatusType.scheduled
                      : AssetStatusType.warning,
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spaceMd),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${report.reporterName} • $dateText',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                ?costWidget,
              ],
            ),
            ?noteWidget,
            ?verifyButton,
          ],
        ),
      ),
    );
  }
}