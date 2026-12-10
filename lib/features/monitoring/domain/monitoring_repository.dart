import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';

abstract class MonitoringRepository {
  Future<List<AssetUnitEntity>> getAssetUnits();
}