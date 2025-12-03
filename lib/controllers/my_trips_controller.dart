import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/itinerary_model.dart';

class MyTripsController {
  List<ItineraryModel> upcomingTrips = [];
  List<ItineraryModel> completedTrips = [];
  List<ItineraryModel> savedTrips = [];

  final String baseUrl =
      "http://216.48.180.46:9998/tripplannerB2B/planB2B/itinerary/itineraries";

  final String token =
      "eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NjMxOTIxNjUsInN1YiI6Inphbmp1cm5lYW51akBnbWFpbC5jb20iLCJpc3MiOiJWb3lhemVyIn0.vwrCmeCuSWNeNyub2GIALTudVjqNoSeV-srKzmqHV74";

  /// ===============================
  /// 🔥 Fetch Saved Trips from API
  /// ===============================
  Future<void> fetchSavedTrips() async {
    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);

        savedTrips = data.map((e) => ItineraryModel.fromJson(e)).toList();
        print("Saved Trips Loaded: ${savedTrips.length}");
      } else {
        print("API Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching trips: $e");
    }
  }
}
