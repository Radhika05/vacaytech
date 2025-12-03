import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/occupancy_model.dart';
import '../models/select_option_model.dart';
import 'create_itinerary_service.dart';

class SelectOptionController {
  DateTime? selectedDate;
  List<PropertyStarRating> starRatings = [];
  List<PropertyType> propertyTypes = [];
  String? selectedDealValue;
  String? selectedDealStatus;
  int rooms = 2;
  int people = 2; // total travellers
  int selectedRating = 2;
  bool isCitiesLoading = false;
  String? selectedAirportName;

  void printSelectedDeal() {
    if (selectedDealStatus == null || selectedDealValue == null) {
      print("❌ No deal selected");
      return;
    }

    final selected = allDeals.firstWhere(
          (d) =>
      d["Stage"] == selectedDealStatus &&
          d["Deal_Name"] == selectedDealValue,
      orElse: () => null,
    );

    if (selected == null) {
      print("❌ Deal not found in API list");
      return;
    }

    print("✅ SELECTED DEAL:");
    print("Stage: $selectedDealStatus");
    print("Deal Name: $selectedDealValue");
    print("Deal ID: ${selected['id']}");
  }

  /// =======================================================
  /// 🚀 CREATE ITINERARY API (CALLED ON FINISH)
  /// =======================================================
  Future<Map<String, dynamic>> submitItinerary() async {

    // ✅ Selected City
    final selectedCity = cities.firstWhere(
          (c) => c.isSelected,
      orElse: () => cities.first,
    );

    // ✅ Selected Date
    final DateTime finalDate = selectedDate ?? DateTime.now();
    final String isoDate = finalDate.toUtc().toIso8601String();

    // ✅ Selected Theme
    final String selectedTheme = selectedThemes.isNotEmpty
        ? selectedThemes.first
        : "Family";

    // ✅ Selected Budget
    final String selectedBudget = budget.isNotEmpty
        ? budget.first.toUpperCase()
        : "BUDGET";

    // ✅ Deal
    final selectedDeal = allDeals.firstWhere(
          (d) =>
      d["Stage"] == selectedDealStatus &&
          d["Deal_Name"] == selectedDealValue,
      orElse: () => null,
    );
    debugPrint("Selected Deal: $selectedDeal");

    final dealDetails = selectedDealValue != null
        ? {
      "contactName": selectedDealValue,
      "dealName": selectedDealValue,
      "dealId": selectedDeal["id"],
      "creationDate": DateTime.now().toUtc().toIso8601String(),
    }
        : null;


    // ✅ Selected Pace (place)
    final int hoursPerDay = place.isNotEmpty
        ? int.tryParse(place.first.replaceAll(RegExp(r'[^0-9]'), '')) ?? 8
        : 8;

    // ✅ Occupancy
    final int totalAdults = people;
    final int totalRooms = rooms;

    final requestBody =
    {
      "attractionsModified": [],
      "conversionRate": 0.0,
      "destinations": [],
      "itineraryMetadata": {
        "adults": totalAdults ,
        "advanced": "",
        "attractionSelectionPreference": "TOUR",
        "budget": selectedBudget.toUpperCase(),
        "children": 0,
        "contentProviders": [
          {
            "contentType": "HOTEL",
            "providers": [
              "EXPEDIA"
            ]
          },
          {
            "contentType": "FLIGHT",
            "providers": [
              "TRAWEX",
              "EXPEDIA"
            ]
          }
        ],
        "currency": "USD",
        //"dayStartTime": "2025-11-20T09:00:36Z",
        "dayStartTime": "$isoDate",
        "dealDetails": {
          "contactName": "Aditya",
          "creationDate": "2025-11-28T10:40:59Z",
          "dealId": selectedDeal["id"],
          "dealName": selectedDeal["Deal_Name"]
        },
        "deletePoeFlights": false,
        "eventCategories": [],
        "hotelStarRating": 0.0,
        "infants": 0,
        "isTemplate": false,
        "passengerInfo": {
          "propertyStarRatings": [],
          "propertyType": [],
          "roomOccupancyDetails": {
            "adults": [],
            "childs": [],
            "infants": [],
            "numberOfGuests": totalAdults,
            "numberOfRooms": totalRooms,
            "roomDetails": [
              {
                "adults": totalAdults,
                "adultsList": [
                  "28",
                  "28"
                ],
                "children": []
              }
            ]
          }
        },
        "maxHoursPerDay": 8,
        "modifiedTime": 0.0,
        "multicity": false,
        "name": "${selectedCity.title}",
        "numberOfDays": 1,
        "popularity": 4,
        "portOfEntryTransitInfoExists": false,
        "portOfExitTransitInfoExists": false,
        "processed": false,
        "roundTripTransitInfoExists": false,
        "startDate": "$isoDate",
        "startLocation": {
         // "IATACode": "PNQ",
          "IATACode": "IXG",

          "ISOCode": "IN",
          "longLat": {
            "latitude": 18.581389,
            "longitude": 73.920556,
            "unit": "degree"
          },
          "name": selectedAirportName, // here i want to pass the selected airport name
          "parentCityLocation": {
            "citySkyScannerCode": "IPNQ-sky",
            "longLat": {
              "latitude": 18.581389,
              "longitude": 73.920556,
              "unit": "degree"
            },
            "name": "pune",// here i want to pass the start location
            "utcOffsetHours": 0
          },
          "type": "airport",
          "utcOffsetHours": "0.0"
        },
        "theme": selectedThemes,
        "travelPassParameters": [],
        "travellers": {
          "adults": [
            {
              "age": 28
            },
            {
              "age": 28
            }
          ],
          "childs": [],
          "infants": []
        },
        "tripTypes": [
          {
            "typeUri": "\u003chttp://rdf.zapmytrip.com/ns/classificationTheme/Nature\u003e"
          },
          {
            "typeUri": "\u003chttp://rdf.zapmytrip.com/ns/classificationTheme/ArtCulture\u003e"
          },
          {
            "typeUri": "\u003chttp://rdf.zapmytrip.com/ns/classificationTheme/History\u003e"
          },
          {
            "typeUri": "\u003chttp://rdf.zapmytrip.com/ns/classificationTheme/Family\u003e"
          },
          {
            "typeUri": "\u003chttp://rdf.zapmytrip.com/ns/classificationTheme/Adventure\u003e"
          }
        ],
        "userInfo": {
          "userMetadata": {
            "currencyISOCode": "USD",
            "emailId": "zanjurneanuj@gmail.com",
            "firstName": "Anuj Zanjurne",
            "homeLocation": {
              "IATACode": "DEL",
              "ISOCode": "IN",
              "longLat": {
                "latitude": 18.4895843,
                "longitude": 73.8582713
              },
              "mapApiName": "Pune, Maharashtra, India",
              "name": "Pune",
              "utcOffsetHours": 0
            },
            "lastName": "",
            "locale": "en-GB",
            "middleName": "",
            "phoneNumber": "919113985541",
            "startTime": "2025-11-20T09:00:36.253Z",
            "userFbID": "https://lh3.googleusercontent.com/a/ACg8ocLV-gNIZ4rsLk2wbcKEJlskCHTH_IkdWkVGiK2s_twqPOEf4_-g\u003ds96-c",
            "userType": "CUSTOMER"
          }
        },
        "version": 0.0
      },
      "ntdsModified": [
        {
          "images": [
            {
              "height": 0,
              "photoFileURL": "https://cdn.getyourguide.com/img/location/5ffeb433e4ef2.jpeg/135.jpg",
              "photoURL": "https://cdn.getyourguide.com/img/location/5ffeb433e4ef2.jpeg/135.jpg",
              "width": 0
            }
          ],
          "name": "${selectedCity.title}",
          "planningInfo": [
            {
              "editAction": "DURATION_MODIFED",
              "orderDetail": {
                "order": 1
              },
              "planningAttributes": "USER_MODIFIED"
            }
          ],
          "travelPassParameters": {
            "isSelected": false,
            "ntdUri": "http://rdf.freebase.com/ns/m.jp.tokyo",
            "order": 1
          },
          "uri": "${selectedCity.uri}",
          "visitDuration": {
            "duration": 2,
            "durationUnit": "DAYS"
          },
          "visitStatus": "NOT_VISITED"
        }
      ],
      "totalcost": 0.0,
      "transportUpdateComplete": false
    };

    debugPrint("✅ FINAL BODY SENT TO API:*******************************************************");
    debugPrint(jsonEncode(requestBody));
    debugPrint("****************************$selectedTheme*****************************************************");
    debugPrint("****************************$totalRooms*****************************************************");
    debugPrint("****************************$totalAdults*****************************************************");


    return await CreateItineraryService.createItinerary(requestBody);
  }


