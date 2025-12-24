import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import 'TimelineItem.dart';
import '../../../models/itinerary_models/itinerary_response_model.dart';
import '_bookingsTabWidget.dart';
import '_detailsTabWidget.dart';
import '_summaryTabWidget.dart';

class ItinerarySummaryPage extends StatefulWidget {
  final Map<String, dynamic> summaryData;
  final String selectedAirport;

  const ItinerarySummaryPage({super.key, required this.summaryData,required this.selectedAirport,});


  @override
  State<ItinerarySummaryPage> createState() => _ItinerarySummaryPageState();
}

class _ItinerarySummaryPageState extends State<ItinerarySummaryPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ItineraryResponseModel itinerary;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // ✅ CORRECT PLACE TO ASSIGN
    itinerary = ItineraryResponseModel.fromJson(widget.summaryData);
  }
  String formatDate(String? isoDate) {
    if (isoDate == null || isoDate.isEmpty) return "";
    final dateTime = DateTime.parse(isoDate);
    return DateFormat('dd MMMM yyyy').format(dateTime);
  }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  void _showItineraryActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
          child: GridView.count(
            shrinkWrap: true,
            crossAxisCount: 3,
            mainAxisSpacing: 25,
            crossAxisSpacing: 20,
            children: [
              _actionItem(
                icon: Icons.comment,
                label: "Comments",
                onTap: () {
                  Navigator.pop(context);
                  debugPrint("Comments tapped");
                },
              ),
              _actionItem(
                icon: Icons.share,
                label: "Share",
                onTap: () {
                  Navigator.pop(context);

                 //final text = buildItineraryShareText(widget.itinerary);

                  Share.share(
                    "text",
                    subject: "My Trip Itinerary",
                  );
                },
              ),

              _actionItem(
                icon: Icons.copy,
                label: "Duplicate",
                onTap: () {
                  Navigator.pop(context);
                  debugPrint("Duplicate tapped");
                },
              ),
              _actionItem(
                icon: Icons.edit,
                label: "Modify Name",
                onTap: () {
                  Navigator.pop(context);
                  debugPrint("Modify Name tapped");
                },
              ),
              _actionItem(
                icon: Icons.refresh,
                label: "Refresh Itinerary",
                onTap: () {
                  Navigator.pop(context);
                  debugPrint("Refresh tapped");
                },
              ),
              _actionItem(
                icon: Icons.thumb_up,
                label: "Change State",
                onTap: () {
                  Navigator.pop(context);
                  debugPrint("Change State tapped");
                },
              ),
              _actionItem(
                icon: Icons.swap_horiz,
                label: "Move To Other\nInstance",
                onTap: () {
                  Navigator.pop(context);
                  debugPrint("Move Instance tapped");
                },
              ),
              _actionItem(
                icon: Icons.save,
                label: "Save As\nTemplate",
                onTap: () {
                  Navigator.pop(context);
                  debugPrint("Save Template tapped");
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // ✅ REAL DATA FROM API RESPONSE
    final itinerary = ItineraryResponseModel.fromJson(widget.summaryData); ///this is store the data of plan trip from the api
    //final itinerary2 = SuperItineraryResponseModel.fromJson();
    final String city = itinerary.city;
    final String route = itinerary.route;
    final String tripDates = itinerary.dateRange;
    final String tripCost = itinerary.tripCost;
    final String dealName = itinerary.dealName;
    final String dealId = itinerary.dealId;
    final String budget = itinerary.budget;
    final String totalRooms = itinerary.totalRooms.toString();
    final String totalAdults = itinerary.totalAdults.toString();

    List<TimelineItem> timeline = [];

    final days = widget.summaryData["daysPlan"] ?? [];
    //
    // for (var day in days) {
    //   for (var part in day["partDaysPlanned"] ?? []) {
    //     for (var item in part["items"] ?? []) {
    //       timeline.add(TimelineItem.fromJson(item));
    //     }
    //   }
    // }


    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xff0740B6), // 🔵 your blue
        title: Text(
           city,
          style: const TextStyle(
            color: Colors.white, // ✅ title in white on blue
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white, // ✅ active tab text color
          unselectedLabelColor: const Color(0xff668AD7), // ✅ as per your design
          indicatorColor: const Color(0xFF1E4F7B),
          tabs: const [
            Tab(
              child: Text(
                "Summary",
                style: TextStyle(
                  fontFamily: "ABeeZee",
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.34,
                  // ❌ no color here, TabBar handles it
                ),
              ),
            ),
            Tab(
              child: Text(
                "Details",
                style: TextStyle(
                  fontFamily: "ABeeZee",
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.34,
                ),
              ),
            ),
            Tab(
              child: Text(
                "Bookings",
                style: TextStyle(
                  fontFamily: "ABeeZee",
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.34,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Top Grey Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade400,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    route,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Trip Cost: $tripCost", // ✅ REAL cost
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 4),
                           Text(
                            "deal name $dealName ",
                            style: TextStyle(color: Colors.white70),
                          ),
                           Text(
                            "budget $budget",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            "total rooms $totalRooms",
                            style: TextStyle(color: Colors.white70),
                          ), Text(
                            "total adults $totalAdults",
                            style: TextStyle(color: Colors.white70),
                          ),

                          const Text(
                            "* Cost is indicative",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        tripDates,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),

          // Yellow Action Bar


          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                SummaryTab(
                  tabController: _tabController,
                  // if your SummaryTab also needs itinerary, pass it here:
                   itinerary: itinerary,
                ),
                Detailstab(
                  tabController: _tabController,
                  // if your SummaryTab also needs itinerary, pass it here:
                  itinerary: itinerary,
                ),
//                _detailsTab(),
                BookingsTab(
                  tabController: _tabController,
                  // if your SummaryTab also needs itinerary, pass it here:
                  itinerary: itinerary,
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepOrange,
        onPressed: () {
          _showItineraryActions(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _actionItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Icon(icon, size: 36, color: Colors.blueGrey),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String buildItineraryShareText(ItineraryResponseModel i) {
    return '''
✈️ Trip Itinerary

📍 ${i.outboundFromCity} → ${i.outboundToCity}
📅 ${i.visitStartDate} - ${i.visitEndDate}

✈️ Outbound:
${i.outboundFlightNumber}
Departure: ${i.outboundDeparture}
Arrival: ${i.outboundArrival}

✈️ Return:
${i.returnFlightNumber}
Departure: ${i.returnDeparture}
Arrival: ${i.returnArrival}

💰 Total Cost: INR ${i.tripCost}

Shared via Vacays App
''';
  }


}
