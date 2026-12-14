import 'package:lastri_app/features/recap/domain/category_recap_summary.dart';
import 'package:lastri_app/features/reports/domain/report_entity.dart';

class MonthlyRecapEntity {
  final String periodLabel;
  final int totalReports;
  final int verifiedReports;
  final int totalCost;
  final List<CategoryRecapSummary> categorySummaries;
  final List<ReportEntity> reports;

  const MonthlyRecapEntity({
    required this.periodLabel,
    required this.totalReports,
    required this.verifiedReports,
    required this.totalCost,
    required this.categorySummaries,
    required this.reports,
  });

  factory MonthlyRecapEntity.fromReports({
    required String periodLabel,
    required List<ReportEntity> reports,
  }) {
    var verifiedCount = 0;
    var costSum = 0;
    final grouped = <String, ({int count, int cost})>{};

    for (final report in reports) {
      if (report.status == ReportVerificationStatus.terverifikasi) {
        verifiedCount++;
      }
      costSum += report.costAmount;

      final prev = grouped[report.categoryName];
      grouped[report.categoryName] = (
        count: (prev?.count ?? 0) + 1,
        cost: (prev?.cost ?? 0) + report.costAmount,
      );
    }

    final summaries = grouped.entries
        .map(
          (entry) => CategoryRecapSummary(
            categoryName: entry.key,
            reportCount: entry.value.count,
            totalCost: entry.value.cost,
          ),
        )
        .toList()
      ..sort((a, b) => b.totalCost.compareTo(a.totalCost));

    return MonthlyRecapEntity(
      periodLabel: periodLabel,
      totalReports: reports.length,
      verifiedReports: verifiedCount,
      totalCost: costSum,
      categorySummaries: List.unmodifiable(summaries),
      reports: List.unmodifiable(reports),
    );
  }
}
