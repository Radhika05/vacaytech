import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/continue_planning_model.dart';

class ContinuePlanningController {
  List<ContinuePlanningItem> data = [];

  final String baseUrl =
      "http://216.48.180.46:9998/tripplannerB2B/planB2B/itinerary/itineraries";

  final String token =
      "eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NjMxOTIxNjUsInN1YiI6Inphbmp1cm5lYW51akBnbWFpbC5jb20iLCJpc3MiOiJWb3lhemVyIn0.vwrCmeCuSWNeNyub2GIALTudVjqNoSeV-srKzmqHV74";

  Future<void> fetchContinuePlanning() async {
    print("📡 API CALL → Fetching Continue Planning Trips...");
    print("➡ URL: $baseUrl");

    try {
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      print("📨 STATUS: ${response.statusCode}");

      if (response.statusCode == 200) {
        final List jsonData = json.decode(response.body);

        print("🔍 JSON ITEMS: ${jsonData.length}");

        data = jsonData
            .map((e) => ContinuePlanningItem.fromJson(e))
            .toList();

        print("✅ Trips Loaded: ${data.length}");

      } else {
        print("❌ API Error ${response.statusCode}");
        print(response.body);
      }
    } catch (e) {
      print("❌ Exception: $e");
    }
  }
}
