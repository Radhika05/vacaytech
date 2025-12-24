class AlternateFLight {
  final FlightDuration? duration;
  final String? transportType;
  final String? serviceResourceType;
  final Price? price;
  final String? id;
  final String? notes;
  final bool? isManual;
  final String? identifier;
  final OutboundFLight? outboundFLight;
  final InboundFlight? inboundFlight;
  final List<PricingOption> pricingOptions;
  final bool? userSelected;
  final String? cabinClass;
  final String? flightProvider;
  final String? allProviders;


  AlternateFLight({
    this.duration,
    this.transportType,
    this.serviceResourceType,
    this.price,
    this.id,
    this.notes,
    this.isManual,
    this.identifier,
    this.outboundFLight,
    this.inboundFlight,
    this.pricingOptions = const [],
    this.userSelected,
    this.cabinClass,
    this.flightProvider,
    this.allProviders,
  });

  factory AlternateFLight.fromJson(Map<String, dynamic> json) {
    return AlternateFLight(
      duration: json["duration"] != null
          ? FlightDuration.fromJson(json["duration"])
          : null,

      transportType: json["transportType"],
      serviceResourceType: json["serviceResourceType"],
      price: json["price"] != null ? Price.fromJson(json["price"]) : null,

      id: json["id"],
      notes: json["notes"],
      isManual: json["isManual"],
      identifier: json["identifier"],

      outboundFLight: json["outboundFLight"] != null
          ? OutboundFLight.fromJson(json["outboundFLight"])
          : null,

      inboundFlight: json["inboundFlight"] != null
          ? InboundFlight.fromJson(json["inboundFlight"])
          : null,

      pricingOptions: (json["pricingOptions"] as List? ?? [])
          .map((e) => PricingOption.fromJson(e))
          .toList(),

      userSelected: json["userSelected"],
      cabinClass: json["cabinClass"],
      flightProvider: json["flightProvider"],
      allProviders: json["allProviders"],
    );
  }

  Map<String, dynamic> toJson() => {
    "duration": duration?.toJson(),
    "transportType": transportType,
    "serviceResourceType": serviceResourceType,
    "price": price?.toJson(),
    "id": id,
    "notes": notes,
    "isManual": isManual,
    "identifier": identifier,
    "outboundFLight": outboundFLight?.toJson(),
    "inboundFlight": inboundFlight?.toJson(),
    "pricingOptions": pricingOptions.map((e) => e.toJson()).toList(),
    "userSelected": userSelected,
    "cabinClass": cabinClass,
    "flightProvider": flightProvider,
    "allProviders": allProviders,
  };
}
class FlightDuration {
  final double? duration;
  final String? durationUnit;

  FlightDuration({this.duration, this.durationUnit});

  factory FlightDuration.fromJson(Map<String, dynamic> json) {
    return FlightDuration(
      duration: (json["duration"] as num?)?.toDouble(),
      durationUnit: json["durationUnit"],
    );
  }

  Map<String, dynamic> toJson() => {
    "duration": duration,
    "durationUnit": durationUnit,
  };
}
class LocationPoint {
  final String? name;
  final String? countryName;
  final double? latitude;
  final double? longitude;
  final String? iataCode;

  LocationPoint({
    this.name,
    this.countryName,
    this.latitude,
    this.longitude,
    this.iataCode,
  });

  factory LocationPoint.fromJson(Map<String, dynamic> json) {
    return LocationPoint(
      name: json["parentCityLocation"]?["name"] ?? json["name"],
      countryName: json["parentCityLocation"]?["countryName"],
      latitude: (json["longLat"]?["latitude"] as num?)?.toDouble(),
      longitude: (json["longLat"]?["longitude"] as num?)?.toDouble(),
      iataCode: json["IATACode"],
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "countryName": countryName,
    "latitude": latitude,
    "longitude": longitude,
    "IATACode": iataCode,
  };
}
class TransportProvider {
  final String? displayCode;
  final String? providerCode;
  final String? providerName;

