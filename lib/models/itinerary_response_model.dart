import 'dart:convert';

import 'package:intl/intl.dart';

class ItineraryResponseModel {
  // keep original json so callers can do itinerary.data["..."]
  final Map<String, dynamic> data;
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
  final int nights;
  final String visitStartDate;
  final String visitEndDate;

  // ✈️ OUTBOUND FLIGHT
  final String outboundAirline;
  final String outboundFlightNumber;
  final String outboundDeparture;
  final String outboundArrival;
  final String outboundFromCity;
  final String outboundToCity;
  final String outboundToCountry;

  // ✈️ RETURN FLIGHT
  final String returnAirline;
  final String returnFlightNumber;
  final String returnDeparture;
  final String returnArrival;
  final String returnFromCity;
  final String returnToCity;

  ItineraryResponseModel({
    required this.data,
    required this.city,
    required this.route,
    required this.dateRange,
    required this.tripCost,
    required this.latitude,
    required this.longitude,
    required this.dealName,
    required this.dealId,
    required this.budget,
    required this.totalAdults,
    required this.totalRooms,
    required this.nights,
    required this.visitStartDate,
    required this.visitEndDate,
    required this.outboundAirline,
    required this.outboundFlightNumber,
    required this.outboundDeparture,
    required this.outboundArrival,
    required this.outboundFromCity,
    required this.outboundToCity,
    required this.outboundToCountry,
    required this.returnAirline,
    required this.returnFlightNumber,
    required this.returnDeparture,
    required this.returnArrival,
    required this.returnFromCity,
    required this.returnToCity,
  });

  // ✅ copyWith for safe updates
  ItineraryResponseModel copyWith({
    String? city,
    double? latitude,
    double? longitude,
  }) {
    return ItineraryResponseModel(
      data: {},
      city: city ?? this.city,
      route: route,
      dateRange: dateRange,
      tripCost: tripCost,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      dealName: dealName,
      dealId: dealId,
      budget: budget,
      totalAdults: totalAdults,
      totalRooms: totalRooms,
      nights: nights,
      visitStartDate: visitStartDate,
      visitEndDate: visitEndDate,
      outboundAirline: outboundAirline,
      outboundFlightNumber: outboundFlightNumber,
      outboundDeparture: outboundDeparture,
      outboundArrival: outboundArrival,
      outboundFromCity: outboundFromCity,
      outboundToCity: outboundToCity,
      outboundToCountry: outboundToCountry,
      returnAirline: returnAirline,
      returnFlightNumber: returnFlightNumber,
      returnDeparture: returnDeparture,
      returnArrival: returnArrival,
      returnFromCity: returnFromCity,
      returnToCity: returnToCity,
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
      lat =
          double.tryParse(startLocation['longLat']['latitude'].toString()) ??
          0.0;
      lng =
          double.tryParse(startLocation['longLat']['longitude'].toString()) ??
          0.0;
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
    // --------------------------------------------------
    // ✈️ OUTBOUND FLIGHT
    // --------------------------------------------------
    final alternateFlights = json["alternateFLights"] ?? [];

    String outboundAirline = "";
    String outboundFlightNumber = "";
    String outboundDeparture = "";
    String outboundArrival = "";
    String outboundFromCity = "";
    String outboundToCity = "";
    String outboundToCountry = "";

    if (alternateFlights.isNotEmpty) {
      final outbound = alternateFlights[0]["outboundFLight"] ?? {};

      // segment
      final segment = (outbound["segments"] ?? []).isNotEmpty
          ? outbound["segments"][0]
          : {};

      final provider = (segment["transportProviders"] ?? []).isNotEmpty
          ? segment["transportProviders"][0]
          : {};

      outboundAirline = provider["displayCode"] ?? "";
      outboundFlightNumber = segment["identifier"] ?? "";
      outboundDeparture = segment["departureTime"] ?? "";
      outboundArrival = segment["arrivalTime"] ?? "";

      final from = segment["from"] ?? {};
      final to = segment["to"] ?? {};

      outboundFromCity = from["parentCityLocation"]?["name"] ?? "";
      outboundToCity = to["parentCityLocation"]?["name"] ?? "";
      outboundToCountry = to["parentCityLocation"]?["countryName"] ?? "";
    }

    // --------------------------------------------------
    // ✈️ RETURN FLIGHT
    // --------------------------------------------------
    String returnAirline = "";
    String returnFlightNumber = "";
    String returnDeparture = "";
    String returnArrival = "";
    String returnFromCity = "";
    String returnToCity = "";

    if (alternateFlights.length > 1) {
      final inbound = alternateFlights[1]["inboundFLight"] ?? {};

      final seg = (inbound["segments"] ?? []).isNotEmpty
          ? inbound["segments"][0]
          : {};

      returnDeparture = seg["departureTime"] ?? "";
      returnArrival = seg["arrivalTime"] ?? "";

      // airline code (CX)
      final provider = (seg["transportProviders"] ?? []).isNotEmpty
          ? seg["transportProviders"][0]
          : {};

      returnAirline = provider["displayCode"] ?? "";
      returnFlightNumber = seg["flightNumber"] ?? "";

      final from = seg["from"]?["parentCityLocation"] ?? {};
      final to = seg["to"]?["parentCityLocation"] ?? {};

      returnFromCity = from["name"] ?? "";
      returnToCity = to["name"] ?? "";
    }


    // -----------------------------------------------
    //  BUDGET (NEW)
    // -------------------------------------------------
    final String budget = meta['budget']?.toString() ?? 'N/A';
    final daysPlan = json['daysPlan'] ?? [];
    String visitStart = "";
    String visitEnd = "";
    int nights = 0;

    if (daysPlan.isNotEmpty) {
      final part = daysPlan[0]["partDaysPlanned"] ?? [];
      if (part.isNotEmpty) {
        final visit = part[0]["destination"]["visitPeriod"] ?? {};
        visitStart = visit["startDate"] ?? "";
        visitEnd = visit["endDate"] ?? "";
        nights = visit["numberOfNights"] ?? 0;
      }
    }

    return ItineraryResponseModel(
      data: json,
      city: city,
      route: route,
      dateRange: dateRange,
      tripCost: tripCost,
      latitude: lat,
      longitude: lng,
      // dealName: dealName,
      // dealId: dealId,
      budget: budget,
      dealName: dealName,
      dealId: dealId,
      totalAdults: totalAdults,
      totalRooms: totalRooms,
      nights: nights,
      visitStartDate: visitStart,
      visitEndDate: visitEnd,

      outboundAirline: outboundAirline,
      outboundFlightNumber: outboundFlightNumber,
      outboundDeparture: outboundDeparture,
      outboundArrival: outboundArrival,
      outboundFromCity: outboundFromCity,
      outboundToCity: outboundToCity,
      outboundToCountry: outboundToCountry,


      // ✈️ RETURN
      returnAirline: returnAirline,
      returnFlightNumber: returnFlightNumber,
      returnDeparture: returnDeparture,
      returnArrival: returnArrival,
      returnFromCity: returnFromCity,
      returnToCity: returnToCity,
    );
  }
}