  List<String> get Deal {
    if (selectedDealStatus == null || selectedDealValue == null) return [];
    return ["$selectedDealStatus - $selectedDealValue"];
  }
  void togglePropertyType(PropertyType type) {
    type.isSelected = !type.isSelected;
  }
  List<String> get occupancy {
    List<String> result = [];

    // Rating value
    if (selectedRating > 0) {
      result.add("$selectedRating Star");
    }

    // Selected property types
    result.addAll(
      propertyTypes
          .where((e) => e.isSelected)
          .map((e) => e.name)
          .toList(),
    );

    return result;
  }

  Future<void> fetchOccupancyOptions() async {
    try {
      print("📡 Calling Occupancy Options API...");

      final url = Uri.parse(
        "http://216.48.180.46:9998/tripplannerB2B/planB2B/itinerary/ntds/ntd/hotel/search/options",
      );

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization":
          "Bearer eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NjMxOTIxNjUsInN1YiI6Inphbmp1cm5lYW51akBnbWFpbC5jb20iLCJpc3MiOiJWb3lhemVyIn0.vwrCmeCuSWNeNyub2GIALTudVjqNoSeV-srKzmqHV74",
        },
        body: jsonEncode({}), // ✅ backend expects POST body even if empty
      );

      print("✅ Status Code: ${response.statusCode}");
      print("📥 Raw Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        print("🧩 Decoded JSON: $data");

        final parsed = OccupancyResponse.fromJson(data);

        starRatings = parsed.propertyStarRatings;
        propertyTypes = parsed.propertyTypes;

        print("⭐ Ratings Loaded:");
        for (var r in starRatings) {
          print(" → ${r.name} (id: ${r.id})");
        }

        print("🏨 Property Types Loaded:");
        for (var p in propertyTypes) {
          print(" → ${p.name} (id: ${p.id})");
        }
      } else {
        print("❌ API Failed. Status: ${response.statusCode}");
      }
    } catch (e) {
      print("🚨 Occupancy API Error: $e");
    }
  }

 // ---------- PLACE OPTIONS FOR UI ----------
  List<Map<String, dynamic>> placeOptions = [
    {
      "title": "Normal",
      "subtitle": "8 hours",
      "icon": Icons.directions_walk,
    },
    {
      "title": "Relaxed",
      "subtitle": "10 hours",
      "icon": Icons.beach_access,
    },
    {
      "title": "Active",
      "subtitle": "12 hours",
      "icon": Icons.hiking,
    },
  ];

  // ---------- SELECTED PLACE VALUE ----------
  List<String> place = [];

  List<Map<String, dynamic>> budgetOptions = [
    {
      "title": "Budget",
      "subtitle": "Low range",
      "icon": Icons.savings,
    },
    {
      "title": "Medium",
      "subtitle": "Mid range",
      "icon": Icons.account_balance_wallet,
    },
    {
      "title": "Premium",
      "subtitle": "High range",
      "icon": Icons.star,
    },
  ];

