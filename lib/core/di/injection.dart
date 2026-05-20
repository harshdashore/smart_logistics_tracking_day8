import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/data/datasource/shipment_remote_ds.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/data/repositories/shipment_repo_impl.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/domain/repositories/shipment_repository.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/domain/usecases/get_shipment_usecase.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/presentation/cubit/shipment_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// Dio
  sl.registerLazySingleton<Dio>(() => Dio());

  /// Datasource
  sl.registerLazySingleton<ShipmentRemoteDs>(
    () => ShipmentRemoteDsImpl(sl<Dio>()),
  );

  /// Repository
  sl.registerLazySingleton<ShipmentRepository>(
    () => ShipmentRepoImpl(sl<ShipmentRemoteDs>()),
  );

  /// UseCase
  sl.registerLazySingleton(() => GetShipmentUsecase(sl<ShipmentRepository>()));

  /// Cubit
  sl.registerFactory(() => ShipmentCubit(sl<GetShipmentUsecase>()));
}
