import 'package:lastri_app/core/widgets/status_pill.dart';

enum AssetType { mobil, motor }

enum ServiceTrackingBasis { km, tanggal, belumDiatur }

class AssetUnitEntity {
  final String id;
  final String name;
  final AssetType type;
  final ServiceTrackingBasis trackingBasis;
  final String? lastServiceDateLabel;
  final int? lastServiceKm;
  final String? nextServiceDateLabel;
  final int? nextServiceKm;
  final String? note;

  const AssetUnitEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.trackingBasis,
    this.lastServiceDateLabel,
    this.lastServiceKm,
    this.nextServiceDateLabel,
    this.nextServiceKm,
    this.note,
  });

  bool get hasServiceRecord =>
      lastServiceDateLabel != null || lastServiceKm != null;

  AssetStatusType get status {
    if (!hasServiceRecord) return AssetStatusType.empty;
    if (note != null && note!.isNotEmpty) return AssetStatusType.warning;
    return AssetStatusType.scheduled;
  }

  String get statusLabel => switch (status) {
        AssetStatusType.scheduled => 'Terjadwal',
        AssetStatusType.warning => 'Pantauan',
        AssetStatusType.overdue => 'Telat',
        AssetStatusType.empty => 'Belum Tercatat',
      };
}