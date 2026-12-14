import 'package:lastri_app/features/reports/domain/report_category_entity.dart';
import 'package:lastri_app/features/reports/domain/report_entity.dart';
import 'package:lastri_app/features/reports/domain/report_repository.dart';

class LocalReportRepository implements ReportRepository {
  static const List<ReportCategoryEntity> _defaultCategories = [
    ReportCategoryEntity(
      id: 'cat-servis',
      name: 'Servis & Ganti Oli',
      requiresAssetUnit: true,
    ),
    ReportCategoryEntity(
      id: 'cat-bbm',
      name: 'BBM Operasional',
      requiresAssetUnit: true,
    ),
    ReportCategoryEntity(
      id: 'cat-fasilitas',
      name: 'Fasilitas Pondok',
      requiresAssetUnit: false,
    ),
    ReportCategoryEntity(
      id: 'cat-inventaris',
      name: 'Inventaris Umum',
      requiresAssetUnit: false,
    ),
  ];

  final List<ReportCategoryEntity> _categories = List.of(_defaultCategories);
  final List<ReportEntity> _reports = [];

  @override
  Future<List<ReportCategoryEntity>> getActiveCategories() async {
    return _categories.where((item) => item.isActive).toList();
  }

  @override
  Future<List<ReportCategoryEntity>> getAllCategories() async {
    return List.unmodifiable(_categories);
  }

  @override
  Future<void> addCategory({
    required String name,
    required bool requiresAssetUnit,
  }) async {
    _categories.add(
      ReportCategoryEntity(
        id: 'cat-${DateTime.now().millisecondsSinceEpoch}',
        name: name.trim(),
        requiresAssetUnit: requiresAssetUnit,
      ),
    );
  }

  @override
  Future<void> toggleCategoryStatus(String categoryId) async {
    final index = _categories.indexWhere((item) => item.id == categoryId);
    if (index == -1) return;
    _categories[index] = _categories[index].copyWith(
      isActive: !_categories[index].isActive,
    );
  }

  @override
  Future<List<ReportEntity>> getAllReports() async {
    return List.unmodifiable(_reports.reversed);
  }

  @override
  Future<List<ReportEntity>> getReportsByReporter(String reporterId) async {
    return List.unmodifiable(
      _reports.where((item) => item.reporterId == reporterId).toList().reversed,
    );
  }

  @override
  Future<void> submitReport(ReportEntity report) async {
    _reports.add(report);
  }

  @override
  Future<void> verifyReport(String reportId) async {
    final index = _reports.indexWhere((item) => item.id == reportId);
    if (index == -1) return;
    _reports[index] = _reports[index].copyWith(
      status: ReportVerificationStatus.terverifikasi,
    );
  }
}