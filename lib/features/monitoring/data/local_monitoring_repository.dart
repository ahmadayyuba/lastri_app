import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';
import 'package:lastri_app/features/monitoring/domain/monitoring_repository.dart';

class LocalMonitoringRepository implements MonitoringRepository {
  static const List<AssetUnitEntity> _initialBoardAssets = [
    AssetUnitEntity(
      id: 'unit-1',
      name: 'Mobil Carry',
      type: AssetType.mobil,
      trackingBasis: ServiceTrackingBasis.belumDiatur,
    ),
    AssetUnitEntity(
      id: 'unit-2',
      name: 'Mobil Panther',
      type: AssetType.mobil,
      trackingBasis: ServiceTrackingBasis.km,
      lastServiceDateLabel: '26 Okt',
      lastServiceKm: 334021,
      nextServiceKm: 339021,
      note: '336342 : +oli 1L',
    ),
    AssetUnitEntity(
      id: 'unit-3',
      name: 'Motor Revo',
      type: AssetType.motor,
      trackingBasis: ServiceTrackingBasis.tanggal,
      lastServiceDateLabel: '17 Nov',
      nextServiceDateLabel: '16 Jan',
    ),
    AssetUnitEntity(
      id: 'unit-4',
      name: 'Motor Supra',
      type: AssetType.motor,
      trackingBasis: ServiceTrackingBasis.tanggal,
      lastServiceDateLabel: '17 Nov',
      nextServiceDateLabel: '16 Jan',
    ),
    AssetUnitEntity(
      id: 'unit-5',
      name: 'Motor Mx',
      type: AssetType.motor,
      trackingBasis: ServiceTrackingBasis.tanggal,
      lastServiceDateLabel: '17 Nov',
      nextServiceDateLabel: '16 Jan',
    ),
    AssetUnitEntity(
      id: 'unit-6',
      name: 'Motor Beat',
      type: AssetType.motor,
      trackingBasis: ServiceTrackingBasis.belumDiatur,
    ),
    AssetUnitEntity(
      id: 'unit-7',
      name: 'Motor Supra Fit',
      type: AssetType.motor,
      trackingBasis: ServiceTrackingBasis.tanggal,
      lastServiceDateLabel: '17 Nov',
      nextServiceDateLabel: '16 Jan',
    ),
  ];

  @override
  Future<List<AssetUnitEntity>> getAssetUnits() async {
    return _initialBoardAssets;
  }
}
