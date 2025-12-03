import 'package:flutter/material.dart';
import '../../../controllers/my_trips_controller.dart';
import 'my_trips_saved_tab.dart';
import 'my_trips_upcoming_tab.dart';
import 'my_trips_completed_tab.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final MyTripsController controller = MyTripsController();

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    controller.fetchSavedTrips().then((_) {
      setState(() => isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text("My Trips", style: TextStyle(color: Colors.black)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          labelStyle:
          const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          indicatorColor: Colors.black,
          tabs: const [
            Tab(text: "Saved"),
            Tab(text: "Upcoming"),
            Tab(text: "Completed"),
          ],
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
        controller: _tabController,
        children: [
          MyTripsSavedTab(controller: controller),
          MyTripsUpcomingTab(controller: controller),
          MyTripsCompletedTab(controller: controller),
        ],
      ),
    );
  }
}
