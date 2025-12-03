import 'dart:convert';
import 'dart:developer';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import '../models/location_model.dart';

class LocationSearchController {
  static const String apiUrl =
      "http://216.48.180.46:9998/tripplannerB2B/planB2B/itinerary/airport/nearest-multiple";

  static const String bearerToken =
      "eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3MDE2Nzc4OTgsInN1YiI6InNodWJoYW12YXNrZXJAZm9yY2Vib2x0LmNvbSIsImlzcyI6IlZveWF6ZXIifQ.-wm2y_MeiUdLB26Ksv2AxeFE4fZXCY8L6IJ7lSAGRBE";

  List<LocationModel> filteredLocations = [];

  /// ✅ NEAREST AIRPORT (HOME LOAD)
  Future<Map<String, String>> getNearestAirportAndCity() async {
    Position pos = await _getCurrentLocation();

    final body =
    {
      "airportNameSearch": "",
      "searchbyAirportName": false,
      "userMetadata": {
        "currencyISOCode": "INR",
        "homeLocation": {
          "ISOCode": "IN",
          "longLat": {
            "latitude": pos.latitude,
            "longitude": pos.longitude,
            "unit": "degree"
          }
        },
        "locale": "en_IN"
      }
    };

    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        "Authorization": "Bearer $bearerToken",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    final data = json.decode(response.body);
    log("📥 API Response: $data", name: "API");

    if (data is Map) {
      return {
        "airport": data["name"] ?? "Unknown Airport",
        "city": data["parentCityLocation"]?["name"] ?? "Unknown City",
      };
    }

    return {"airport": "Unknown", "city": "Unknown"};
  }

  /// 🌍 Get Current Location
  Future<Position> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) throw "Location service disabled";

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      throw "Location permission permanently denied";
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  /// 🔍 SEARCH MULTIPLE AIRPORTS (FIXED ✅)
  Future<List<LocationModel>> search(String query) async {
    log("🔍 Searching: $query", name: "AirportSearch");

    if (query.trim().length < 2) {
      filteredLocations = [];
      return filteredLocations;
    }

    try {
      Position pos = await _getCurrentLocation();

      final body =
      {
        "searchbyAirportName": query,
        "airportNameSearch": true,
        "userMetadata": {
          "currencyISOCode": "INR",
          "homeLocation": {
            "IATACode": "DEL",
            "ISOCode": "IN",
            "longLat": { "latitude": pos.latitude, "longitude": pos.longitude, "unit": "degree" }
          },
          "locale": "en_IN"
        }
      //   {
      //     "sameCountryOnly": false,
      //     "searchByName": true,
      //     "userMetadata": {
      //       "currencyISOCode": "INR",
      //       "homeLocation": {
      //         "ISOCode": "IN",
      //         "longLat": {
      //           "latitude": pos.latitude,
      //           "longitude": pos.longitude,
      //           "unit": "degree"
      //         }
      //       },
      //       "locale": "en_IN"
      //     }
      //
      };

      log("📩 Sending Request: $body", name: "API Request");

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Authorization": "Bearer $bearerToken",
          "Content-Type": "application/json",
        },
        body: jsonEncode(body),
      );

      if (response.statusCode != 200) return [];

      final data = json.decode(response.body);
      log("📥 API Response: $data", name: "API");

      String q = query.toLowerCase();
      List<LocationModel> results = [];

      if (data is List) {
        results = data.map<LocationModel>((item) {
          return LocationModel(
            title: item["name"] ?? "",
            subtitle: item["parentCityLocation"]?["name"] ?? "",
          );
        })
            .where((loc) =>
        loc.title.toLowerCase().contains(q) ||
            loc.subtitle.toLowerCase().contains(q))
            .toList();
      }
      else if (data is Map) {
        String airportName = (data["name"] ?? "").toString().toLowerCase();

        if (airportName.contains(q)) {
          results = [
            LocationModel(
              title: data["name"] ?? "",
              subtitle: data["parentCityLocation"]?["name"] ?? "",
            )
          ];
        }
      }

      filteredLocations = results;
      log("📄 Results: ${filteredLocations.length}", name: "AirportSearch");
      return filteredLocations;

    } catch (e) {
      log("❌ ERROR: $e", name: "API");
      return [];
    }
  }
}
