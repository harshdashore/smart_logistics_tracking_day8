import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_logistics_tracking_day8/core/di/injection.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/presentation/cubit/shipment_cubit.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/presentation/screens/shipment_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => sl<ShipmentCubit>(),
        child: const ShipmentScreen(),
      ),
    );
  }
}
