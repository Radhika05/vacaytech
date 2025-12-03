import 'dart:convert';
import 'package:http/http.dart' as http;

class CreateItineraryService {
  static Future<Map<String, dynamic>> createItinerary(
      Map<String, dynamic> body) async {
    final url = Uri.parse(
        "http://216.48.180.46:9998/tripplannerB2B/planB2B/itinerary/create/city-template");

    try {
      print("🚀 Create Itinerary API Hit");
      print(jsonEncode(body));

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization":
          "Bearer eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NjMxOTIxNjUsInN1YiI6Inphbmp1cm5lYW51akBnbWFpbC5jb20iLCJpc3MiOiJWb3lhemVyIn0.vwrCmeCuSWNeNyub2GIALTudVjqNoSeV-srKzmqHV74",
        },
        body: jsonEncode(body),
      );

      print("✅ Status: ${response.statusCode}");
      print("📨 Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception("Server Error ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Create Itinerary Error: $e");
      throw Exception("Itinerary Failed");
    }
  }
}

