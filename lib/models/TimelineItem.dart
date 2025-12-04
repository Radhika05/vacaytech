import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimelineItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final List<String> details;
  final bool isLast; // To hide the vertical line for last item

  const TimelineItem({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.details,
    this.isLast = false,
  });

  // ---------------------------
  // factory to build from JSON
  // ---------------------------
  factory TimelineItem.fromJson(Map<String, dynamic> json) {
    // determine if it's a flight/transport/hotel/location
    final transportType = (json['transportType'] ?? json['type'] ?? '').toString().toUpperCase();
    final segments = json['segments'] as List<dynamic>? ?? [];
    final providerList = (json['transportProviders'] as List<dynamic>?) ?? (json['transportProviders'] ?? []);

    String fromCity = '';
    String toCity = '';
    String flightDisplay = '';
    String dep = '';
    String arr = '';

    // helper to format ISO -> friendly
    String fmt(String? iso) {
      if (iso == null) return '';
      try {
        final dt = DateTime.parse(iso).toLocal();
        return DateFormat('MMM dd | hh:mm a').format(dt);
      } catch (_) {
        return iso;
      }
    }

    // pick provider / flight number
    String providerCode = '';
    String flightNumber = '';
    if (providerList.isNotEmpty) {
      final p = providerList.first;
      providerCode = p['displayCode'] ?? p['providerCode'] ?? '';
    }
    flightNumber = json['flightNumber']?.toString() ?? json['identifier']?.toString() ?? '';

    // from/to extraction (best-effort)
    final from = json['from'];
    final to = json['to'];
    fromCity = from?['parentCityLocation']?['name'] ?? from?['address']?['city'] ?? from?['name'] ?? '';
    toCity = to?['parentCityLocation']?['name'] ?? to?['address']?['city'] ?? to?['name'] ?? '';

    // departure/arrival times
    dep = fmt(json['departureTime']?.toString() ?? json['departure']?.toString());
    arr = fmt(json['arrivalTime']?.toString() ?? json['arrival']?.toString());

    List<String> details = [];

    if (transportType.contains('FLIGHT') || json.containsKey('flightNumber') || segments.isNotEmpty) {
      // flight style
      final code = providerCode.isNotEmpty ? providerCode : (json['transportProviders'] != null && json['transportProviders'] is List && json['transportProviders'].isNotEmpty ? (json['transportProviders'][0]['displayCode'] ?? '') : '');
      final fn = flightNumber;
      flightDisplay = (code.isNotEmpty && fn.isNotEmpty) ? '$code - $fn' : fn.isNotEmpty ? fn : code;

      if (flightDisplay.isNotEmpty) details.add(flightDisplay);
      if (dep.isNotEmpty) details.add('Dep: $dep');
      if (arr.isNotEmpty) details.add('Arr: $arr');

      return TimelineItem(
        icon: Icons.flight_takeoff,
        iconColor: Colors.green,
        title: '${fromCity.isNotEmpty ? fromCity : 'From'} → ${toCity.isNotEmpty ? toCity : 'To'}',
        details: details,
        isLast: false,
      );
    } else if (transportType.contains('CAR') || transportType.contains('DRIVE')) {
      if (dep.isNotEmpty) details.add('Dep: $dep');
      if (arr.isNotEmpty) details.add('Arr: $arr');
      return TimelineItem(
        icon: Icons.directions_car,
        iconColor: Colors.green,
        title: 'Transfer • ${fromCity.isNotEmpty ? fromCity : ''} → ${toCity.isNotEmpty ? toCity : ''}',
        details: details,
        isLast: false,
      );
    } else if (json['visitPeriod'] != null || (json['template'] != null && json['template'].toString().isNotEmpty)) {
      // hotel / stay / location block
      final visit = json['destination']?['visitPeriod'] ?? json['visitPeriod'] ?? json['destination'];
      final nights = visit != null ? (visit['numberOfNights']?.toString() ?? '') : '';
      if (nights.isNotEmpty) details.add('$nights Nights');
      final sd = visit != null ? fmt(visit['startDate']?.toString() ?? visit['startDate']) : '';
      final ed = visit != null ? fmt(visit['endDate']?.toString() ?? visit['endDate']) : '';
      if (sd.isNotEmpty && ed.isNotEmpty) details.add('$sd - $ed');

      final name = json['destination']?['name'] ?? json['to']?['address']?['city'] ?? json['name'] ?? '';

      return TimelineItem(
        icon: Icons.hotel,
        iconColor: Colors.blueGrey,
        title: name?.toString() ?? 'Stay',
        details: details,
        isLast: false,
      );
    }

    // fallback: generic location tile
    if (dep.isNotEmpty) details.add('Dep: $dep');
    if (arr.isNotEmpty) details.add('Arr: $arr');

    return TimelineItem(
      icon: Icons.location_on,
      iconColor: Colors.blue,
      title: (json['name']?.toString() ?? json['title']?.toString() ?? fromCity ?? toCity) ?? 'Location',
      details: details,
      isLast: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ---- ICON + CONNECTOR LINE ----
        Column(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: iconColor,
              child: Icon(icon, color: Colors.white, size: 20),
            ),

            // Vertical timeline line
            if (!isLast)
              Container(
                height: 70,
                width: 2,
                color: Colors.grey.shade300,
              ),
          ],
        ),

        const SizedBox(width: 12),

        // ---- TEXT AREA ----
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xff2A71D0),
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 4),

              // Details (multiple lines)
              ...details.map(
                    (text) => Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    text,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
