import 'package:flutter/material.dart';
import '../../../controllers/my_trips_controller.dart';

class MyTripsUpcomingTab extends StatelessWidget {
  final MyTripsController controller;

  const MyTripsUpcomingTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("No upcoming trips"),
    );
  }
}
