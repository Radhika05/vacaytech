import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:vacays_flutter/models/itinerary_models/AlternateFlightModel.dart';
import '../../../models/itinerary_models/DaysPlan/DaysPlan.dart';
import '../../../models/itinerary_models/DaysPlan/alternative_hotel.dart';
import '../../../models/itinerary_models/itinerary_response_model.dart';
import 'alternative_hotel_details_page.dart';
import 'flight_options_page.dart .dart';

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

class _BookingsTabState extends State<BookingsTab>
    with SingleTickerProviderStateMixin {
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

  /// Convert duration int → 5h 45m
  String convertDuration(int mins) {
    final h = mins ~/ 60;
    final m = mins % 60;
    return "${h}h ${m}m";
  }

  /// Format Date : 2025-05-27 → 27 Sept 2025
  String formatDate(String iso) =>
      DateFormat("dd MMM yyyy").format(DateTime.parse(iso));

  /// Format Time : 20:50 → 08:50 PM
  String formatTime(String iso) =>
      DateFormat("hh:mm a").format(DateTime.parse(iso));

  @override
  Widget build(BuildContext context) {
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
              Tab(child: Icon(Icons.map, color: Colors.blue)),
              Tab(child: Icon(Icons.hotel, color: Colors.blue)),
              Tab(child: Icon(Icons.tour_outlined, color: Colors.blue)),
              Tab(child: Icon(Icons.discount_outlined, color: Colors.blue)),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: tabbookingsController,
            children: [_tripPlan(), _tripHotel(), _tripTour(), _tripDiscount()],
          ),
        ),
      ],
    );
  }

  // -----------------------------------------------------------------------
  // FLIGHT TAB
  // -----------------------------------------------------------------------
  Widget _tripPlan() {
    final itinerary = widget.itinerary;

    final firstAlt = itinerary.alternateFlights.isNotEmpty
        ? itinerary.alternateFlights[0]
        : null;
    return Column(
      children: [
        SizedBox(height: 30),
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 💰 COST
              Align(
                alignment: Alignment.centerRight,
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "INR ${itinerary.tripCost} ",
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextSpan(
                        text: "Total cost",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              /// 🔹 OUTBOUND
              _flightBlock(
                //from: i.outboundFromCity,
                from: itinerary.outboundFromCity,

                to: itinerary.outboundToCity,
                depTime: formatTime(itinerary.outboundDeparture),
                depDate: formatDate(itinerary.outboundDeparture),
                arrTime: formatTime(itinerary.outboundArrival),
                arrDate: formatDate(itinerary.outboundArrival),
                duration: convertDuration(itinerary.outbondduration),
                flightNo: itinerary.outboundFlightNumber,
              ),

              const Divider(height: 30),

              /// 🔹 RETURN
              _flightBlock(
                from: itinerary.returnFromCity,
                to: itinerary.returnToCity,
                depTime: formatTime(itinerary.returnDeparture),
                depDate: formatDate(itinerary.returnDeparture),
                arrTime: formatTime(itinerary.returnArrival),
                arrDate: formatDate(itinerary.returnArrival),
                duration: convertDuration(itinerary.returnduration),
                flightNo: itinerary.returnFlightNumber,
              ),

              const SizedBox(height: 15),

              /// FULL VIEW BUTTON
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            FlightOptionsPage(itinerary: widget.itinerary),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 24,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.blue, width: 1.6),
                    ),
                    child: const Text(
                      "View Full Details",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
    // return ListView(
    //   padding: const EdgeInsets.all(16),
    //   children: [
    //     if (firstAlt == null) const Text("No Alternate Flights Available"),
    //
    //     if (firstAlt != null) ...[
    //       Text("Wrapper: ${firstAlt.transportType ?? 'N/A'}"),
    //       Text("Service: ${firstAlt.serviceResourceType ?? 'N/A'}"),
    //
    //       const SizedBox(height: 12),
    //
    //       if (firstAlt.outboundFLight != null)
    //         _buildFlightSection(
    //           title: "Outbound Flight",
    //           flight: firstAlt.outboundFLight!,
    //         ),
    //
    //       const SizedBox(height: 20),
    //
    //       if (firstAlt.inboundFlight != null)
    //         _buildFlightSection(
    //           title: "Inbound Flight",
    //           flight: firstAlt.inboundFlight!,
    //         ),
    //     ],
    //   ],
    // );
  }

  // -----------------------------------------------------------------------
  // HOTEL TAB
  // -----------------------------------------------------------------------
  Widget _tripHotel() {
    final itinerary = widget.itinerary;

    if (itinerary.daysPlan.isEmpty ||
        itinerary.daysPlan[0].partDaysPlanned.isEmpty ||
        itinerary.daysPlan[0].partDaysPlanned[0].hotel == null) {
      return const Center(child: Text("No Hotel Added"));
    }

    final hotel = itinerary.daysPlan[0].partDaysPlanned[0].hotel!;
    final pricing = hotel.pricing;
    final bookingStatus = hotel.bookingStatus;

    // ---------------------------------
    // HOTEL IMAGE LOGIC (CORRECTED)
    // ---------------------------------
    String? hotelImage = hotel.images.isNotEmpty
        ? hotel.images.first.photoFileURL
        : null;

    // 1️⃣ Prefer hotel.images
    if (hotel.images.isNotEmpty &&
        hotel.images.first.photoFileURL != null &&
        hotel.images.first.photoFileURL!.startsWith("http")) {
      hotelImage = hotel.images.first.photoFileURL!;
    }
    // 2️⃣ fallback: attractions
    else if (itinerary.daysPlan[0].partDaysPlanned[0].attractions.isNotEmpty) {
      final imgs =
          itinerary.daysPlan[0].partDaysPlanned[0].attractions[0].images;
      if (imgs.isNotEmpty && imgs[0].photoURL?.startsWith("http") == true) {
        hotelImage = imgs[0].photoURL; // ✔ OK now
      }
    }

    // 3️⃣ Final fallback placeholder
    if (hotelImage == null || !hotelImage.startsWith("http")) {
      hotelImage = "https://via.placeholder.com/600x400.png?text=Hotel+Image";
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Center(
        //   child: Container(
        //     padding:
        //     const EdgeInsets.symmetric(vertical: 6, horizontal: 18),
        //     decoration: BoxDecoration(
        //       borderRadius: BorderRadius.circular(22),
        //       border: Border.all(color: Colors.blue),
        //     ),
        //     child: Text(
        //       hotel.shortDescription ??
        //           "Hotel for ${itinerary.nights} Nights",
        //       style: const TextStyle(
        //         fontSize: 14,
        //         fontWeight: FontWeight.w600,
        //       ),
        //     ),
        //   ),
        // ),
        const SizedBox(height: 20),

        Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.network(
                  hotelImage,
                  height: 170,
                  width: double.infinity,
                  fit: BoxFit.cover,

                  // 🔹 Show loader while downloading
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: 170,
                      width: double.infinity,
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  },

                  // 🔹 Error handler → fallback image
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 170,
                      width: double.infinity,
                      color: Colors.grey.shade300,
                      child: const Icon(
                        Icons.broken_image,
                        color: Colors.grey,
                        size: 50,
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // NAME + PRICE
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            hotel.name ?? "Hotel Name Not Available",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          pricing?.totalCost?.toStringAsFixed(0) ?? "0",
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),
                    const Text(
                      "Recommended",
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: const [
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        Icon(Icons.star, color: Colors.amber, size: 18),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      hotel.shortDescription ?? "Room details not available",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 18,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            hotel.address?.postalAddress ??
                                "Location not available",
                            style: const TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Text("Provider: ${bookingStatus?.bookingStatus ?? 'N/A'}"),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.grey)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        final altHotels = itinerary.daysPlan[0]
                            .partDaysPlanned[0].alternativeHotels;

                        if (altHotels.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text(
                                "No alternative hotels available")),
                          );
                          return;
                        }

                        showModalBottomSheet(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(18)),
                          ),
                          builder: (_) {
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                                border: Border.all(
                                  color: Colors.grey.withOpacity(0.15),
                                ),
                              ),
                              height: 400,
                              child: ListView.builder(
                                itemCount: altHotels.length,
                                itemBuilder: (context, index) {
                                  final alt = altHotels[index];

                                  return ListTile(
                                    // leading: CircleAvatar(
                                    //   backgroundImage: alt.primaryUri != null
                                    //       ? NetworkImage(alt.primaryUri!)
                                    //       : null,
                                    //   child: alt.primaryUri == null
                                    //       ? const Icon(Icons.hotel)
                                    //       : null,
                                    // ),
                                    title: Text(alt.name ?? "Unnamed Hotel"),
                                    subtitle: Text(alt.shortDescription ??
                                        "No description"),
                                    trailing: const Icon(Icons.arrow_forward),
                                    onTap: () {
                                      Navigator.pop(
                                          context); // close bottom sheet

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              AlternativeHotelDetailsPage(
                                                hotel: alt, // 👈 PASS SELECTED HOTEL
                                              ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            );
                          },
                        );
                      },
                      child: const Icon(Icons.edit, color: Colors.blue),
                    ),


                    Icon(Icons.delete, color: Colors.red),
                    Icon(Icons.swap_vert, color: Colors.blue),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _flightBlock({
    required String from,
    required String to,
    required String depTime,
    required String depDate,
    required String arrTime,
    required String arrDate,
    required String duration,
    required String flightNo,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        /// FROM BLOCK
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              from,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            Text(
              depTime,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            Text(
              depDate,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),

        const Icon(Icons.arrow_right_alt, color: Colors.amber, size: 28),

        /// TO BLOCK
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              to,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            Text(
              arrTime,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            Text(
              arrDate,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),

        /// DURATION
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text(
            duration,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ),

        /// FLIGHT NUMBER
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            flightNo,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  List<Attraction> getAllAttractions(ItineraryResponseModel itinerary) {
    List<Attraction> all = [];

    // Collect ALL attractions safely
    for (var day in itinerary.daysPlan) {
      for (var part in day.partDaysPlanned) {
        if (part.attractions.isNotEmpty) {
          all.addAll(part.attractions);
        }
      }
    }

    // If less than 3 items → skip first/last not possible
    if (all.length <= 2) return [];

    // Remove first & last
    return all.sublist(1, all.length - 1);
  }

  Widget _tripTour() {
    final tours = getAllAttractions(widget.itinerary);

    // Nothing to show
    if (tours.isEmpty) {
      return const Center(
        child: Text(
          "No attractions available",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: tours.length,
      itemBuilder: (context, index) {
        final t = tours[index];

        /// ------------------ IMAGE ------------------
        final imageUrl =
        (t.images.isNotEmpty && t.images.first.photoURL != null)
            ? t.images.first.photoURL!
            : "https://via.placeholder.com/150";

        /// ------------------ DATE / TIME ------------------
        DateTime? start = t.visitPeriod?.startDate;
        DateTime? end = t.visitPeriod?.endDate;

        String date = start != null
            ? DateFormat("dd MMM yyyy").format(start)
            : "Date N/A";

        String startTime = start != null
            ? DateFormat("hh:mm a").format(start)
            : "--";

        String endTime = end != null ? DateFormat("hh:mm a").format(end) : "--";

        final address = t.shortDescription ?? "Address not available";

        return Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// IMAGE LEFT
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    ),
                    child: Image.network(
                      imageUrl,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,

                      // 🔥 Handle loading error (SocketException, 404, timeout etc.)
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 120,
                          height: 120,
                          color: Colors.grey.shade200,
                          child: const Icon(
                            Icons.broken_image,
                            color: Colors.grey,
                            size: 40,
                          ),
                        );
                      },

                      // 🔥 Optional: show placeholder while loading
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;

                        return Container(
                          width: 120,
                          height: 120,
                          alignment: Alignment.center,
                          color: Colors.grey.shade100,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  /// CONTENT RIGHT
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// TITLE
                          Text(
                            t.name ?? "",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 6),

                          /// DATE ROW
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today,
                                size: 15,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  date,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 4),

                          /// TIME ROW
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                size: 15,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  "$startTime - $endTime",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 6),

                          /// ADDRESS
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.location_on,
                                size: 15,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  address,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// ACTION BUTTON
                  IconButton(
                    icon: const Icon(Icons.list_alt, color: Colors.blue),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        );
      },
    );
  }

  Widget _tripDiscount() {
    final TextEditingController marginCtrl = TextEditingController(
      text: "10.0",
    );

    final TextEditingController nameCtrl = TextEditingController();
    final TextEditingController priceCtrl = TextEditingController();
    final TextEditingController descCtrl = TextEditingController();

    String selectedType = "VISA";
    bool isVisible = true;
    bool addMargin = true;

    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // --------------------- MARGIN HEADER ---------------------
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF0A4C80),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Margin",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),

                  SizedBox(
                    width: 80,
                    child: TextField(
                      controller: marginCtrl,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.all(6),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  ),

                  const Icon(Icons.edit, color: Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --------------------- COST TABLE ---------------------
            _priceRow("Total Airfare Cost", "263642.0"),
            _priceRow("Hotels,Tours,Transfers etc", "117569.0"),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _roundBtn(Icons.add, Colors.yellow, () {
                  _openAddPriceDialog(
                    nameCtrl,
                    priceCtrl,
                    descCtrl,
                        (v) => selectedType = v!,
                    selectedType,
                    isVisible,
                        (v) => isVisible = v,
                    addMargin,
                        (v) => addMargin = v,
                  );
                }),

                _roundBtn(Icons.check, Colors.green, () {}),
              ],
            ),

            const SizedBox(height: 20),

            // --------------------- TOTAL COST ---------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Total cost",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Icon(Icons.arrow_forward),
                Text(
                  "381211.0",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                "Terms & conditions",
                style: TextStyle(
                  color: Colors.blue.shade700,
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ------------------------ PRICE ROW UI ------------------------
  Widget _priceRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // ------------------------ ROUND BUTTON UI ------------------------
  Widget _roundBtn(IconData icon, Color color, VoidCallback onPress) {
    return InkWell(
      onTap: onPress,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }

  // ------------------------ ADD PRICE ITEM POPUP ------------------------
  void _openAddPriceDialog(TextEditingController nameCtrl,
      TextEditingController priceCtrl,
      TextEditingController descCtrl,
      Function(String?) onTypeChanged,
      String selectedType,
      bool isVisible,
      Function(bool) onVisibleChanged,
      bool addMargin,
      Function(bool) onAddMarginChanged,) {
    showDialog(
      context: context, // <-- use your context
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.all(12),
          content: StatefulBuilder(
            builder: (context, setState) {
              return SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // TITLE
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0A4C80),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Center(
                        child: Text(
                          "ADD PRICE ITEM",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // NAME
                    TextField(
                      controller: nameCtrl,
                      keyboardType: TextInputType.text,
                      decoration: const InputDecoration(
                        labelText: "Pricing Item Name",
                      ),
                    ),

                    // PRICE
                    TextField(
                      controller: priceCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Sourcing Price",
                      ),
                    ),

                    // DESCRIPTION
                    TextField(
                      controller: descCtrl,
                      keyboardType: TextInputType.text,
                      decoration: const InputDecoration(
                        labelText: "Item Description",
                      ),
                    ),

                    const SizedBox(height: 12),

                    // DROPDOWN
                    DropdownButtonFormField(
                      value: selectedType,
                      items: const [
                        DropdownMenuItem(value: "VISA", child: Text("VISA")),
                        DropdownMenuItem(
                          value: "LAND_ADD_ON",
                          child: Text("LAND_ADD_ON"),
                        ),
                        DropdownMenuItem(
                          value: "FLIGHT_ADD_ON",
                          child: Text("FLIGHT_ADD_ON"),
                        ),
                        DropdownMenuItem(
                          value: "OTHERS",
                          child: Text("OTHERS"),
                        ),
                      ],
                      onChanged: (v) => setState(() => onTypeChanged(v)),
                      decoration: const InputDecoration(labelText: "Item Type"),
                    ),

                    const SizedBox(height: 12),

                    // VISIBILITY
                    const Text(
                      "Manage Visibility",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        Radio(
                          value: true,
                          groupValue: isVisible,
                          onChanged: (v) =>
                              setState(() {
                                onVisibleChanged(v!);
                              }),
                        ),
                        const Text("Visible"),

                        Radio(
                          value: false,
                          groupValue: isVisible,
                          onChanged: (v) =>
                              setState(() {
                                onVisibleChanged(v!);
                              }),
                        ),
                        const Text("Hidden"),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ADD MARGIN RADIO
                    const Text(
                      "Add Margin",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Row(
                      children: [
                        Radio(
                          value: true,
                          groupValue: addMargin,
                          onChanged: (v) =>
                              setState(() {
                                onAddMarginChanged(v!);
                              }),
                        ),
                        const Text("Yes"),

                        Radio(
                          value: false,
                          groupValue: addMargin,
                          onChanged: (v) =>
                              setState(() {
                                onAddMarginChanged(v!);
                              }),
                        ),
                        const Text("No"),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // SUBMIT BUTTON
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("SUBMIT"),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------
  // SINGLE FLIGHT SECTION CARD
  // ---------------------------------------------------------------------
  Widget _buildFlightSection({
    required String title,
    required OutboundFLight flight,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Text("From: ${flight.from?.name ?? 'N/A'}"),
            Text("To: ${flight.to?.name ?? 'N/A'}"),
            Text("Departure: ${flight.departureTime ?? 'N/A'}"),
            Text("Arrival: ${flight.arrivalTime ?? 'N/A'}"),
            Text(
              "Duration: ${flight.duration?.duration ?? 'N/A'} ${flight.duration
                  ?.durationUnit ?? ''}",
            ),

            const SizedBox(height: 10),
            if (flight.segments.isNotEmpty)
              const Text(
                "Segments:",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),

            ...flight.segments.map(
                  (seg) =>
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("  → ${seg.from?.name} → ${seg.to?.name}"),
                        Text(
                          "    Airline: ${seg.transportProviders.isNotEmpty
                              ? seg.transportProviders.first.displayCode
                              : 'N/A'}",
                        ),
                        Text("    Dep: ${seg.departureTime}"),
                        Text("    Arr: ${seg.arrivalTime}"),
                      ],
                    ),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
