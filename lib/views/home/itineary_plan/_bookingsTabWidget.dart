import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../models/itinerary_models/itinerary_response_model.dart';

class BookingsTab extends StatefulWidget {
  final TabController tabController;
  final ItineraryResponseModel itinerary;

  const BookingsTab({
    super.key,
    required this.tabController,
    required this.itinerary,
  });


  @override
  State<BookingsTab> createState() => _BookingsTabState();
}

class _BookingsTabState extends State<BookingsTab> with SingleTickerProviderStateMixin {
  late TabController tabbookingsController;
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    tabbookingsController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    tabbookingsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itinerary = widget.itinerary;
    return Column(
      children: [
        Container(
          height: 60,
          color: const Color(0xFFF6D365),
          child: TabBar(
            controller: tabbookingsController,
            labelColor: Colors.white,
            unselectedLabelColor: const Color(0xff668AD7),
            indicatorColor: const Color(0xFF1E4F7B),
            tabs: const [
              Tab(
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.map, color: Colors.blue),
                ),
              ),
              Tab(
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.location_on, color: Colors.blue),
                ),
              ),
              Tab(
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.edit, color: Colors.blue),
                ),
              ),
              Tab(
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.edit, color: Colors.blue),
                ),
              ),
            ],),
        ),
        Expanded(child: TabBarView(
            controller: tabbookingsController,
            children:[_tripPlan(),_tripMap(),_tripDestination(),_trip()]))
      ],
    );
  }
  Widget _tripPlan() {
    final itinerary = widget.itinerary;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          itinerary.city,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
       // Text(itinerary.nights as String),
        const SizedBox(height: 2),
        Text(itinerary.dateRange),
        Text("outboundAirline "+ itinerary.outboundAirline),
        Text("outboundFlightNumber "+itinerary.outboundFlightNumber),
        Text("outboundDeparture "+itinerary.outboundDeparture),
        Text("outboundArrival "+itinerary.outboundArrival),
        SizedBox(height: 20,),
        Text("Airline: ${itinerary.returnAirline}",
            style: const TextStyle(fontSize: 14)),

        Text("Flight Number: ${itinerary.returnFlightNumber}",
            style: const TextStyle(fontSize: 14)),

        Text("Departure: ${itinerary.returnDeparture}",
            style: const TextStyle(fontSize: 14)),

        Text("Arrival: ${itinerary.returnArrival}",
            style: const TextStyle(fontSize: 14)),

        Text("From: ${itinerary.returnFromCity}",
            style: const TextStyle(fontSize: 14)),

        Text("To: ${itinerary.returnToCity}",
            style: const TextStyle(fontSize: 14)),
      ],
    );
  }

  Widget _tripMap() {
    return Container();

  }

  Widget _tripDestination() {
    return Container();

  }

  Widget _trip() {
    return Container();

  }
}
