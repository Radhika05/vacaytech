import 'dart:convert';

import 'package:intl/intl.dart';

import 'AlternateFlightModel.dart';
import 'DaysPlan/DaysPlan.dart';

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
  final int outbondduration;
  final String outbounddurationUnit;

  // ✈️ RETURN FLIGHT
  final String returnAirline;
  final String returnFlightNumber;
  final String returnDeparture;
  final String returnArrival;
  final String returnFromCity;
  final String returnToCity;
  final int returnduration;
  final String returndurationUnit;
  // 🚗 CAR TRANSFER VALUES
  final double carDuration;
  final String carDurationUnit;
  //list of alternate flights
  final List<AlternateFLight> alternateFlights;
  final List<DaysPlan> daysPlan;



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
    required this.carDuration,
    required this.carDurationUnit, required this.returnduration, required this.returndurationUnit, required this.outbondduration, required this.outbounddurationUnit, required this.alternateFlights,required this.daysPlan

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
      daysPlan: daysPlan,
      carDuration: carDuration,
      carDurationUnit: carDurationUnit, returnduration: returnduration, returndurationUnit: returndurationUnit, outbondduration: outbondduration, outbounddurationUnit: outbounddurationUnit, alternateFlights: alternateFlights,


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
    // =========================
// PRIMARY FLIGHT
// =========================

    final primaryFlight = json["primaryFlight"] ?? {};

// OUTBOUND (Primary)
    String pOutboundAirline = "";
    String pOutboundFlightNumber = "";
    String pOutboundDeparture = "";
    String pOutboundArrival = "";
    String pOutboundFromCity = "";
    String pOutboundToCity = "";
    String pOutboundToCountry = "";
    int pOutboundDuration = 0;
    String pOutboundDurationUnit ='';
// if outbound exists
    if (primaryFlight["outboundFLight"] != null) {
      final outbound = primaryFlight["outboundFLight"] ?? {};

      final segment = (outbound["segments"] ?? []).isNotEmpty
          ? outbound["segments"][0]
          : {};

      final provider = (segment["transportProviders"] ?? []).isNotEmpty
          ? segment["transportProviders"][0]
          : {};

      pOutboundAirline = provider["displayCode"] ?? "";
      pOutboundFlightNumber = segment["identifier"] ?? "";
      pOutboundDeparture = segment["departureTime"] ?? "";
      pOutboundArrival = segment["arrivalTime"] ?? "";

      final from = segment["from"] ?? {};
      final to = segment["to"] ?? {};

      pOutboundFromCity = from["parentCityLocation"]?["name"] ?? "";
      pOutboundToCity = to["parentCityLocation"]?["name"] ?? "";
      pOutboundToCountry = to["parentCityLocation"]?["countryName"] ?? "";

      /// 🔥 Outbound Duration Extract Here
      final dur = outbound["duration"];
      if (dur != null && dur is Map) {
        pOutboundDuration = (dur["duration"] as num?)?.toInt() ?? 0;
        pOutboundDurationUnit = dur["durationUnit"]?.toString() ?? "";
      }
    }


// RETURN (Primary)
    String pReturnAirline = "";
    String pReturnFlightNumber = "";
    String pReturnDeparture = "";
    String pReturnArrival = "";
    String pReturnFromCity = "";
    String pReturnToCity = "";
    int pReturnduration = 0;
    String pReturndurationUnit = "";

    if (primaryFlight["duration"] != null) {
      final durationMap = primaryFlight["duration"]; // <-- this is a MAP

      pReturnduration = (durationMap["duration"] as num?)?.toInt() ?? 0;
      pReturndurationUnit = durationMap["durationUnit"]?.toString() ?? "";
    }


// if outbound exists
    if (primaryFlight["inboundFlight"] != null) {
      final inbound = primaryFlight["inboundFlight"] ?? {};

      final seg = (inbound["segments"] ?? []).isNotEmpty
          ? inbound["segments"][0]
          : {};

      final provider = (seg["transportProviders"] ?? []).isNotEmpty
          ? seg["transportProviders"][0]
          : {};

      pReturnAirline = provider["displayCode"] ?? "";
      pReturnFlightNumber = seg["identifier"] ?? "";
      pReturnDeparture = seg["departureTime"] ?? "";
      pReturnArrival = seg["arrivalTime"] ?? "";

      final from = seg["from"]?["parentCityLocation"] ?? {};
      final to = seg["to"]?["parentCityLocation"] ?? {};

      pReturnFromCity = from["name"] ?? "";
      pReturnToCity = to["name"] ?? "";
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
// ---------------- CAR DURATION (PORT OF ENTRY TRANSIT) ----------------
    double carDuration = 0;
    String carDurationUnit = "";

    final transit = json["portOfEntry"]?["transitDetailsToNextDestination"];
    if (transit != null && transit["selectedMode"] != null) {
      final dur = transit["selectedMode"]["duration"];
      if (dur != null) {
        carDuration = double.tryParse(dur["duration"].toString()) ?? 0;
        carDurationUnit = dur["durationUnit"] ?? "";
      }
    }
    //alt flight
    // ---------------- ALTERNATE FLIGHTS ----------------
    final alternateFlights = (json["alternateFLights"] as List? ?? [])
        .map((e) => AlternateFLight.fromJson(e))
        .toList();


    final dayPlan = (json["daysPlan"] as List? ?? [])
        .map((e) => DaysPlan.fromJson(e))
        .toList();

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

      outboundAirline: pOutboundAirline,
      outboundFlightNumber: pOutboundFlightNumber,
      outboundDeparture:pOutboundDeparture,
      outboundArrival: pOutboundArrival,
      outboundFromCity: pOutboundFromCity,
      outboundToCity: pOutboundToCity,
      outboundToCountry: pOutboundToCountry,


      // ✈️ RETURN
      returnAirline: pReturnAirline,
      returnFlightNumber: pReturnFlightNumber,
      returnDeparture: pReturnDeparture,
      returnArrival: pReturnArrival,
      returnFromCity: pReturnFromCity,
      returnToCity: pReturnToCity,

      carDuration: carDuration,
      carDurationUnit: carDurationUnit, returnduration: pReturnduration, returndurationUnit: pReturndurationUnit, outbondduration: pOutboundDuration, outbounddurationUnit: pOutboundDurationUnit, alternateFlights: alternateFlights,daysPlan: dayPlan,

    );
  }
}
