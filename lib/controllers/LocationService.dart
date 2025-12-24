import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class LocationService {
  static const String apiUrl =
      "http://216.48.180.46:9998/tripplannerB2B/planB2B/itinerary/airport/nearest-multiple";

  static const String bearerToken =
      "eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3MDE2Nzc4OTgsInN1YiI6InNodWJoYW12YXNrZXJAZm9yY2Vib2x0LmNvbSIsImlzcyI6IlZveWF6ZXIifQ.-wm2y_MeiUdLB26Ksv2AxeFE4fZXCY8L6IJ7lSAGRBE";

  // ------------------------------------------------------------
  // GET CURRENT LOCATION
  // ------------------------------------------------------------
  static Future<Position> getCurrentLocation() async {
    debugPrint("📌 Checking location services...");

    if (!await Geolocator.isLocationServiceEnabled()) {
      throw Exception("Location Services Disabled");
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location Permanently Denied");
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  // ------------------------------------------------------------
  // FETCH NEAREST AIRPORT + CITY (FIXED)
  // ------------------------------------------------------------
  static Future<Map<String, String>> getNearestAirportAndCity() async {
    try {
      debugPrint("🚀 Fetching current location...");
      final pos = await getCurrentLocation();

      debugPrint("📍 LAT: ${pos.latitude}, LNG: ${pos.longitude}");

      final body = {
        "airportNameSearch": "",
        "searchbyAirportName": true,
        "userMetadata": {
          "currencyISOCode": "INR",
          "homeLocation": {
            "IATACode": "DEL",
            "ISOCode": "IN",
            "longLat": {
              "latitude": pos.latitude,
              "longitude": pos.longitude,
              "unit": "degree"
            },
            "utcOffsetHours": 0
          },
          "locale": "en_IN"
        }
      };

      debugPrint("📤 Sending Request Body → $body");

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Authorization": "Bearer $bearerToken",
          "Content-Type": "application/json",
        },
        body: jsonEncode(body),
      );

      debugPrint("🌍 API Status Code: ${response.statusCode}");
      debugPrint("🌍 Raw API Response: ${response.body}");

      if (response.statusCode != 200) {
        return _fallback();
      }

      final decoded = jsonDecode(response.body);

      // ✅ CORRECT HANDLING: API RETURNS LIST
      if (decoded is List && decoded.isNotEmpty) {
        final first = decoded.first as Map<String, dynamic>;

        final city =
            first["parentCityLocation"]?["name"]?.toString() ?? "Unknown City";

        final airport =
            first["name"]?.toString() ?? "Unknown Airport";

        debugPrint("✅ Parsed City → $city");
        debugPrint("✅ Parsed Airport → $airport");

        return {
          "city": city,
          "airport": airport,
        };
      }

      debugPrint("⚠ API returned empty list");
      return _fallback();
    } catch (e, s) {
      debugPrint("❌ LOCATION ERROR: $e");
      debugPrint("STACK: $s");
      return _fallback();
    }
  }

  // ------------------------------------------------------------
  // FALLBACK
  // ------------------------------------------------------------
  static Map<String, String> _fallback() {
    return {
      "city": "Unknown",
      "airport": "Unknown",
    };
  }

  // ------------------------------------------------------------
  // PERMISSION WRAPPER
  // ------------------------------------------------------------
  static Future<bool> requestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }
}
