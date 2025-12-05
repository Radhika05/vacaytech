import 'package:flutter/material.dart';

class TimelineModel {
  final String title;
  final List<String> details;
  final IconData icon;
  final Color iconColor;
  final bool isLast;

  TimelineModel({
    required this.title,
    required this.details,
    required this.icon,
    required this.iconColor,
    this.isLast = false,
  });
}
class TimelineParser {
  static TimelineModel fromJson(Map<String, dynamic> json, {bool isLast = false}) {
    final type = (json['transportType'] ?? json['type'] ?? '').toString().toUpperCase();

    String fromCity = json['from']?['parentCityLocation']?['name'] ?? "";
    String toCity = json['to']?['parentCityLocation']?['name'] ?? "";
    String dep = json['departureTime'] ?? json['segments']?[0]?['departureTime'] ?? "";
    String arr = json['arrivalTime'] ?? json['segments']?[0]?['arrivalTime'] ?? "";

    String providerCode = json['transportProviders']?[0]?['displayCode'] ?? "";
    String flightNumber = json['flightNumber'] ?? json['identifier'] ?? "";

    List<String> info = [];

    // ========================= ✈️ FLIGHT =========================
    if (type.contains("FLIGHT") || flightNumber.isNotEmpty) {
      if (providerCode.isNotEmpty) info.add("$providerCode - $flightNumber");
      if (dep.isNotEmpty) info.add("Dep: $dep");
      if (arr.isNotEmpty) info.add("Arr: $arr");

      return TimelineModel(
        title: "$fromCity → $toCity",
        icon: Icons.flight_takeoff,
        iconColor: Colors.green,
        details: info,
        isLast: isLast,
      );
    }

    // ========================= 🚗 CAR =========================
    if (type.contains("CAR")) {
      if (dep.isNotEmpty) info.add("Pickup: $dep");

      return TimelineModel(
        title: "Car Transfer • $fromCity → $toCity",
        icon: Icons.directions_car,
        iconColor: Colors.blue,
        details: info,
        isLast: isLast,
      );
    }

    // ========================= 🏨 HOTEL =========================
    if (json['visitPeriod'] != null) {
      int nights = json['visitPeriod']['numberOfNights'] ?? 0;
      if (nights > 0) info.add("$nights Nights Stay");

      return TimelineModel(
        title: json["destination"]?["name"] ?? "Hotel Stay",
        icon: Icons.hotel,
        iconColor: Colors.teal,
        details: info,
        isLast: isLast,
      );
    }

    // ========================= DEFAULT =========================
    return TimelineModel(
      title: fromCity.isNotEmpty ? fromCity : "Location",
      icon: Icons.location_on,
      iconColor: Colors.grey,
      details: info,
      isLast: isLast,
    );
  }
}
