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

  ReportCategoryEntity copyWith({
    bool? isActive,
  }) {
    return ReportCategoryEntity(
      id: id,
      name: name,
      requiresAssetUnit: requiresAssetUnit,
      isActive: isActive ?? this.isActive,
    );
  }
}