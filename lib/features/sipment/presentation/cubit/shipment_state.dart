import 'package:smart_logistics_tracking_day8/features/sipment/domain/entities/shipment_entity.dart';

abstract class ShipmentState {}

class ShipmentInitial extends ShipmentState {}

class ShipmentLoading extends ShipmentState {}

class ShipmentLoaded extends ShipmentState {
  final List<ShipmentEntity> shipments;

  ShipmentLoaded(this.shipments);
}

class ShipmentError extends ShipmentState {
  final String message;

  ShipmentError(this.message);
}
