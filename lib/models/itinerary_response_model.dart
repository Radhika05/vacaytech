import 'package:intl/intl.dart';

class ItineraryResponseModel {
  final String city;
  final String route;
  final String dateRange;
  final String tripCost;
  final double latitude;
  final double longitude;
  final String dealName;
  final String dealId;
  final String budget;
  final int totalAdults;
  final int totalRooms;


  ItineraryResponseModel({
    required this.city,
    required this.route,
    required this.dateRange,
    required this.tripCost,
    required this.latitude,
    required this.longitude,
    required this.dealName,
    required this.dealId,
    required this.budget, required this.totalAdults, required this.totalRooms,
  });

  // ✅ copyWith for safe updates
  ItineraryResponseModel copyWith({
    String? city,
    double? latitude,
    double? longitude,
  }) {
    return ItineraryResponseModel(
      city: city ?? this.city,
      route: route,
      dateRange: dateRange,
      tripCost: tripCost,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      dealName: dealName,
      dealId: dealId,
      budget: budget, totalAdults: totalAdults, totalRooms: totalRooms,
    );
  }

  factory ItineraryResponseModel.fromJson(Map<String, dynamic> json) {
    final meta = json['itineraryMetadata'] ?? {};

    final String city = meta['name'] ?? 'Unknown City';

    final startLocation = meta['startLocation'] ?? {};
    final parentCity = startLocation['parentCityLocation'] ?? {};
    final String sourceCity = parentCity['name'] ?? 'Source';

    final String route = '$sourceCity - $city';
    final passengerInfo = meta['passengerInfo'] ?? {};
    final room = passengerInfo['roomOccupancyDetails'] ?? {};

    final int totalAdults = room['numberOfGuests'] ?? 0;
    final int totalRooms = room['numberOfRooms'] ?? 0;

    final deal = meta['dealDetails'] ?? {};
    final String dealName = deal['dealName'] ?? '';
    final String dealId = deal['dealId']?.toString() ?? '';


    // ✅ PRIORITY ORDER FOR COORDINATES
    double lat = 0.0;
    double lng = 0.0;

    // 1️⃣ Use portOfEntry (Tokyo in your case)
    if (json['portOfEntry']?['longLat'] != null) {
      final loc = json['portOfEntry']['longLat'];
      lat = double.tryParse(loc['latitude'].toString()) ?? 0.0;
      lng = double.tryParse(loc['longitude'].toString()) ?? 0.0;
    }

    // 2️⃣ Fallback: NTDS destination city
    if ((lat == 0.0 && lng == 0.0) &&
        json['ntdsModified'] != null &&
        json['ntdsModified'].isNotEmpty &&
        json['ntdsModified'][0]['longLat'] != null) {
      final loc = json['ntdsModified'][0]['longLat'];
      lat = double.tryParse(loc['latitude'].toString()) ?? 0.0;
      lng = double.tryParse(loc['longitude'].toString()) ?? 0.0;
    }

    // 3️⃣ Final fallback: startLocation (home / airport)
    if (lat == 0.0 && lng == 0.0 && startLocation['longLat'] != null) {
      lat = double.tryParse(startLocation['longLat']['latitude'].toString()) ?? 0.0;
      lng = double.tryParse(startLocation['longLat']['longitude'].toString()) ?? 0.0;
    }

    // ✅ Date range
    String formatDate(String? iso) {
      if (iso == null || iso.isEmpty) return '';
      return DateFormat('dd MMM yyyy').format(DateTime.parse(iso));
    }

    final String dateRange =
        '${formatDate(meta['startDate'])} - ${formatDate(meta['endDate'])}';

    // ✅ Trip cost
    String tripCost = 'Calculating...';
    if (json['pricingSummary']?['roomwisePricing'] != null &&
        json['pricingSummary']['roomwisePricing'].isNotEmpty) {
      final cost = json['pricingSummary']['roomwisePricing'][0]['totalCost'];
      if (cost != null) {
        tripCost = 'INR ${cost.toString()}';
      }
    }
    // -------------------------------------------------
    //  BUDGET (NEW)
    // -------------------------------------------------
    final String budget = meta['budget']?.toString() ?? 'N/A';

    return ItineraryResponseModel(
      city: city,
      route: route,
      dateRange: dateRange,
      tripCost: tripCost,
      latitude: lat,
      longitude: lng,
      // dealName: dealName,
      // dealId: dealId,
      budget: budget, dealName: dealName, dealId: dealId, totalAdults: totalAdults, totalRooms: totalRooms,
    );
  }
}

// class ItineraryResponseModel {
//   final Map<String, dynamic> data;
//
//   ItineraryResponseModel({required this.data});
//
//   factory ItineraryResponseModel.fromJson(Map<String, dynamic> json) {
//     return ItineraryResponseModel(data: json);
//   }
//
//   /// Shortcut helpers (optional)
//   Map<String, dynamic>? get itineraryMetadata =>
//       data["itineraryMetadata"] as Map<String, dynamic>?;
//
//   Map<String, dynamic>? get portOfEntry =>
//       data["portOfEntry"] as Map<String, dynamic>?;
//
//   Map<String, dynamic>? get portOfExit =>
//       data["portOfExit"] as Map<String, dynamic>?;
//
//   List<dynamic>? get daysPlan => data["daysPlan"] as List<dynamic>?;
//
//   Map<String, dynamic>? get pricingSummary =>
//       data["pricingSummary"] as Map<String, dynamic>?;
//
//   List<dynamic>? get ntdsModified =>
//       data["ntdsModified"] as List<dynamic>?;
//
//   double? get conversionRate => data["conversionRate"]?.toDouble();
// }
