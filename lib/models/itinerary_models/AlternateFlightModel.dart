class AlternateFlightModel {
  final String outboundAirline;
  final String outboundFlightNumber;
  final String outboundDeparture;
  final String outboundArrival;
  final String outboundFromCity;
  final String outboundToCity;
  final String outboundToCountry;
  final int outboundDuration;
  final String outboundDurationUnit;

  AlternateFlightModel({
    required this.outboundAirline,
    required this.outboundFlightNumber,
    required this.outboundDeparture,
    required this.outboundArrival,
    required this.outboundFromCity,
    required this.outboundToCity,
    required this.outboundToCountry,
    required this.outboundDuration,
    required this.outboundDurationUnit,
  });

  factory AlternateFlightModel.fromJson(Map<String, dynamic> json) {
    final meta = json['itineraryMetadata'] ?? {};
    final alternateFlight = (meta["alternateFLights"] ?? []).isNotEmpty
        ? meta["alternateFLights"][0]
        : {}; // pick index 0 safely

    /// Values
    String airline = "";
    String flightNumber = "";
    String departure = "";
    String arrival = "";
    String fromCity = "";
    String toCity = "";
    String toCountry = "";
    int duration = 0;
    String durationUnit = "";

    if (alternateFlight["outboundFLight"] != null) {
      final outbound = alternateFlight["outboundFLight"] ?? {};
      final segment = (outbound["segments"] ?? []).isNotEmpty
          ? outbound["segments"][0]
          : {};

      final provider = (segment["transportProviders"] ?? []).isNotEmpty
          ? segment["transportProviders"][0]
          : {};

      airline = provider["displayCode"] ?? "";
      flightNumber = segment["identifier"] ?? "";
      departure = segment["departureTime"] ?? "";
      arrival = segment["arrivalTime"] ?? "";

      final from = segment["from"] ?? {};
      final to = segment["to"] ?? {};

      fromCity = from["parentCityLocation"]?["name"] ?? "";
      toCity = to["parentCityLocation"]?["name"] ?? "";
      toCountry = to["parentCityLocation"]?["countryName"] ?? "";

      /// 🔥 Duration Extract
      final dur = outbound["duration"];
      if (dur != null && dur is Map) {
        duration = (dur["duration"] as num?)?.toInt() ?? 0;
        durationUnit = dur["durationUnit"]?.toString() ?? "";
      }
    }

    return AlternateFlightModel(
      outboundAirline: airline,
      outboundFlightNumber: flightNumber,
      outboundDeparture: departure,
      outboundArrival: arrival,
      outboundFromCity: fromCity,
      outboundToCity: toCity,
      outboundToCountry: toCountry,
      outboundDuration: duration,
      outboundDurationUnit: durationUnit,
    );
  }
}


/// ---------- Distance ----------
class Distance {
  int distance;
  String unit;

  Distance({
    required this.distance,
    required this.unit,
  });

  factory Distance.fromJson(Map<String, dynamic> json) =>
      Distance(
        distance: json["distance"],
        unit: json["unit"],
      );

  Map<String, dynamic> toJson() =>
      {
        "distance": distance,
        "unit": unit,
      };
}

/// ---------- Duration ----------
class FlightDuration {
  final int? duration;
  final String? durationUnit;

  FlightDuration({this.duration, this.durationUnit});

  factory FlightDuration.fromJson(Map<String, dynamic> json) =>
      FlightDuration(
        duration: json["duration"] ?? 0,
        durationUnit: json["durationUnit"] ?? "",
      );

  Map<String, dynamic> toJson() =>
      {
        "duration": duration,
        "durationUnit": durationUnit,
      };
}

/// ---------- Location ----------
class LocationPoint {
  final String? name;
  final String? country;
  final double? lat;
  final double? lng;

  LocationPoint({this.name, this.country, this.lat, this.lng});

  factory LocationPoint.fromJson(Map<String, dynamic> json) =>
      LocationPoint(
        name: json["parentCityLocation"]?["name"],
        country: json["parentCityLocation"]?["countryName"],
        lat: double.tryParse(json["longLat"]?["latitude"]?.toString() ?? "0"),
        lng: double.tryParse(json["longLat"]?["longitude"]?.toString() ?? "0"),
      );

  Map<String, dynamic> toJson() =>
      {
        "name": name,
        "country": country,
        "lat": lat,
        "lng": lng
      };
}
