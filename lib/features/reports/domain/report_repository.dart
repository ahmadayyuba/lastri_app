import 'package:lastri_app/features/reports/domain/report_category_entity.dart';
import 'package:lastri_app/features/reports/domain/report_entity.dart';

abstract class ReportRepository {
  Future<List<ReportCategoryEntity>> getActiveCategories();
  Future<List<ReportEntity>> getAllReports();
  Future<List<ReportEntity>> getReportsByReporter(String reporterId);
  Future<void> submitReport(ReportEntity report);
  Future<void> verifyReport(String reportId);
}