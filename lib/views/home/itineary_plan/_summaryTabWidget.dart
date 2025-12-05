import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../../../controllers/select_option_controller.dart';
import '../../../models/TimelineModel.dart';
import '../../../models/itinerary_models/itinerary_response_model.dart';
import 'TimelineItem.dart';
//import '../../../models/itinerary_models/itinerary_response_model.dart';
import '../../../models/select_option_model.dart';

//enum SummaryViewType { trip, location, dummy }

class SummaryTab extends StatefulWidget {
  final TabController tabController;
   final ItineraryResponseModel itinerary;
  // ✅ THIS IS THE MISSING FIELD
  final ValueChanged<ItineraryResponseModel>? onCityChanged;

  const SummaryTab({
    super.key,
    required this.tabController,
    required this.itinerary,
    this.onCityChanged, // ✅ must exist here
  });

  @override
  State<SummaryTab> createState() => _SummaryTabState();
}

class _SummaryTabState extends State<SummaryTab>
    with SingleTickerProviderStateMixin {
  late TabController _tabSummaryController;
  late ItineraryResponseModel _currentItinerary;
  GoogleMapController? _mapController;
  OptionItem? selectedCity;
  final TextEditingController _searchController = TextEditingController();
  late SelectOptionController cityController;
  List<OptionItem> filteredCities = [];
  final FocusNode _searchFocusNode = FocusNode();
  bool showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _tabSummaryController = TabController(length: 3, vsync: this);

    _currentItinerary = widget.itinerary;

    cityController = SelectOptionController();
    cityController.fetchCitiesFromApi().then((_) {
      setState(() {
        filteredCities = cityController.cities;
      });
    });
  }

  @override
  void dispose() {
    _tabSummaryController.dispose();
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 60,
          color: const Color(0xFFF6D365),
          child: TabBar(
            controller: _tabSummaryController,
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
            ],
          ),
        ),

        Expanded(
          child: TabBarView(
            controller: _tabSummaryController,
            children: [_tripPlan(), _tripMap(), _tripDestination()],
          ),
        ),
      ],
    );
  }

  String fmtDate(String iso) {
    if (iso.isEmpty) return "";
    final date = DateTime.parse(iso).toLocal();
    return DateFormat("dd MMM").format(date); // 27 Sep
  }

  String fmtTime(String iso) {
    if (iso.isEmpty) return "";
    final date = DateTime.parse(iso).toLocal();
    return DateFormat("hh:mm a").format(date); // 09:55 AM
  }

  String fmtDateTime(String iso) {
    if (iso.isEmpty) return "";
    final date = DateTime.parse(iso).toLocal();
    return DateFormat("dd MMM | hh:mm a").format(date);
  }

  Widget _tripPlan() {
    final itinerary = widget.itinerary;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // ✈️ OUTBOUND FLIGHT
        TimelineItem(
          data: TimelineModel(
            icon: Icons.flight_takeoff,
            iconColor: Colors.green,
            title: itinerary.route,
            details: [
              "${itinerary.outboundFlightNumber} | "
                  "Dep: ${fmtDate(itinerary.outboundDeparture)} ${fmtTime(itinerary.outboundDeparture)}",
              "Arr: ${fmtDate(itinerary.outboundArrival)} ${fmtTime(itinerary.outboundArrival)}",
            ],
          ),
          index: 0,
        ),
        const SizedBox(height: 30),

        // 🏙 STAY + DESTINATION
        TimelineItem(
          data: TimelineModel(
            icon: Icons.location_on,
            iconColor: Colors.blue,
            title: itinerary.city,
            details: [
              "Arrived from ${itinerary.outboundFromCity}",
              "Depart from ${itinerary.outboundToCity}, ${itinerary.outboundToCountry}",
            ],
          ),
          index: 1,
        ),
        const SizedBox(height: 30),

        // 🚗 Car or Transfer Details
        TimelineItem(
          data: TimelineModel(
            icon: Icons.car_rental,
            iconColor: Colors.orange,
            title: "${(itinerary.carDuration * 60).toInt()} minutes drive",
            details: const ["Transfer to destination"],
          ),
          index: 2,
        ),
        const SizedBox(height: 30),

        // 🏨 HOTEL STAY PERIOD
        TimelineItem(
          data: TimelineModel(
            icon: Icons.hotel,
            iconColor: Colors.purple,
            title:
                "${itinerary.outboundFromCity}, ${itinerary.outboundToCountry}",
            details: [
              "${itinerary.nights} Nights Stay",
              "${fmtDate(itinerary.visitStartDate)} - ${fmtDate(itinerary.visitEndDate)}",
            ],
          ),
          index: 3,
        ),
        const SizedBox(height: 30),

        // ✈️ RETURN FLIGHT
        TimelineItem(
          data: TimelineModel(
            icon: Icons.flight_land,
            iconColor: Colors.green,
            title:
                "${itinerary.returnFromCity}, ${itinerary.outboundToCountry}",
            details: [
              "${itinerary.returnFlightNumber} | "
                  "Dep: ${fmtDate(itinerary.returnDeparture)} ${fmtTime(itinerary.returnDeparture)}",
              "Arr: ${fmtDate(itinerary.returnArrival)} ${fmtTime(itinerary.returnArrival)}",
            ],
          ),
          index: 4,
        ),
      ],
    );


  }

  Widget _tripMap() {
    final itinerary = widget.itinerary;

    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: LatLng(itinerary.latitude, itinerary.longitude),
        zoom: 12,
      ),
      markers: {
        Marker(
          markerId: const MarkerId("destination"),
          position: LatLng(itinerary.latitude, itinerary.longitude),
          infoWindow: InfoWindow(title: itinerary.city),
        ),
      },
    );
  }

  Widget _tripDestination() {
    final itinerary = _currentItinerary;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Change Destination",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => _tabSummaryController.animateTo(0),
              ),
            ],
          ),
          const SizedBox(height: 10),

          /// 🔍 SEARCH FIELD
          TextField(
            controller: _searchController,
            focusNode: _searchFocusNode,
            decoration: InputDecoration(
              hintText: "Search city...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            onTap: () => setState(() => showSuggestions = true),
            onChanged: (value) {
              if (value.isEmpty) {
                setState(() => showSuggestions = false);
                return;
              }

              setState(() {
                showSuggestions = true;
                filteredCities = cityController.cities
                    .where(
                      (city) => city.title.toLowerCase().contains(
                        value.toLowerCase(),
                      ),
                    )
                    .toList();
              });
            },
          ),

          /// ✅ CITY SUGGESTIONS BELOW TEXTFIELD
          if (showSuggestions && _searchController.text.isNotEmpty)
            Container(
              constraints: const BoxConstraints(maxHeight: 220),
              margin: const EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: ListView.builder(
                itemCount: filteredCities.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final city = filteredCities[index];

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: city.photoUrl.isNotEmpty
                          ? NetworkImage(city.photoUrl)
                          : const AssetImage("assets/images/paris.png")
                                as ImageProvider,
                    ),
                    title: Text(city.title),
                    subtitle: Text(city.country),
                    onTap: () {
                      final updated = _currentItinerary.copyWith(
                        city: city.title,
                        latitude: city.latitude,
                        longitude: city.longitude,
                      );

                      setState(() {
                        selectedCity = city; // ✅ IMPORTANT
                        _currentItinerary = updated;
                        _searchController.text = city.title;
                        showSuggestions = false;
                      });

                      _searchFocusNode.unfocus();
                      widget.onCityChanged?.call(updated);

                      _mapController?.animateCamera(
                        CameraUpdate.newLatLng(
                          LatLng(updated.latitude, updated.longitude),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

          const SizedBox(height: 16),

          /// ✅ SELECTED CITY DISPLAY CARD (FIXED)
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image:
                    (selectedCity != null && selectedCity!.photoUrl.isNotEmpty)
                    ? NetworkImage(selectedCity!.photoUrl)
                    : NetworkImage(
                        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
                      ), // ✅ fallback network image
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              alignment: Alignment.bottomLeft,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: Text(
                selectedCity?.title ?? itinerary.city,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
