import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/itinerary_models/itinerary_response_model.dart';
import 'flight_options_page.dart .dart';

class Detailstab extends StatefulWidget {
  final TabController tabController;
  final ItineraryResponseModel itinerary;

  const Detailstab({
    super.key,
    required this.tabController,
    required this.itinerary,
  });

  @override
  State<Detailstab> createState() => _DetailstabState();
}

class _DetailstabState extends State<Detailstab> {

  /// Convert duration int → 5h 45m
  String convertDuration(int mins) {
    final h = mins ~/ 60;
    final m = mins % 60;
    return "${h}h ${m}m";
  }

  String formatDate(String? value) {
    if (value == null || value.isEmpty) return "--";

    final dt = DateTime.tryParse(value);
    if (dt == null) return "--";

    return DateFormat("dd MMM yyyy").format(dt);
  }

  String formatTime(String? value) {
    if (value == null || value.isEmpty) return "--";

    final dt = DateTime.tryParse(value);
    if (dt == null) return "--";

    return DateFormat("hh:mm a").format(dt);
  }



  @override
  Widget build(BuildContext context) {
    final i = widget.itinerary;

    return SingleChildScrollView(
      child: Column(
        children: [

          /// 🔷 DATE HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: const Color(0xFF1E4F7B),
            child: Center(
              child: Text(
                "${formatDate(i.visitStartDate)} - ${formatDate(i.visitEndDate)}",
                style: const TextStyle(color: Colors.white,fontSize: 15,fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 15),

          /// ✈ FLIGHT CARD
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
                          text: "INR ${i.tripCost} ",
                          style: const TextStyle(color: Colors.blue,fontSize: 15,fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(
                          text: "Total cost",
                          style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                /// 🔹 OUTBOUND
                _flightBlock(
                  //from: i.outboundFromCity,
                  from: i.outboundFromCity,

                  to: i.outboundToCity,
                  depTime: formatTime(i.outboundDeparture),
                  depDate: formatDate(i.outboundDeparture),
                  arrTime: formatTime(i.outboundArrival),
                  arrDate: formatDate(i.outboundArrival),
                  duration: convertDuration(i.outbondduration),
                  flightNo: i.outboundFlightNumber,
                ),

                const Divider(height: 30),

                /// 🔹 RETURN
                _flightBlock(
                  from: i.returnFromCity,
                  to: i.returnToCity,
                  depTime: formatTime(i.returnDeparture),
                  depDate: formatDate(i.returnDeparture),
                  arrTime: formatTime(i.returnArrival),
                  arrDate: formatDate(i.returnArrival),
                  duration: convertDuration(i.returnduration),
                  flightNo: i.returnFlightNumber,
                ),

                const SizedBox(height: 15),

                /// FULL VIEW BUTTON
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FlightOptionsPage(itinerary: widget.itinerary),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Colors.blue, width: 1.6),
                      ),
                      child: const Text(
                        "View Full Details",
                        style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                )

              ],
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }


  /// 🔥 UI block exactly like image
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
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(from,style: const TextStyle(fontSize: 15,fontWeight: FontWeight.w700)),
          Text(depTime,style: const TextStyle(fontSize: 12,color: Colors.black54)),
          Text(depDate,style: const TextStyle(fontSize: 11,color: Colors.grey)),
        ]),

        const Icon(Icons.arrow_right_alt, color: Colors.amber, size: 28),

        /// TO BLOCK
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(to,style: const TextStyle(fontSize: 15,fontWeight: FontWeight.w700)),
          Text(arrTime,style: const TextStyle(fontSize: 12,color: Colors.black54)),
          Text(arrDate,style: const TextStyle(fontSize: 11,color: Colors.grey)),
        ]),

        /// DURATION
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text(duration,style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 13)),
        ),

        /// FLIGHT NUMBER
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(flightNo,style: const TextStyle(fontSize: 12,fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}