  TransportProvider({
    this.displayCode,
    this.providerCode,
    this.providerName,
  });

  factory TransportProvider.fromJson(Map<String, dynamic> json) {
    return TransportProvider(
      displayCode: json["displayCode"],
      providerCode: json["providerCode"],
      providerName: json["providerName"],
    );
  }

  Map<String, dynamic> toJson() => {
    "displayCode": displayCode,
    "providerCode": providerCode,
    "providerName": providerName,
  };
}
class FlightSegment {
  final FlightDuration? duration;
  final String? departureTime;
  final String? arrivalTime;
  final List<TransportProvider> transportProviders;
  final String? transportType;
  final LocationPoint? from;
  final LocationPoint? to;
  final String? serviceResourceType;
  final String? notes;
  final bool? isManual;
  final String? identifier;
  final String? flightNumber;

  FlightSegment({
    this.duration,
    this.departureTime,
    this.arrivalTime,
    required this.transportProviders,
    this.transportType,
    this.from,
    this.to,
    this.serviceResourceType,
    this.notes,
    this.isManual,
    this.identifier,
    this.flightNumber,
  });

  factory FlightSegment.fromJson(Map<String, dynamic> json) {
    return FlightSegment(
      duration:
      json["duration"] != null ? FlightDuration.fromJson(json["duration"]) : null,
      departureTime: json["departureTime"],
      arrivalTime: json["arrivalTime"],

      transportProviders: (json["transportProviders"] as List? ?? [])
          .map((e) => TransportProvider.fromJson(e))
          .toList(),

      transportType: json["transportType"],
      from: json["from"] != null ? LocationPoint.fromJson(json["from"]) : null,
      to: json["to"] != null ? LocationPoint.fromJson(json["to"]) : null,

      serviceResourceType: json["serviceResourceType"],
      notes: json["notes"],
      isManual: json["isManual"],
      identifier: json["identifier"],
      flightNumber: json["flightNumber"],
    );
  }

  Map<String, dynamic> toJson() => {
    "duration": duration?.toJson(),
    "departureTime": departureTime,
    "arrivalTime": arrivalTime,
    "transportProviders":
    transportProviders.map((e) => e.toJson()).toList(),
    "transportType": transportType,
    "from": from?.toJson(),
    "to": to?.toJson(),
    "serviceResourceType": serviceResourceType,
    "notes": notes,
    "isManual": isManual,
    "identifier": identifier,
    "flightNumber": flightNumber,
  };
}
class OutboundFLight {
  final FlightDuration? duration;
  final String? departureTime;
  final String? arrivalTime;
  final String? transportType;
  final LocationPoint? from;
  final LocationPoint? to;
  final String? serviceResourceType;
  final String? notes;
  final bool? isManual;
  final String? identifier;
  final List<FlightSegment> segments;

  OutboundFLight({
    this.duration,
    this.departureTime,
    this.arrivalTime,
    this.transportType,
    this.from,
    this.to,
    this.serviceResourceType,
    this.notes,
    this.isManual,
    this.identifier,
    this.segments = const [],
  });

