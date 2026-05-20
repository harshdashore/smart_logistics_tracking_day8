import 'package:smart_logistics_tracking_day8/features/sipment/data/datasource/shipment_remote_ds.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/domain/entities/shipment_entity.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/domain/repositories/shipment_repository.dart';

class ShipmentRepoImpl implements ShipmentRepository {
  final ShipmentRemoteDs remote;
  ShipmentRepoImpl(this.remote);
  @override
  Future<List<ShipmentEntity>> getShipments() {
    return remote.getShipments();
  }
}
