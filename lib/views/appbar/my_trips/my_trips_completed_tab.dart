import 'package:flutter/material.dart';
import '../../../controllers/my_trips_controller.dart';

class MyTripsCompletedTab extends StatelessWidget {
  final MyTripsController controller;

  const MyTripsCompletedTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    if (controller.completedTrips.isEmpty) {
      return const Center(child: Text("No completed trips"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: controller.completedTrips.length,
      itemBuilder: (context, index) {
        final item = controller.completedTrips[index];

        return Card(
          elevation: 3,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            title: Text(item.title,
                style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            subtitle: Text(item.dateRange),
            trailing: const Icon(Icons.check_circle, color: Colors.green),
          ),
        );
      },
    );
  }
}
