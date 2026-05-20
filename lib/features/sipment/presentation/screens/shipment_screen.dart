import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/presentation/cubit/shipment_cubit.dart';
import 'package:smart_logistics_tracking_day8/features/sipment/presentation/cubit/shipment_state.dart';

class ShipmentScreen extends StatefulWidget {
  const ShipmentScreen({super.key});

  @override
  State<ShipmentScreen> createState() => _ShipmentScreenState();
}

class _ShipmentScreenState extends State<ShipmentScreen> {
  @override
  void initState() {
    super.initState();

    context.read<ShipmentCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shipments")),

      body: BlocBuilder<ShipmentCubit, ShipmentState>(
        builder: (context, state) {
          if (state is ShipmentLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ShipmentLoaded) {
            return ListView.builder(
              itemCount: state.shipments.length,

              itemBuilder: (context, index) {
                final item = state.shipments[index];

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(item.id.toString())),

                    title: Text(item.title),

                    subtitle: const Text("Shipment status"),
                  ),
                );
              },
            );
          }

          if (state is ShipmentError) {
            return Center(child: Text(state.message));
          }

          return const Center(child: Text("No data"));
        },
      ),
    );
  }
}
