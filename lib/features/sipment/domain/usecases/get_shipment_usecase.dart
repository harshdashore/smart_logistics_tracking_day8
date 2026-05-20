import 'package:smart_logistics_tracking_day8/features/sipment/domain/entities/shipment_entity.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/domain/repositories/shipment_repository.dart';

class GetShipmentUsecase {
  final ShipmentRepository repository;

  GetShipmentUsecase(this.repository);

  Future<List<ShipmentEntity>> call() {
    return repository.getShipments();
  }
}
