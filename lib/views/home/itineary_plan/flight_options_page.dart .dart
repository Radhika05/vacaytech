import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/itinerary_models/itinerary_response_model.dart';
import '../../../models/itinerary_models/AlternateFlightModel.dart';

class FlightOptionsPage extends StatefulWidget {
  final ItineraryResponseModel itinerary;

  const FlightOptionsPage({super.key, required this.itinerary});

  @override
  State<FlightOptionsPage> createState() => _FlightOptionsPageState();
}

class _FlightOptionsPageState extends State<FlightOptionsPage> {
  String selectedFilter = "All";

  @override
  Widget build(BuildContext context) {
    final primary = widget.itinerary;
    final alternates = widget.itinerary.alternateFlights;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Flight Options"),
        backgroundColor: Colors.blue,
      ),

      body: Column(
        children: [
          /// 🔍 FILTER BAR
          _buildFilterRow(),

          Expanded(
            child: ListView(
              children: [
                _buildPrimaryFlight(primary),

                const SizedBox(height: 20),

                const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Text(
                    "Alternate Flights",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                // --------- SORTING LOGIC HERE ---------
                Builder(
                  builder: (_) {
                    List<AlternateFLight> sortedFlights = [...alternates];

                    if (selectedFilter == "Cheapest") {
                      sortedFlights.sort(
                        (a, b) => (a.price?.totalCost ?? double.infinity)
                            .compareTo(b.price?.totalCost ?? double.infinity),
                      );
                    }

                    if (selectedFilter == "Fastest") {
                      sortedFlights.sort(
                        (a, b) => (a.duration?.duration ?? double.infinity)
                            .compareTo(b.duration?.duration ?? double.infinity),
                      );
                    }

                    return Column(
                      children: sortedFlights
                          .map((alt) => _buildAlternateCard(alt))
                          .toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ======================================================
  // 🔍 FILTER LOGIC
  // ======================================================

  bool _applyFilter(AlternateFLight alt) {
    if (selectedFilter == "All") return true;

    // ✔ Cheapest: compare totalCost
    if (selectedFilter == "Cheapest") {
      final flights = widget.itinerary.alternateFlights
          .where((a) => a.price?.totalCost != null)
          .toList();

      final cheapest = flights.reduce(
        (a, b) => a.price!.totalCost! < b.price!.totalCost! ? a : b,
      );

      return alt == cheapest;
    }

    // ✔ Fastest: minimum duration
    if (selectedFilter == "Fastest") {
      return alt.duration?.duration != null && alt.duration!.duration! < 800;
    }

    // ✔ Direct only: exactly 1 segment each way
    if (selectedFilter == "Direct Only") {
      return alt.outboundFLight?.segments.length == 1 &&
          alt.inboundFlight?.segments.length == 1;
    }

    return true;
  }

  // ======================================================
  // 🔍 FILTER BUTTON ROW
  // ======================================================

  Widget _buildFilterRow() {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _filterButton("All"),
          _filterButton("Cheapest"),
          _filterButton("Fastest"),
          _filterButton("Direct Only"),
        ],
      ),
    );
  }

  Widget _filterButton(String label) {
    final active = selectedFilter == label;

    return GestureDetector(
      onTap: () => setState(() => selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.white,
          border: Border.all(color: Colors.blue),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ======================================================
  // ✈ PRIMARY FLIGHT
  // ======================================================

  Widget _buildPrimaryFlight(ItineraryResponseModel i) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        title: const Text("Primary Flight"),
        subtitle: Text(
          "${i.outboundFromCity} → ${i.outboundToCity}\nFlight: ${i.outboundFlightNumber}",
        ),
        trailing: Text("₹ ${i.tripCost}"),
      ),
    );
  }

  // ======================================================
  // ✈ ALTERNATE FLIGHT CARD WITH _flightBlock()
  // ======================================================

  Widget _buildAlternateCard(AlternateFLight alt) {
    final outbound = alt.outboundFLight;
    final inbound = alt.inboundFlight;

    if (outbound == null) return const SizedBox();

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE + PRICE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Option", // • ${alt.transportType ?? ''}
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "₹ ${alt.price?.totalCost?.toStringAsFixed(0) ?? "--"}",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            /// ---------------- OUTBOUND ----------------
            // const Text("Outbound",
            //     style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),

            _flightBlock(
              from: outbound.from?.name ?? "",
              to: outbound.to?.name ?? "",
              depTime: _fmtTime(outbound.departureTime),
              depDate: _fmtDate(outbound.departureTime),
              arrTime: _fmtTime(outbound.arrivalTime),
              arrDate: _fmtDate(outbound.arrivalTime),
              duration: _formatDuration(outbound.duration?.duration),
              flightNo: outbound.identifier ?? "",
            ),

            const SizedBox(height: 20),

            /// ---------------- INBOUND ----------------
            if (inbound != null) ...[
              // const Text("Inbound",
              //     style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),

              _flightBlock(
                from: inbound.from?.name ?? "",
                to: inbound.to?.name ?? "",
                depTime: _fmtTime(inbound.departureTime),
                depDate: _fmtDate(inbound.departureTime),
                arrTime: _fmtTime(inbound.arrivalTime),
                arrDate: _fmtDate(inbound.arrivalTime),
                duration: _formatDuration(inbound.duration?.duration),
                flightNo: inbound.identifier ?? "",
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ======================================================
  // 🔧 HELPERS — TIME & DATE FORMATTERS
  // ======================================================

  String _fmtTime(String? iso) {
    if (iso == null) return "--";
    return DateFormat("hh:mm a").format(DateTime.parse(iso));
  }

  String _fmtDate(String? iso) {
    if (iso == null) return "--";
    return DateFormat("dd MMM yyyy").format(DateTime.parse(iso));
  }

  String _formatDuration(double? mins) {
    if (mins == null) return "--";
    final h = mins ~/ 60;
    final m = mins % 60;
    return "${h}h ${m.toStringAsFixed(0)}m";
  }

  // ======================================================
  // 🔧 YOUR FLIGHT BLOCK UI
  // ======================================================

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
        /// FROM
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

        /// TO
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
        Text(
          duration,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        ),

        /// FLIGHT NUMBER
        // Text(
        //   flightNo,
        //   style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        // ),
      ],
    );
  }
}
