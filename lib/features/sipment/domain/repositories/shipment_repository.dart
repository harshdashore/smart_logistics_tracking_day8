import 'package:smart_logistics_tracking_day8/features/sipment/domain/entities/shipment_entity.dart';

abstract class ShipmentRepository {
  Future<List<ShipmentEntity>> getShipments();
}