  factory OutboundFLight.fromJson(Map<String, dynamic> json) {
    return OutboundFLight(
      duration:
      json["duration"] != null ? FlightDuration.fromJson(json["duration"]) : null,
      departureTime: json["departureTime"],
      arrivalTime: json["arrivalTime"],
      transportType: json["transportType"],

      from: json["from"] != null ? LocationPoint.fromJson(json["from"]) : null,
      to: json["to"] != null ? LocationPoint.fromJson(json["to"]) : null,

      serviceResourceType: json["serviceResourceType"],
      notes: json["notes"],
      isManual: json["isManual"],
      identifier: json["identifier"],

      segments: (json["segments"] as List? ?? [])
          .map((e) => FlightSegment.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "duration": duration?.toJson(),
    "departureTime": departureTime,
    "arrivalTime": arrivalTime,
    "transportType": transportType,
    "from": from?.toJson(),
    "to": to?.toJson(),
    "serviceResourceType": serviceResourceType,
    "notes": notes,
    "isManual": isManual,
    "identifier": identifier,
    "segments": segments.map((e) => e.toJson()).toList(),
  };
}
class InboundFlight extends OutboundFLight {
  InboundFlight({
    super.duration,
    super.departureTime,
    super.arrivalTime,
    super.transportType,
    super.from,
    super.to,
    super.serviceResourceType,
    super.notes,
    super.isManual,
    super.identifier,
    super.segments,
  });

  factory InboundFlight.fromJson(Map<String, dynamic> json) {
    return InboundFlight(
      duration:
      json["duration"] != null ? FlightDuration.fromJson(json["duration"]) : null,
      departureTime: json["departureTime"],
      arrivalTime: json["arrivalTime"],
      transportType: json["transportType"],
      from: json["from"] != null ? LocationPoint.fromJson(json["from"]) : null,
      to: json["to"] != null ? LocationPoint.fromJson(json["to"]) : null,
      serviceResourceType: json["serviceResourceType"],
      notes: json["notes"],
      isManual: json["isManual"],
      identifier: json["identifier"],
      segments: (json["segments"] as List? ?? [])
          .map((e) => FlightSegment.fromJson(e))
          .toList(),
    );
  }
}
class PricingOption {
  final String? deepLinkUrl;
  final double? price;

  PricingOption({
    this.deepLinkUrl,
    this.price,
  });

  factory PricingOption.fromJson(Map<String, dynamic> json) {
    return PricingOption(
      deepLinkUrl: json["deepLinkUrl"],
      price: (json["price"] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    "deepLinkUrl": deepLinkUrl,
    "price": price,
  };
}
class Price {
  final String? displayCost;
  final String? displayCostAgent;
  final double? mandatoryTaxes;
  final bool? nonRefundable;
  final double? perAdultCost;
  final double? perChildCost;
  final double? perInfantCost;
  final bool? promotional;
  final double? totalAdultCost;
  final double? totalChildCost;
  final double? totalCost;
  final double? totalInfantCost;
  final double? totaltax;

  Price({
    this.displayCost,
    this.displayCostAgent,
    this.mandatoryTaxes,
    this.nonRefundable,
    this.perAdultCost,
    this.perChildCost,
    this.perInfantCost,
    this.promotional,
    this.totalAdultCost,
    this.totalChildCost,
    this.totalCost,
    this.totalInfantCost,
    this.totaltax,
  });

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      displayCost: json['displayCost'] as String?,
      displayCostAgent: json['displayCostAgent'] as String?,
      mandatoryTaxes: (json['mandatoryTaxes'] as num?)?.toDouble(),
      nonRefundable: json['nonRefundable'] as bool?,
      perAdultCost: (json['perAdultCost'] as num?)?.toDouble(),
      perChildCost: (json['perChildCost'] as num?)?.toDouble(),
      perInfantCost: (json['perInfantCost'] as num?)?.toDouble(),
      promotional: json['promotional'] as bool?,
      totalAdultCost: (json['totalAdultCost'] as num?)?.toDouble(),
      totalChildCost: (json['totalChildCost'] as num?)?.toDouble(),
      totalCost: (json['totalCost'] as num?)?.toDouble(),
      totalInfantCost: (json['totalInfantCost'] as num?)?.toDouble(),
      totaltax: (json['totaltax'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'displayCost': displayCost,
    'displayCostAgent': displayCostAgent,
    'mandatoryTaxes': mandatoryTaxes,
    'nonRefundable': nonRefundable,
    'perAdultCost': perAdultCost,
    'perChildCost': perChildCost,
    'perInfantCost': perInfantCost,
    'promotional': promotional,
    'totalAdultCost': totalAdultCost,
    'totalChildCost': totalChildCost,
    'totalCost': totalCost,
    'totalInfantCost': totalInfantCost,
    'totaltax': totaltax,
  };
}
