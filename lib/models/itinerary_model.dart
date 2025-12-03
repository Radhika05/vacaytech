import 'package:intl/intl.dart';

class ItineraryModel {

  final String id;
  final String title;
  final String location;
  final String route;
  final String dateRange;

  ItineraryModel({
    required this.id,
    required this.title,
    required this.location,
    required this.route,
    required this.dateRange,
  });

  factory ItineraryModel.fromJson(Map<String, dynamic> json) {
    final meta = json["itineraryMetadata"] ?? {};

    // ✅ City / Title
    final String cityName = meta["name"] ?? "Unknown City";

    // ✅ Route (Source - Destination)
    final startLocation = meta["startLocation"] ?? {};
    final parentCity = startLocation["parentCityLocation"] ?? {};
    final String sourceCity = parentCity["name"] ?? "Source";

    // ✅ Format dates properly
    String formatDate(String? iso) {
      if (iso == null || iso.isEmpty) return "N/A";
      final date = DateTime.parse(iso);
      return DateFormat('dd MMMM yyyy').format(date);
    }

    final String startDate = meta["startDate"];
    final String endDate = meta["endDate"];

    return ItineraryModel(
      id: json["itineraryId"]?.toString() ?? "",

      title: cityName,
      location: cityName,
      route: "$sourceCity - $cityName",

      dateRange:
      "${formatDate(startDate)} - ${formatDate(endDate)}",
    );
  }
}
