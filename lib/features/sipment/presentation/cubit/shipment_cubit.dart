import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/domain/usecases/get_shipment_usecase.dart';
import 'shipment_state.dart';

class ShipmentCubit extends Cubit<ShipmentState> {
  final GetShipmentUsecase usecase;

  ShipmentCubit(this.usecase) : super(ShipmentInitial());

  Future load() async {
    emit(ShipmentLoading());
    try {
      final data = await usecase();
      print(data.length);
      emit(ShipmentLoaded(data));
    } catch (e) {
      emit(ShipmentError(e.toString()));
    }
  }
}
