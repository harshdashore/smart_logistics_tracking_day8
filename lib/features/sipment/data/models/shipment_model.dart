import 'package:smart_logistics_tracking_day8/features/sipment/domain/entities/shipment_entity.dart';

class ShipmentModel extends ShipmentEntity {
  ShipmentModel({required super.id, required super.title});

  factory ShipmentModel.fromJson(Map<String, dynamic> json) {
    return ShipmentModel(id: json['id'], title: json['title']);
  }
}
