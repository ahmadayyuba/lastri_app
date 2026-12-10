class ReportCategoryEntity {
  final String id;
  final String name;
  final bool requiresAssetUnit;
  final bool isActive;

  const ReportCategoryEntity({
    required this.id,
    required this.name,
    required this.requiresAssetUnit,
    this.isActive = true,
  });
}