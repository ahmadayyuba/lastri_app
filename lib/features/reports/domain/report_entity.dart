enum ReportVerificationStatus {
  menunggu('Menunggu'),
  terverifikasi('Terverifikasi');

  final String label;
  const ReportVerificationStatus(this.label);
}

class ReportEntity {
  final String id;
  final String categoryId;
  final String categoryName;
  final String? assetUnitId;
  final String? assetUnitName;
  final String reporterId;
  final String reporterName;
  final String title;
  final String? note;
  final int costAmount;
  final String? photoPath;
  final DateTime reportedAt;
  final ReportVerificationStatus status;

  const ReportEntity({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    this.assetUnitId,
    this.assetUnitName,
    required this.reporterId,
    required this.reporterName,
    required this.title,
    this.note,
    this.costAmount = 0,
    this.photoPath,
    required this.reportedAt,
    this.status = ReportVerificationStatus.menunggu,
  });

  ReportEntity copyWith({
    ReportVerificationStatus? status,
  }) {
    return ReportEntity(
      id: id,
      categoryId: categoryId,
      categoryName: categoryName,
      assetUnitId: assetUnitId,
      assetUnitName: assetUnitName,
      reporterId: reporterId,
      reporterName: reporterName,
      title: title,
      note: note,
      costAmount: costAmount,
      photoPath: photoPath,
      reportedAt: reportedAt,
      status: status ?? this.status,
    );
  }
}