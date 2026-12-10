import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/widgets/app_state_view.dart';
import 'package:lastri_app/features/reports/domain/report_entity.dart';
import 'package:lastri_app/features/reports/presentation/widgets/report_item_card.dart';

class ReportListPage extends StatelessWidget {
  final List<ReportEntity> reports;
  final bool isAdmin;
  final String emptyTitle;
  final String emptyMessage;
  final String emptyActionLabel;
  final VoidCallback onEmptyAction;
  final ValueChanged<String>? onVerifyReport;

  const ReportListPage({
    super.key,
    required this.reports,
    required this.isAdmin,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.emptyActionLabel,
    required this.onEmptyAction,
    this.onVerifyReport,
  });

  @override
  Widget build(BuildContext context) {
    if (reports.isEmpty) {
      return AppStateView.empty(
        title: emptyTitle,
        message: emptyMessage,
        actionLabel: emptyActionLabel,
        onAction: onEmptyAction,
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.spaceXl,
        AppDimensions.spaceMd,
        AppDimensions.spaceXl,
        AppDimensions.bottomDockClearance,
      ),
      itemCount: reports.length,
      separatorBuilder: (_, _) =>
          const SizedBox(height: AppDimensions.spaceMd),
      itemBuilder: (context, index) {
        final report = reports[index];
        return ReportItemCard(
          report: report,
          showVerifyButton: isAdmin,
          onVerify: onVerifyReport != null
              ? () => onVerifyReport!(report.id)
              : null,
        );
      },
    );
  }
}