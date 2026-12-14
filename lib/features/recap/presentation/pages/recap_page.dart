import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/widgets/app_state_view.dart';
import 'package:lastri_app/core/widgets/dark_action_card.dart';
import 'package:lastri_app/features/recap/domain/monthly_recap_entity.dart';
import 'package:lastri_app/features/recap/presentation/widgets/category_breakdown_tile.dart';
import 'package:lastri_app/features/recap/presentation/widgets/recap_period_selector.dart';
import 'package:lastri_app/features/recap/presentation/widgets/recap_summary_hero.dart';
import 'package:lastri_app/features/reports/domain/report_entity.dart';
import 'package:lastri_app/features/reports/domain/report_repository.dart';

class RecapPage extends StatefulWidget {
  final ReportRepository reportRepository;
  final VoidCallback onViewReportsTap;
  final int refreshTick;

  const RecapPage({
    super.key,
    required this.reportRepository,
    required this.onViewReportsTap,
    this.refreshTick = 0,
  });

  @override
  State<RecapPage> createState() => _RecapPageState();
}

class _RecapPageState extends State<RecapPage> {
  static const List<String> _monthNames = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  late DateTime _selectedMonth;
  late Future<List<ReportEntity>> _reportsFuture;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedMonth = DateTime(now.year, now.month);
    _reportsFuture = widget.reportRepository.getAllReports();
  }

  @override
  void didUpdateWidget(covariant RecapPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTick != widget.refreshTick) {
      _reloadReports();
    }
  }

  void _reloadReports() {
    setState(() {
      _reportsFuture = widget.reportRepository.getAllReports();
    });
  }

  void _shiftMonth(int delta) {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + delta);
    });
  }

  String get _periodLabel =>
      '${_monthNames[_selectedMonth.month - 1]} ${_selectedMonth.year}';

  String _buildSummaryText(MonthlyRecapEntity recap) {
    final buffer = StringBuffer()
      ..writeln('${AppStrings.recapPageTitle} - ${recap.periodLabel}')
      ..writeln('${AppStrings.recapTotalReportsLabel}: ${recap.totalReports}')
      ..writeln(
        '${AppStrings.recapVerifiedCountLabel}: ${recap.verifiedReports}',
      )
      ..writeln(
        '${AppStrings.recapTotalCostEyebrow}: Rp ${NumberFormat('#,###', 'id_ID').format(recap.totalCost)}',
      )
      ..writeln()
      ..writeln('${AppStrings.recapCategorySectionTitle}:');

    for (final item in recap.categorySummaries) {
      final cost = NumberFormat('#,###', 'id_ID').format(item.totalCost);
      buffer.writeln(
        '- ${item.categoryName}: ${item.reportCount} ${AppStrings.recapReportCountSuffix} (Rp $cost)',
      );
    }
    return buffer.toString().trim();
  }

  void _showPreviewSheet(MonthlyRecapEntity recap) {
    final summaryText = _buildSummaryText(recap);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.spaceXl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  AppStrings.recapPreviewSheetTitle,
                  style: Theme.of(sheetContext).textTheme.titleLarge,
                ),
                const SizedBox(height: AppDimensions.spaceMd),
                Text(
                  summaryText,
                  style: Theme.of(sheetContext).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppDimensions.spaceMd),
                Text(
                  AppStrings.recapExportPdfNote,
                  style: Theme.of(sheetContext).textTheme.bodySmall,
                ),
                const SizedBox(height: AppDimensions.spaceLg),
                ElevatedButton(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: summaryText));
                    if (!sheetContext.mounted) return;
                    Navigator.of(sheetContext).pop();
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(AppStrings.recapCopiedSuccess),
                      ),
                    );
                  },
                  child: const Text(AppStrings.recapCopySummaryButton),
                ),
                const SizedBox(height: AppDimensions.spaceSm),
                TextButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text(AppStrings.recapCloseButton),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ReportEntity>>(
      future: _reportsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return AppStateView.loading();
        }
        if (snapshot.hasError) {
          return AppStateView.error(
            message: AppStrings.reportsLoadError,
            onRetry: _reloadReports,
          );
        }

        final allReports = snapshot.data ?? [];
        final periodReports = allReports.where((report) {
          return report.reportedAt.year == _selectedMonth.year &&
              report.reportedAt.month == _selectedMonth.month;
        }).toList();

        final recap = MonthlyRecapEntity.fromReports(
          periodLabel: _periodLabel,
          reports: periodReports,
        );

        final Widget? emptyState = periodReports.isEmpty
            ? AppStateView.empty(
                title: AppStrings.recapEmptyTitle,
                message: AppStrings.recapEmptyMessage,
                actionLabel: AppStrings.recapEmptyAction,
                onAction: widget.onViewReportsTap,
              )
            : null;

        final Widget? recapContent = periodReports.isNotEmpty
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RecapSummaryHero(recap: recap),
                  const SizedBox(height: AppDimensions.spaceLg),
                  DarkActionCard(
                    title: AppStrings.recapPreviewActionTitle,
                    subtitle: AppStrings.recapPreviewActionSubtitle,
                    actionIcon: Icons.description_outlined,
                    actionTooltip: AppStrings.recapPreviewTooltip,
                    onTap: () => _showPreviewSheet(recap),
                  ),
                  const SizedBox(height: AppDimensions.spaceXl),
                  Text(
                    AppStrings.recapCategorySectionTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppDimensions.spaceMd),
                  ...recap.categorySummaries.map(
                    (summary) => Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppDimensions.spaceMd,
                      ),
                      child: CategoryBreakdownTile(
                        summary: summary,
                        totalRecapCost: recap.totalCost,
                      ),
                    ),
                  ),
                ],
              )
            : null;

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.spaceXl,
            AppDimensions.spaceMd,
            AppDimensions.spaceXl,
            AppDimensions.bottomDockClearance,
          ),
          children: [
            Text(
              AppStrings.recapPageTitle,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: AppDimensions.spaceXs),
            Text(
              AppStrings.recapPageSubtitle,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            RecapPeriodSelector(
              periodLabel: _periodLabel,
              onPreviousMonth: () => _shiftMonth(-1),
              onNextMonth: () => _shiftMonth(1),
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 240),
              child: KeyedSubtree(
                key: ValueKey(_periodLabel),
                child: Column(
                  children: [
                    ?emptyState,
                    ?recapContent,
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