// Selected budget
  List<String> budget = [];



  // Fetched lists
  List<String> dealStatuses = [];
  List<String> dealNames = [];

  // Full list of deals for filtering
  List<dynamic> allDeals = [];
  bool isThemeLoading = true;
  List theme = [];
  List<String> selectedThemes = [];

  /// =============================================
  /// 🔥 FETCH Theme FROM API
  /// =============================================
  Future<void> fetchThemes() async {
    // ✅ Set loading BEFORE anything else
    isThemeLoading = true;

    try {
      debugPrint("📡 Calling Theme API...");

      final response = await http.get(
        Uri.parse(
          "http://216.48.180.46:9998/tripplannerB2B/planB2B/itineraryTemplates/v2/themes",
        ),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",

          // ✅ Correct Authorization format
          "Authorization":
          "Bearer eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NjMxOTIxNjUsInN1YiI6Inphbmp1cm5lYW51akBnbWFpbC5jb20iLCJpc3MiOiJWb3lhemVyIn0.vwrCmeCuSWNeNyub2GIALTudVjqNoSeV-srKzmqHV74",
        },
      );

      debugPrint("✅ Theme API Status: ${response.statusCode}");
      debugPrint("📩 Theme Raw Response: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        if (decoded is Map && decoded.containsKey('themes')) {
          final List rawThemes = decoded['themes'];

          // ✅ Remove nulls + duplicates + safe casting
          theme = rawThemes
              .where((e) => e != null && e.toString().trim().isNotEmpty)
              .map((e) => e.toString())
              .toSet()
              .toList();

          debugPrint("🎯 Themes Loaded Successfully: $theme");
        } else {
          debugPrint("⚠️ Response does not contain 'themes' key");
          theme = [];
        }
      } else {
        debugPrint("❌ Theme API failed with ${response.statusCode}");
        theme = [];
      }
    } catch (e) {
      debugPrint("🚨 Theme API Error: $e");
      theme = [];
    } finally {
      // ✅ Always stop loader after API completes
      isThemeLoading = false;
    }
  }

  /// =============================================
  /// 🔥 FETCH DEALS FROM API
  /// =============================================
  ///  // API URL
     final String apiUrl = "http://216.48.180.46:9998/wachatbot/crm/deals";
  Future<void> fetchDeals() async {
    try {
      print("📡 Fetching CRM Deals...");

      final response = await http.get(Uri.parse(apiUrl));

      print("*****************************Find intenary id in this****************************");
      print(response);
      print("📨 STATUS: ${response.body}");
      if (response.statusCode == 200) {
        allDeals = json.decode(response.body);

        print("📌 Total Deals Found: ${allDeals.length}");

        // Extract unique stages
        dealStatuses = allDeals
            .map((e) => e["Stage"]?.toString() ?? "")
            .where((s) => s.isNotEmpty)
            .toSet()
            .toList();

        print("🎯 Deal Stages Loaded: $dealStatuses");

        // Extract unique deal names
        dealNames = allDeals
            .map((e) => e["Deal_Name"]?.toString() ?? "")
            .where((s) => s.isNotEmpty)
            .toSet()
            .toList();

        print("🏷 Deal Names Loaded: $dealNames");
      } else {
        print("❌ Error: ${response.statusCode}");
      }
    } catch (e) {
      print("❌ Exception fetching deals: $e");
    }
  }

  /// =============================================
  /// 🔍 FILTER DEAL NAMES BASED ON SELECTED STATUS
  /// =============================================
  List<String> getDealNamesForStage(String stage) {
    final normalizedStage = stage.trim().toLowerCase();

    return allDeals
        .where((e) =>
    e["Stage"] != null &&
        e["Stage"].toString().trim().toLowerCase() == normalizedStage)
        .map((e) => e["Deal_Name"]?.toString().trim() ?? "")
        .where((name) => name.isNotEmpty)
        .toList();
  }


  // ---------- Attractions ----------
  List<OptionItem> attractions = [
    // OptionItem(id: 1, title: "Leisure & Shopping"),
    // OptionItem(id: 2, title: "Adventure & Outdoor"),
    // OptionItem(id: 3, title: "Leisure & Shopping"),
    // OptionItem(id: 4, title: "Adventure & Outdoor"),
  ];

  // ---------- Events ----------
  List<OptionItem> events = [
    // OptionItem(id: 1, title: "Music Festival"),
    // OptionItem(id: 2, title: "Food Festival"),
    // OptionItem(id: 3, title: "Sports Event"),
    // OptionItem(id: 4, title: "Local Celebrations"),
  ];

  // ---------- Months ----------
  List<OptionItem> date = [
    // OptionItem(id: 1, title: "January"),
    // OptionItem(id: 2, title: "February"),
    // OptionItem(id: 3, title: "March"),
    // OptionItem(id: 4, title: "April"),
    // OptionItem(id: 5, title: "May"),
    // OptionItem(id: 6, title: "June"),
    // OptionItem(id: 7, title: "July"),
    // OptionItem(id: 8, title: "August"),
    // OptionItem(id: 9, title: "September"),
    // OptionItem(id: 10, title: "October"),
    // OptionItem(id: 11, title: "November"),
    // OptionItem(id: 12, title: "December"),
  ];

  // ---------- Cities ----------


  List<OptionItem> cities = [];
  static const String bearerToken =
      "eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3MDE2Nzc4OTgsInN1YiI6InNodWJoYW12YXNrZXJAZm9yY2Vib2x0LmNvbSIsImlzcyI6IlZveWF6ZXIifQ.-wm2y_MeiUdLB26Ksv2AxeFE4fZXCY8L6IJ7lSAGRBE";


  Future<void> fetchCitiesFromApi() async {
    try {
      isCitiesLoading = true;
      debugPrint("🚀 fetchCitiesFromApi() started");

      final url =
          "http://216.48.180.46:9998/tripplannerB2B/planB2B/itinerary/ntds/all";

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "accept": "application/json",
          "content-type": "application/json",
          "authorization": "bearer $bearerToken",
          "authprovider": "google",
          "app_version": "2.6",
          "app_version_code": "33",
          "os": "Android",
        },
      );

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        debugPrint("📦 Total Cities From API: ${data.length}");

        cities = data.map<OptionItem>((item) {

          /// ✅ Safe image extraction
          String photoUrl = "";
          if (item['images'] != null &&
              item['images'] is List &&
              item['images'].isNotEmpty &&
              item['images'][0]['photoURL'] != null) {
            photoUrl = item['images'][0]['photoURL'];
          }

          /// ✅ SAFE LATITUDE & LONGITUDE EXTRACTION
          final location = item['longLat'] ?? item['location'] ?? {};

          final double latitude = location['latitude'] != null
              ? double.tryParse(location['latitude'].toString()) ?? 0.0
              : 0.0;

          final double longitude = location['longitude'] != null
              ? double.tryParse(location['longitude'].toString()) ?? 0.0
              : 0.0;

          // debugPrint(
          //     "📍 City: ${item['name']} | Lat: $latitude | Lng: $longitude");

          return OptionItem(
            id: item['uri'].hashCode,
            title: item['name'] ?? '',
            uri: item['uri'] ?? '',
            country: item['countryName'] ?? '',
            photoUrl: photoUrl,
            latitude: latitude,
            longitude: longitude,
          );
        }).toList();

        debugPrint("✅ Cities Loaded Successfully: ${cities.length}");
      } else {
        debugPrint("❌ API FAILED");
        debugPrint("Response Code: ${response.statusCode}");
        debugPrint("Response Body: ${response.body}");
      }
    } catch (e) {
      debugPrint("🚨 ERROR: $e");
    } finally {
      isCitiesLoading = false;
    }
  }


  // List<OptionItem> Deal = [
  //   OptionItem(id: 1, title: "Deal Status"),
  //   OptionItem(id: 2, title: "Deal name"),
  // ];

  // ---------- Utils ----------
  void toggleSelect(OptionItem item) {
    item.isSelected = !item.isSelected;
  }

  void clearAll(List<OptionItem> list) {
    for (var i in list) {
      i.isSelected = false;
    }
  }
}

// Toggle selection
void toggleSelect(OptionItem item) {
  item.isSelected = !item.isSelected;
}
