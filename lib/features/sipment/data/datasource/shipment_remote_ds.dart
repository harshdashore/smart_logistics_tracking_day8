import 'package:dio/dio.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/data/models/shipment_model.dart';

abstract class ShipmentRemoteDs {
  Future<List<ShipmentModel>> getShipments();
}

class ShipmentRemoteDsImpl implements ShipmentRemoteDs {
  final Dio dio;

  ShipmentRemoteDsImpl(this.dio);

  @override
  Future<List<ShipmentModel>> getShipments() async {
    final response =
    await dio.get(
        'https://jsonplaceholder.typicode.com/posts'
    );

    return (response.data as List)
        .map((e) => ShipmentModel.fromJson(e))
        .toList();
  }
}
