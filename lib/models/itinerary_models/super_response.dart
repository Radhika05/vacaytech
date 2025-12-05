// To parse this JSON data, do
//
//     final superItineraryResponseModel = superItineraryResponseModelFromJson(jsonString);

import 'dart:convert';

SuperItineraryResponseModel superItineraryResponseModelFromJson(String str) => SuperItineraryResponseModel.fromJson(json.decode(str));

String superItineraryResponseModelToJson(SuperItineraryResponseModel data) => json.encode(data.toJson());

class SuperItineraryResponseModel {
  ItineraryMetadata itineraryMetadata;
  String itineraryId;
  PortOfEntry portOfEntry;
  PortOfExit portOfExit;
  List<DaysPlan> daysPlan;
  List<NtdsModified> ntdsModified;
  List<dynamic> attractionsModified;
  List<dynamic> alternateFLights;
  bool transportUpdateComplete;
  PricingSummary pricingSummary;
  int conversionRate;

  SuperItineraryResponseModel({
    required this.itineraryMetadata,
    required this.itineraryId,
    required this.portOfEntry,
    required this.portOfExit,
    required this.daysPlan,
    required this.ntdsModified,
    required this.attractionsModified,
    required this.alternateFLights,
    required this.transportUpdateComplete,
    required this.pricingSummary,
    required this.conversionRate,
  });

  factory SuperItineraryResponseModel.fromJson(Map<String, dynamic> json) => SuperItineraryResponseModel(
    itineraryMetadata: ItineraryMetadata.fromJson(json["itineraryMetadata"]),
    itineraryId: json["itineraryId"],
    portOfEntry: PortOfEntry.fromJson(json["portOfEntry"]),
    portOfExit: PortOfExit.fromJson(json["portOfExit"]),
    daysPlan: List<DaysPlan>.from(json["daysPlan"].map((x) => DaysPlan.fromJson(x))),
    ntdsModified: List<NtdsModified>.from(json["ntdsModified"].map((x) => NtdsModified.fromJson(x))),
    attractionsModified: List<dynamic>.from(json["attractionsModified"].map((x) => x)),
    alternateFLights: List<dynamic>.from(json["alternateFLights"].map((x) => x)),
    transportUpdateComplete: json["transportUpdateComplete"],
    pricingSummary: PricingSummary.fromJson(json["pricingSummary"]),
    conversionRate: json["conversionRate"],
  );

  Map<String, dynamic> toJson() => {
    "itineraryMetadata": itineraryMetadata.toJson(),
    "itineraryId": itineraryId,
    "portOfEntry": portOfEntry.toJson(),
    "portOfExit": portOfExit.toJson(),
    "daysPlan": List<dynamic>.from(daysPlan.map((x) => x.toJson())),
    "ntdsModified": List<dynamic>.from(ntdsModified.map((x) => x.toJson())),
    "attractionsModified": List<dynamic>.from(attractionsModified.map((x) => x)),
    "alternateFLights": List<dynamic>.from(alternateFLights.map((x) => x)),
    "transportUpdateComplete": transportUpdateComplete,
    "pricingSummary": pricingSummary.toJson(),
    "conversionRate": conversionRate,
  };
}

class DaysPlan {
  DateTime day;
  int hoursPlanned;
  List<PartDaysPlanned> partDaysPlanned;

  DaysPlan({
    required this.day,
    required this.hoursPlanned,
    required this.partDaysPlanned,
  });

  factory DaysPlan.fromJson(Map<String, dynamic> json) => DaysPlan(
    day: DateTime.parse(json["day"]),
    hoursPlanned: json["hoursPlanned"],
    partDaysPlanned: List<PartDaysPlanned>.from(json["partDaysPlanned"].map((x) => PartDaysPlanned.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "day": day.toIso8601String(),
    "hoursPlanned": hoursPlanned,
    "partDaysPlanned": List<dynamic>.from(partDaysPlanned.map((x) => x.toJson())),
  };
}

class PartDaysPlanned {
  int hoursPlanned;
  Destination destination;
  List<Attraction> attractions;
  List<Transfer> transfers;

  PartDaysPlanned({
    required this.hoursPlanned,
    required this.destination,
    required this.attractions,
    required this.transfers,
  });

  factory PartDaysPlanned.fromJson(Map<String, dynamic> json) => PartDaysPlanned(
    hoursPlanned: json["hoursPlanned"],
    destination: Destination.fromJson(json["destination"]),
    attractions: List<Attraction>.from(json["attractions"].map((x) => Attraction.fromJson(x))),
    transfers: List<Transfer>.from(json["transfers"].map((x) => Transfer.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "hoursPlanned": hoursPlanned,
    "destination": destination.toJson(),
    "attractions": List<dynamic>.from(attractions.map((x) => x.toJson())),
    "transfers": List<dynamic>.from(transfers.map((x) => x.toJson())),
  };
}

class Attraction {
  List<AttractionImage> images;
  LongLat longLat;
  String name;
  String primaryUri;
  String uri;
  int utcOffsetHours;
  String destinationId;
  VisitPeriod visitPeriod;
  String visitStatus;
  List<dynamic> tripTypes;
  int score;
  int adjustedScore;
  int popularity;
  bool isShadowedAttraction;
  int noOfReviews;
  int combinedScore;
  List<String> highlights;
  String inclusions;
  String exclusions;
  int downloadIndex;
  bool isAvailable;
  String description;

  Attraction({
    required this.images,
    required this.longLat,
    required this.name,
    required this.primaryUri,
    required this.uri,
    required this.utcOffsetHours,
    required this.destinationId,
    required this.visitPeriod,
    required this.visitStatus,
    required this.tripTypes,
    required this.score,
    required this.adjustedScore,
    required this.popularity,
    required this.isShadowedAttraction,
    required this.noOfReviews,
    required this.combinedScore,
    required this.highlights,
    required this.inclusions,
    required this.exclusions,
    required this.downloadIndex,
    required this.isAvailable,
    required this.description,
  });

  factory Attraction.fromJson(Map<String, dynamic> json) => Attraction(
    images: List<AttractionImage>.from(json["images"].map((x) => AttractionImage.fromJson(x))),
    longLat: LongLat.fromJson(json["longLat"]),
    name: json["name"],
    primaryUri: json["primaryUri"],
    uri: json["uri"],
    utcOffsetHours: json["utcOffsetHours"],
    destinationId: json["destinationId"],
    visitPeriod: VisitPeriod.fromJson(json["visitPeriod"]),
    visitStatus: json["visitStatus"],
    tripTypes: List<dynamic>.from(json["tripTypes"].map((x) => x)),
    score: json["score"],
    adjustedScore: json["adjustedScore"],
    popularity: json["popularity"],
    isShadowedAttraction: json["isShadowedAttraction"],
    noOfReviews: json["noOfReviews"],
    combinedScore: json["combinedScore"],
    highlights: List<String>.from(json["highlights"].map((x) => x)),
    inclusions: json["inclusions"],
    exclusions: json["exclusions"],
    downloadIndex: json["downloadIndex"],
    isAvailable: json["isAvailable"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "images": List<dynamic>.from(images.map((x) => x.toJson())),
    "longLat": longLat.toJson(),
    "name": name,
    "primaryUri": primaryUri,
    "uri": uri,
    "utcOffsetHours": utcOffsetHours,
    "destinationId": destinationId,
    "visitPeriod": visitPeriod.toJson(),
    "visitStatus": visitStatus,
    "tripTypes": List<dynamic>.from(tripTypes.map((x) => x)),
    "score": score,
    "adjustedScore": adjustedScore,
    "popularity": popularity,
    "isShadowedAttraction": isShadowedAttraction,
    "noOfReviews": noOfReviews,
    "combinedScore": combinedScore,
    "highlights": List<dynamic>.from(highlights.map((x) => x)),
    "inclusions": inclusions,
    "exclusions": exclusions,
    "downloadIndex": downloadIndex,
    "isAvailable": isAvailable,
    "description": description,
  };
}

class AttractionImage {
  int height;
  int width;
  String photoFileUrl;
  String photoId;
  String photoTitle;

  AttractionImage({
    required this.height,
    required this.width,
    required this.photoFileUrl,
    required this.photoId,
    required this.photoTitle,
  });

  factory AttractionImage.fromJson(Map<String, dynamic> json) => AttractionImage(
    height: json["height"],
    width: json["width"],
    photoFileUrl: json["photoFileURL"],
    photoId: json["photoId"],
    photoTitle: json["photoTitle"],
  );

  Map<String, dynamic> toJson() => {
    "height": height,
    "width": width,
    "photoFileURL": photoFileUrl,
    "photoId": photoId,
    "photoTitle": photoTitle,
  };
}

class LongLat {
  double latitude;
  double longitude;
  String unit;

  LongLat({
    required this.latitude,
    required this.longitude,
    required this.unit,
  });

  factory LongLat.fromJson(Map<String, dynamic> json) => LongLat(
    latitude: json["latitude"]?.toDouble(),
    longitude: json["longitude"]?.toDouble(),
    unit: json["unit"],
  );

  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "longitude": longitude,
    "unit": unit,
  };
}

class VisitPeriod {
  DateTime endDate;
  int numberOfNights;
  DateTime startDate;

  VisitPeriod({
    required this.endDate,
    required this.numberOfNights,
    required this.startDate,
  });

  factory VisitPeriod.fromJson(Map<String, dynamic> json) => VisitPeriod(
    endDate: DateTime.parse(json["endDate"]),
    numberOfNights: json["numberOfNights"],
    startDate: DateTime.parse(json["startDate"]),
  );

  Map<String, dynamic> toJson() => {
    "endDate": endDate.toIso8601String(),
    "numberOfNights": numberOfNights,
    "startDate": startDate.toIso8601String(),
  };
}

class Destination {
  String isoCode;
  String citySkyScannerCode;
  String countryName;
  String countryUri;
  String expediaAirportIds;
  String expediaMultiAirportIds;
  LongLat longLat;
  String mapApiName;
  String name;
  String timeZoneRegionName;
  String trawexAirportIds;
  String trawexMultiAirportIds;
  String uri;
  int utcOffsetHours;
  VisitPeriod visitPeriod;
  VisitDuration visitDuration;
  List<PlanningInfo> planningInfo;
  Ation transitTimeToNextLocation;
  TransitDetailToNextDestination transitDetailToNextDestination;
  List<dynamic> alternateTransitDetailsToNextDestination;
  String visitStatus;
  List<dynamic> tripTypes;
  int numberOfAttractions;
  int numberOfEvents;
  List<DestinationId> destinationIds;
  int hotelMinStarRating;

  Destination({
    required this.isoCode,
    required this.citySkyScannerCode,
    required this.countryName,
    required this.countryUri,
    required this.expediaAirportIds,
    required this.expediaMultiAirportIds,
    required this.longLat,
    required this.mapApiName,
    required this.name,
    required this.timeZoneRegionName,
    required this.trawexAirportIds,
    required this.trawexMultiAirportIds,
    required this.uri,
    required this.utcOffsetHours,
    required this.visitPeriod,
    required this.visitDuration,
    required this.planningInfo,
    required this.transitTimeToNextLocation,
    required this.transitDetailToNextDestination,
    required this.alternateTransitDetailsToNextDestination,
    required this.visitStatus,
    required this.tripTypes,
    required this.numberOfAttractions,
    required this.numberOfEvents,
    required this.destinationIds,
    required this.hotelMinStarRating,
  });

  factory Destination.fromJson(Map<String, dynamic> json) => Destination(
    isoCode: json["ISOCode"],
    citySkyScannerCode: json["citySkyScannerCode"],
    countryName: json["countryName"],
    countryUri: json["countryUri"],
    expediaAirportIds: json["expediaAirportIds"],
    expediaMultiAirportIds: json["expediaMultiAirportIds"],
    longLat: LongLat.fromJson(json["longLat"]),
    mapApiName: json["mapApiName"],
    name: json["name"],
    timeZoneRegionName: json["timeZoneRegionName"],
    trawexAirportIds: json["trawexAirportIds"],
    trawexMultiAirportIds: json["trawexMultiAirportIds"],
    uri: json["uri"],
    utcOffsetHours: json["utcOffsetHours"],
    visitPeriod: VisitPeriod.fromJson(json["visitPeriod"]),
    visitDuration: VisitDuration.fromJson(json["visitDuration"]),
    planningInfo: List<PlanningInfo>.from(json["planningInfo"].map((x) => PlanningInfo.fromJson(x))),
    transitTimeToNextLocation: Ation.fromJson(json["transitTimeToNextLocation"]),
    transitDetailToNextDestination: TransitDetailToNextDestination.fromJson(json["transitDetailToNextDestination"]),
    alternateTransitDetailsToNextDestination: List<dynamic>.from(json["alternateTransitDetailsToNextDestination"].map((x) => x)),
    visitStatus: json["visitStatus"],
    tripTypes: List<dynamic>.from(json["tripTypes"].map((x) => x)),
    numberOfAttractions: json["numberOfAttractions"],
    numberOfEvents: json["numberOfEvents"],
    destinationIds: List<DestinationId>.from(json["destinationIds"].map((x) => DestinationId.fromJson(x))),
    hotelMinStarRating: json["hotelMinStarRating"],
  );

  Map<String, dynamic> toJson() => {
    "ISOCode": isoCode,
    "citySkyScannerCode": citySkyScannerCode,
    "countryName": countryName,
    "countryUri": countryUri,
    "expediaAirportIds": expediaAirportIds,
    "expediaMultiAirportIds": expediaMultiAirportIds,
    "longLat": longLat.toJson(),
    "mapApiName": mapApiName,
    "name": name,
    "timeZoneRegionName": timeZoneRegionName,
    "trawexAirportIds": trawexAirportIds,
    "trawexMultiAirportIds": trawexMultiAirportIds,
    "uri": uri,
    "utcOffsetHours": utcOffsetHours,
    "visitPeriod": visitPeriod.toJson(),
    "visitDuration": visitDuration.toJson(),
    "planningInfo": List<dynamic>.from(planningInfo.map((x) => x.toJson())),
    "transitTimeToNextLocation": transitTimeToNextLocation.toJson(),
    "transitDetailToNextDestination": transitDetailToNextDestination.toJson(),
    "alternateTransitDetailsToNextDestination": List<dynamic>.from(alternateTransitDetailsToNextDestination.map((x) => x)),
    "visitStatus": visitStatus,
    "tripTypes": List<dynamic>.from(tripTypes.map((x) => x)),
    "numberOfAttractions": numberOfAttractions,
    "numberOfEvents": numberOfEvents,
    "destinationIds": List<dynamic>.from(destinationIds.map((x) => x.toJson())),
    "hotelMinStarRating": hotelMinStarRating,
  };
}

class DestinationId {
  String source;

  DestinationId({
    required this.source,
  });

  factory DestinationId.fromJson(Map<String, dynamic> json) => DestinationId(
    source: json["source"],
  );

  Map<String, dynamic> toJson() => {
    "source": source,
  };
}

class PlanningInfo {
  String editAction;
  OrderDetail orderDetail;
  String planningAttributes;

  PlanningInfo({
    required this.editAction,
    required this.orderDetail,
    required this.planningAttributes,
  });

  factory PlanningInfo.fromJson(Map<String, dynamic> json) => PlanningInfo(
    editAction: json["editAction"],
    orderDetail: OrderDetail.fromJson(json["orderDetail"]),
    planningAttributes: json["planningAttributes"],
  );

  Map<String, dynamic> toJson() => {
    "editAction": editAction,
    "orderDetail": orderDetail.toJson(),
    "planningAttributes": planningAttributes,
  };
}

class OrderDetail {
  int order;

  OrderDetail({
    required this.order,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
    order: json["order"],
  );

  Map<String, dynamic> toJson() => {
    "order": order,
  };
}

class TransitDetailToNextDestination {
  TransitDetailToNextDestinationSelectedMode selectedMode;

  TransitDetailToNextDestination({
    required this.selectedMode,
  });

  factory TransitDetailToNextDestination.fromJson(Map<String, dynamic> json) => TransitDetailToNextDestination(
    selectedMode: TransitDetailToNextDestinationSelectedMode.fromJson(json["selectedMode"]),
  );

  Map<String, dynamic> toJson() => {
    "selectedMode": selectedMode.toJson(),
  };
}

class TransitDetailToNextDestinationSelectedMode {
  String type;
  Distance distance;
  Ation duration;
  DateTime departureTime;
  DateTime arrivalTime;
  String transportType;
  To from;
  From to;
  BookingStatus bookingStatus;
  DateTime pickupTime;
  DateTime dropOffTime;
  String serviceResourceType;
  String notes;
  TransportImage transportImage;
  TransferParameter transferParameter;
  bool isManual;
  String sipp;
  bool airConditioning;
  int numberOfBags;
  String carClass;
  int doors;
  bool mandatoryChauffeur;
  bool manual;
  int priceAllDays;
  String sippCode;
  String vehicle;
  String websiteName;
  int capacity;

  TransitDetailToNextDestinationSelectedMode({
    required this.type,
    required this.distance,
    required this.duration,
    required this.departureTime,
    required this.arrivalTime,
    required this.transportType,
    required this.from,
    required this.to,
    required this.bookingStatus,
    required this.pickupTime,
    required this.dropOffTime,
    required this.serviceResourceType,
    required this.notes,
    required this.transportImage,
    required this.transferParameter,
    required this.isManual,
    required this.sipp,
    required this.airConditioning,
    required this.numberOfBags,
    required this.carClass,
    required this.doors,
    required this.mandatoryChauffeur,
    required this.manual,
    required this.priceAllDays,
    required this.sippCode,
    required this.vehicle,
    required this.websiteName,
    required this.capacity,
  });

  factory TransitDetailToNextDestinationSelectedMode.fromJson(Map<String, dynamic> json) => TransitDetailToNextDestinationSelectedMode(
    type: json["type"],
    distance: Distance.fromJson(json["distance"]),
    duration: Ation.fromJson(json["duration"]),
    departureTime: DateTime.parse(json["departureTime"]),
    arrivalTime: DateTime.parse(json["arrivalTime"]),
    transportType: json["transportType"],
    from: To.fromJson(json["from"]),
    to: From.fromJson(json["to"]),
    bookingStatus: BookingStatus.fromJson(json["bookingStatus"]),
    pickupTime: DateTime.parse(json["pickupTime"]),
    dropOffTime: DateTime.parse(json["dropOffTime"]),
    serviceResourceType: json["serviceResourceType"],
    notes: json["notes"],
    transportImage: TransportImage.fromJson(json["transportImage"]),
    transferParameter: TransferParameter.fromJson(json["transferParameter"]),
    isManual: json["isManual"],
    sipp: json["sipp"],
    airConditioning: json["airConditioning"],
    numberOfBags: json["numberOfBags"],
    carClass: json["carClass"],
    doors: json["doors"],
    mandatoryChauffeur: json["mandatoryChauffeur"],
    manual: json["manual"],
    priceAllDays: json["priceAllDays"],
    sippCode: json["SIPP_Code"],
    vehicle: json["vehicle"],
    websiteName: json["websiteName"],
    capacity: json["capacity"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "distance": distance.toJson(),
    "duration": duration.toJson(),
    "departureTime": departureTime.toIso8601String(),
    "arrivalTime": arrivalTime.toIso8601String(),
    "transportType": transportType,
    "from": from.toJson(),
    "to": to.toJson(),
    "bookingStatus": bookingStatus.toJson(),
    "pickupTime": pickupTime.toIso8601String(),
    "dropOffTime": dropOffTime.toIso8601String(),
    "serviceResourceType": serviceResourceType,
    "notes": notes,
    "transportImage": transportImage.toJson(),
    "transferParameter": transferParameter.toJson(),
    "isManual": isManual,
    "sipp": sipp,
    "airConditioning": airConditioning,
    "numberOfBags": numberOfBags,
    "carClass": carClass,
    "doors": doors,
    "mandatoryChauffeur": mandatoryChauffeur,
    "manual": manual,
    "priceAllDays": priceAllDays,
    "SIPP_Code": sippCode,
    "vehicle": vehicle,
    "websiteName": websiteName,
    "capacity": capacity,
  };
}

class BookingStatus {
  String bookingStatus;
  DateTime bookingStatusSetTime;

  BookingStatus({
    required this.bookingStatus,
    required this.bookingStatusSetTime,
  });

  factory BookingStatus.fromJson(Map<String, dynamic> json) => BookingStatus(
    bookingStatus: json["bookingStatus"],
    bookingStatusSetTime: DateTime.parse(json["bookingStatusSetTime"]),
  );

  Map<String, dynamic> toJson() => {
    "bookingStatus": bookingStatus,
    "bookingStatusSetTime": bookingStatusSetTime.toIso8601String(),
  };
}

class Distance {
  int distance;
  String unit;

  Distance({
    required this.distance,
    required this.unit,
  });

  factory Distance.fromJson(Map<String, dynamic> json) => Distance(
    distance: json["distance"],
    unit: json["unit"],
  );

  Map<String, dynamic> toJson() => {
    "distance": distance,
    "unit": unit,
  };
}

class Ation {
  double duration;
  String durationUnit;

  Ation({
    required this.duration,
    required this.durationUnit,
  });

  factory Ation.fromJson(Map<String, dynamic> json) => Ation(
    duration: json["duration"]?.toDouble(),
    durationUnit: json["durationUnit"],
  );

  Map<String, dynamic> toJson() => {
    "duration": duration,
    "durationUnit": durationUnit,
  };
}

class To {
  String isoCode;
  String citySkyScannerCode;
  String countryUri;
  LongLat longLat;
  String name;
  String uri;
  int utcOffsetHours;

  To({
    required this.isoCode,
    required this.citySkyScannerCode,
    required this.countryUri,
    required this.longLat,
    required this.name,
    required this.uri,
    required this.utcOffsetHours,
  });

  factory To.fromJson(Map<String, dynamic> json) => To(
    isoCode: json["ISOCode"],
    citySkyScannerCode: json["citySkyScannerCode"],
    countryUri: json["countryUri"],
    longLat: LongLat.fromJson(json["longLat"]),
    name: json["name"],
    uri: json["uri"],
    utcOffsetHours: json["utcOffsetHours"],
  );

  Map<String, dynamic> toJson() => {
    "ISOCode": isoCode,
    "citySkyScannerCode": citySkyScannerCode,
    "countryUri": countryUri,
    "longLat": longLat.toJson(),
    "name": name,
    "uri": uri,
    "utcOffsetHours": utcOffsetHours,
  };
}

class From {
  String isoCode;
  String citySkyScannerCode;
  String countryUri;
  LongLat longLat;
  String name;
  String uri;
  int utcOffsetHours;

  From({
    required this.isoCode,
    required this.citySkyScannerCode,
    required this.countryUri,
    required this.longLat,
    required this.name,
    required this.uri,
    required this.utcOffsetHours,
  });

  factory From.fromJson(Map<String, dynamic> json) => From(
    isoCode: json["ISOCode"],
    citySkyScannerCode: json["citySkyScannerCode"],
    countryUri: json["countryUri"],
    longLat: LongLat.fromJson(json["longLat"]),
    name: json["name"],
    uri: json["uri"],
    utcOffsetHours: json["utcOffsetHours"],
  );

  Map<String, dynamic> toJson() => {
    "ISOCode": isoCode,
    "citySkyScannerCode": citySkyScannerCode,
    "countryUri": countryUri,
    "longLat": longLat.toJson(),
    "name": name,
    "uri": uri,
    "utcOffsetHours": utcOffsetHours,
  };
}

class TransferParameter {
  TransferParameter();

  factory TransferParameter.fromJson(Map<String, dynamic> json) => TransferParameter(
  );

  Map<String, dynamic> toJson() => {
  };
}

class TransportImage {
  int height;
  int width;
  String photoFileUrl;
  String photoUrl;

  TransportImage({
    required this.height,
    required this.width,
    required this.photoFileUrl,
    required this.photoUrl,
  });

  factory TransportImage.fromJson(Map<String, dynamic> json) => TransportImage(
    height: json["height"],
    width: json["width"],
    photoFileUrl: json["photoFileURL"],
    photoUrl: json["photoURL"],
  );

  Map<String, dynamic> toJson() => {
    "height": height,
    "width": width,
    "photoFileURL": photoFileUrl,
    "photoURL": photoUrl,
  };
}

class VisitDuration {
  int duration;
  String durationUnit;

  VisitDuration({
    required this.duration,
    required this.durationUnit,
  });

  factory VisitDuration.fromJson(Map<String, dynamic> json) => VisitDuration(
    duration: json["duration"],
    durationUnit: json["durationUnit"],
  );

  Map<String, dynamic> toJson() => {
    "duration": duration,
    "durationUnit": durationUnit,
  };
}

class Transfer {
  String transferProvider;
  DateTime day;
  String cityUri;
  String transportType;
  DateTime pickupTime;
  DateTime arrivalTime;
  String notes;
  String id;
  int price;
  bool intercity;
  String title;
  List<TransferImage> images;
  bool force;

  Transfer({
    required this.transferProvider,
    required this.day,
    required this.cityUri,
    required this.transportType,
    required this.pickupTime,
    required this.arrivalTime,
    required this.notes,
    required this.id,
    required this.price,
    required this.intercity,
    required this.title,
    required this.images,
    required this.force,
  });

  factory Transfer.fromJson(Map<String, dynamic> json) => Transfer(
    transferProvider: json["transferProvider"],
    day: DateTime.parse(json["day"]),
    cityUri: json["cityUri"],
    transportType: json["transportType"],
    pickupTime: DateTime.parse(json["pickupTime"]),
    arrivalTime: DateTime.parse(json["arrivalTime"]),
    notes: json["notes"],
    id: json["id"],
    price: json["price"],
    intercity: json["intercity"],
    title: json["title"],
    images: List<TransferImage>.from(json["images"].map((x) => TransferImage.fromJson(x))),
    force: json["force"],
  );

  Map<String, dynamic> toJson() => {
    "transferProvider": transferProvider,
    "day": day.toIso8601String(),
    "cityUri": cityUri,
    "transportType": transportType,
    "pickupTime": pickupTime.toIso8601String(),
    "arrivalTime": arrivalTime.toIso8601String(),
    "notes": notes,
    "id": id,
    "price": price,
    "intercity": intercity,
    "title": title,
    "images": List<dynamic>.from(images.map((x) => x.toJson())),
    "force": force,
  };
}

class TransferImage {
  int height;
  int width;
  String photoFileUrl;

  TransferImage({
    required this.height,
    required this.width,
    required this.photoFileUrl,
  });

  factory TransferImage.fromJson(Map<String, dynamic> json) => TransferImage(
    height: json["height"],
    width: json["width"],
    photoFileUrl: json["photoFileURL"],
  );

  Map<String, dynamic> toJson() => {
    "height": height,
    "width": width,
    "photoFileURL": photoFileUrl,
  };
}

class ItineraryMetadata {
  DateTime startDate;
  DateTime endDate;
  DateTime planningPeriodStartDate;
  DateTime planningPeriodEndDate;
  DateTime estimatedPlanningPeriodStartDate;
  DateTime estimatedPlanningPeriodEndDate;
  int maxHoursPerDay;
  List<TripType> tripTypes;
  DateTime dayStartTime;
  String attractionSelectionPreference;
  String currency;
  int numberOfDays;
  int adults;
  int children;
  int infants;
  UserInfo userInfo;
  List<dynamic> eventCategories;
  int popularity;
  String name;
  String state;
  String budget;
  StartLocation startLocation;
  int modifiedTime;
  String creationMode;
  AppPermissions appPermissions;
  int hotelStarRating;
  bool deletePoeFlights;
  int version;
  bool roundTripTransitInfoExists;
  bool portOfEntryTransitInfoExists;
  List<AllUser> allUsers;
  String poeFlightProvider;
  bool multicity;
  String advanced;
  bool isTemplate;
  bool processed;
  PassengerInfo passengerInfo;
  Travellers travellers;
  List<dynamic> travelPassParameters;
  DealDetails dealDetails;
  TemplateSummary templateSummary;
  String itineraryId;
  String theme;
  List<dynamic> notes;
  bool portOfExitTransitInfoExists;
  List<ContentProvider> contentProviders;

  ItineraryMetadata({
    required this.startDate,
    required this.endDate,
    required this.planningPeriodStartDate,
    required this.planningPeriodEndDate,
    required this.estimatedPlanningPeriodStartDate,
    required this.estimatedPlanningPeriodEndDate,
    required this.maxHoursPerDay,
    required this.tripTypes,
    required this.dayStartTime,
    required this.attractionSelectionPreference,
    required this.currency,
    required this.numberOfDays,
    required this.adults,
    required this.children,
    required this.infants,
    required this.userInfo,
    required this.eventCategories,
    required this.popularity,
    required this.name,
    required this.state,
    required this.budget,
    required this.startLocation,
    required this.modifiedTime,
    required this.creationMode,
    required this.appPermissions,
    required this.hotelStarRating,
    required this.deletePoeFlights,
    required this.version,
    required this.roundTripTransitInfoExists,
    required this.portOfEntryTransitInfoExists,
    required this.allUsers,
    required this.poeFlightProvider,
    required this.multicity,
    required this.advanced,
    required this.isTemplate,
    required this.processed,
    required this.passengerInfo,
    required this.travellers,
    required this.travelPassParameters,
    required this.dealDetails,
    required this.templateSummary,
    required this.itineraryId,
    required this.theme,
    required this.notes,
    required this.portOfExitTransitInfoExists,
    required this.contentProviders,
  });

  factory ItineraryMetadata.fromJson(Map<String, dynamic> json) => ItineraryMetadata(
    startDate: DateTime.parse(json["startDate"]),
    endDate: DateTime.parse(json["endDate"]),
    planningPeriodStartDate: DateTime.parse(json["planningPeriodStartDate"]),
    planningPeriodEndDate: DateTime.parse(json["planningPeriodEndDate"]),
    estimatedPlanningPeriodStartDate: DateTime.parse(json["estimatedPlanningPeriodStartDate"]),
    estimatedPlanningPeriodEndDate: DateTime.parse(json["estimatedPlanningPeriodEndDate"]),
    maxHoursPerDay: json["maxHoursPerDay"],
    tripTypes: List<TripType>.from(json["tripTypes"].map((x) => TripType.fromJson(x))),
    dayStartTime: DateTime.parse(json["dayStartTime"]),
    attractionSelectionPreference: json["attractionSelectionPreference"],
    currency: json["currency"],
    numberOfDays: json["numberOfDays"],
    adults: json["adults"],
    children: json["children"],
    infants: json["infants"],
    userInfo: UserInfo.fromJson(json["userInfo"]),
    eventCategories: List<dynamic>.from(json["eventCategories"].map((x) => x)),
    popularity: json["popularity"],
    name: json["name"],
    state: json["state"],
    budget: json["budget"],
    startLocation: StartLocation.fromJson(json["startLocation"]),
    modifiedTime: json["modifiedTime"],
    creationMode: json["creationMode"],
    appPermissions: AppPermissions.fromJson(json["appPermissions"]),
    hotelStarRating: json["hotelStarRating"],
    deletePoeFlights: json["deletePoeFlights"],
    version: json["version"],
    roundTripTransitInfoExists: json["roundTripTransitInfoExists"],
    portOfEntryTransitInfoExists: json["portOfEntryTransitInfoExists"],
    allUsers: List<AllUser>.from(json["allUsers"].map((x) => AllUser.fromJson(x))),
    poeFlightProvider: json["poeFlightProvider"],
    multicity: json["multicity"],
    advanced: json["advanced"],
    isTemplate: json["isTemplate"],
    processed: json["processed"],
    passengerInfo: PassengerInfo.fromJson(json["passengerInfo"]),
    travellers: Travellers.fromJson(json["travellers"]),
    travelPassParameters: List<dynamic>.from(json["travelPassParameters"].map((x) => x)),
    dealDetails: DealDetails.fromJson(json["dealDetails"]),
    templateSummary: TemplateSummary.fromJson(json["templateSummary"]),
    itineraryId: json["itineraryId"],
    theme: json["theme"],
    notes: List<dynamic>.from(json["notes"].map((x) => x)),
    portOfExitTransitInfoExists: json["portOfExitTransitInfoExists"],
    contentProviders: List<ContentProvider>.from(json["contentProviders"].map((x) => ContentProvider.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "startDate": startDate.toIso8601String(),
    "endDate": endDate.toIso8601String(),
    "planningPeriodStartDate": planningPeriodStartDate.toIso8601String(),
    "planningPeriodEndDate": planningPeriodEndDate.toIso8601String(),
    "estimatedPlanningPeriodStartDate": estimatedPlanningPeriodStartDate.toIso8601String(),
    "estimatedPlanningPeriodEndDate": estimatedPlanningPeriodEndDate.toIso8601String(),
    "maxHoursPerDay": maxHoursPerDay,
    "tripTypes": List<dynamic>.from(tripTypes.map((x) => x.toJson())),
    "dayStartTime": dayStartTime.toIso8601String(),
    "attractionSelectionPreference": attractionSelectionPreference,
    "currency": currency,
    "numberOfDays": numberOfDays,
    "adults": adults,
    "children": children,
    "infants": infants,
    "userInfo": userInfo.toJson(),
    "eventCategories": List<dynamic>.from(eventCategories.map((x) => x)),
    "popularity": popularity,
    "name": name,
    "state": state,
    "budget": budget,
    "startLocation": startLocation.toJson(),
    "modifiedTime": modifiedTime,
    "creationMode": creationMode,
    "appPermissions": appPermissions.toJson(),
    "hotelStarRating": hotelStarRating,
    "deletePoeFlights": deletePoeFlights,
    "version": version,
    "roundTripTransitInfoExists": roundTripTransitInfoExists,
    "portOfEntryTransitInfoExists": portOfEntryTransitInfoExists,
    "allUsers": List<dynamic>.from(allUsers.map((x) => x.toJson())),
    "poeFlightProvider": poeFlightProvider,
    "multicity": multicity,
    "advanced": advanced,
    "isTemplate": isTemplate,
    "processed": processed,
    "passengerInfo": passengerInfo.toJson(),
    "travellers": travellers.toJson(),
    "travelPassParameters": List<dynamic>.from(travelPassParameters.map((x) => x)),
    "dealDetails": dealDetails.toJson(),
    "templateSummary": templateSummary.toJson(),
    "itineraryId": itineraryId,
    "theme": theme,
    "notes": List<dynamic>.from(notes.map((x) => x)),
    "portOfExitTransitInfoExists": portOfExitTransitInfoExists,
    "contentProviders": List<dynamic>.from(contentProviders.map((x) => x.toJson())),
  };
}

class AllUser {
  String currencyIsoCode;
  String emailId;
  String firstName;
  HomeLocation homeLocation;
  String lastName;
  String locale;
  String supportedCurrencyIsoCode;
  String userType;

  AllUser({
    required this.currencyIsoCode,
    required this.emailId,
    required this.firstName,
    required this.homeLocation,
    required this.lastName,
    required this.locale,
    required this.supportedCurrencyIsoCode,
    required this.userType,
  });

  factory AllUser.fromJson(Map<String, dynamic> json) => AllUser(
    currencyIsoCode: json["currencyISOCode"],
    emailId: json["emailId"],
    firstName: json["firstName"],
    homeLocation: HomeLocation.fromJson(json["homeLocation"]),
    lastName: json["lastName"],
    locale: json["locale"],
    supportedCurrencyIsoCode: json["supportedCurrencyISOCode"],
    userType: json["userType"],
  );

  Map<String, dynamic> toJson() => {
    "currencyISOCode": currencyIsoCode,
    "emailId": emailId,
    "firstName": firstName,
    "homeLocation": homeLocation.toJson(),
    "lastName": lastName,
    "locale": locale,
    "supportedCurrencyISOCode": supportedCurrencyIsoCode,
    "userType": userType,
  };
}

class HomeLocation {
  String isoCode;
  LongLat longLat;
  String mapApiName;
  String name;
  int utcOffsetHours;

  HomeLocation({
    required this.isoCode,
    required this.longLat,
    required this.mapApiName,
    required this.name,
    required this.utcOffsetHours,
  });

  factory HomeLocation.fromJson(Map<String, dynamic> json) => HomeLocation(
    isoCode: json["ISOCode"],
    longLat: LongLat.fromJson(json["longLat"]),
    mapApiName: json["mapApiName"],
    name: json["name"],
    utcOffsetHours: json["utcOffsetHours"],
  );

  Map<String, dynamic> toJson() => {
    "ISOCode": isoCode,
    "longLat": longLat.toJson(),
    "mapApiName": mapApiName,
    "name": name,
    "utcOffsetHours": utcOffsetHours,
  };
}

class AppPermissions {
  bool createItinerary;
  EditPermission editPermission;
  bool finalizeItinerary;
  PricePermission pricePermission;
  bool saveTemplate;
  bool seeAllItineraries;

  AppPermissions({
    required this.createItinerary,
    required this.editPermission,
    required this.finalizeItinerary,
    required this.pricePermission,
    required this.saveTemplate,
    required this.seeAllItineraries,
  });

  factory AppPermissions.fromJson(Map<String, dynamic> json) => AppPermissions(
    createItinerary: json["createItinerary"],
    editPermission: EditPermission.fromJson(json["editPermission"]),
    finalizeItinerary: json["finalizeItinerary"],
    pricePermission: PricePermission.fromJson(json["pricePermission"]),
    saveTemplate: json["saveTemplate"],
    seeAllItineraries: json["seeAllItineraries"],
  );

  Map<String, dynamic> toJson() => {
    "createItinerary": createItinerary,
    "editPermission": editPermission.toJson(),
    "finalizeItinerary": finalizeItinerary,
    "pricePermission": pricePermission.toJson(),
    "saveTemplate": saveTemplate,
    "seeAllItineraries": seeAllItineraries,
  };
}

class EditPermission {
  bool accomodation;
  bool city;
  bool interCityTransport;
  bool interCityTransportMode;
  bool intracityTransfer;
  bool providerChoice;
  bool tours;

  EditPermission({
    required this.accomodation,
    required this.city,
    required this.interCityTransport,
    required this.interCityTransportMode,
    required this.intracityTransfer,
    required this.providerChoice,
    required this.tours,
  });

  factory EditPermission.fromJson(Map<String, dynamic> json) => EditPermission(
    accomodation: json["accomodation"],
    city: json["city"],
    interCityTransport: json["interCityTransport"],
    interCityTransportMode: json["interCityTransportMode"],
    intracityTransfer: json["intracityTransfer"],
    providerChoice: json["providerChoice"],
    tours: json["tours"],
  );

  Map<String, dynamic> toJson() => {
    "accomodation": accomodation,
    "city": city,
    "interCityTransport": interCityTransport,
    "interCityTransportMode": interCityTransportMode,
    "intracityTransfer": intracityTransfer,
    "providerChoice": providerChoice,
    "tours": tours,
  };
}

class PricePermission {
  bool editItineraryMargin;
  bool editItineraryPrice;
  bool seeItineraryMargin;

  PricePermission({
    required this.editItineraryMargin,
    required this.editItineraryPrice,
    required this.seeItineraryMargin,
  });

  factory PricePermission.fromJson(Map<String, dynamic> json) => PricePermission(
    editItineraryMargin: json["editItineraryMargin"],
    editItineraryPrice: json["editItineraryPrice"],
    seeItineraryMargin: json["seeItineraryMargin"],
  );

  Map<String, dynamic> toJson() => {
    "editItineraryMargin": editItineraryMargin,
    "editItineraryPrice": editItineraryPrice,
    "seeItineraryMargin": seeItineraryMargin,
  };
}

class ContentProvider {
  String contentType;
  List<String> providers;

  ContentProvider({
    required this.contentType,
    required this.providers,
  });

  factory ContentProvider.fromJson(Map<String, dynamic> json) => ContentProvider(
    contentType: json["contentType"],
    providers: List<String>.from(json["providers"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "contentType": contentType,
    "providers": List<dynamic>.from(providers.map((x) => x)),
  };
}

class DealDetails {
  String contactName;
  DateTime creationDate;
  String dealId;
  String dealName;

  DealDetails({
    required this.contactName,
    required this.creationDate,
    required this.dealId,
    required this.dealName,
  });

  factory DealDetails.fromJson(Map<String, dynamic> json) => DealDetails(
    contactName: json["contactName"],
    creationDate: DateTime.parse(json["creationDate"]),
    dealId: json["dealId"],
    dealName: json["dealName"],
  );

  Map<String, dynamic> toJson() => {
    "contactName": contactName,
    "creationDate": creationDate.toIso8601String(),
    "dealId": dealId,
    "dealName": dealName,
  };
}

class PassengerInfo {
  RoomOccupancyDetails roomOccupancyDetails;
  List<dynamic> contentProviders;
  List<dynamic> propertyStarRatings;
  List<dynamic> propertyType;

  PassengerInfo({
    required this.roomOccupancyDetails,
    required this.contentProviders,
    required this.propertyStarRatings,
    required this.propertyType,
  });

  factory PassengerInfo.fromJson(Map<String, dynamic> json) => PassengerInfo(
    roomOccupancyDetails: RoomOccupancyDetails.fromJson(json["roomOccupancyDetails"]),
    contentProviders: List<dynamic>.from(json["contentProviders"].map((x) => x)),
    propertyStarRatings: List<dynamic>.from(json["propertyStarRatings"].map((x) => x)),
    propertyType: List<dynamic>.from(json["propertyType"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "roomOccupancyDetails": roomOccupancyDetails.toJson(),
    "contentProviders": List<dynamic>.from(contentProviders.map((x) => x)),
    "propertyStarRatings": List<dynamic>.from(propertyStarRatings.map((x) => x)),
    "propertyType": List<dynamic>.from(propertyType.map((x) => x)),
  };
}

class RoomOccupancyDetails {
  int numberOfGuests;
  int numberOfRooms;
  List<Occupancy> roomDetails;

  RoomOccupancyDetails({
    required this.numberOfGuests,
    required this.numberOfRooms,
    required this.roomDetails,
  });

  factory RoomOccupancyDetails.fromJson(Map<String, dynamic> json) => RoomOccupancyDetails(
    numberOfGuests: json["numberOfGuests"],
    numberOfRooms: json["numberOfRooms"],
    roomDetails: List<Occupancy>.from(json["roomDetails"].map((x) => Occupancy.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "numberOfGuests": numberOfGuests,
    "numberOfRooms": numberOfRooms,
    "roomDetails": List<dynamic>.from(roomDetails.map((x) => x.toJson())),
  };
}

class Occupancy {
  int adults;
  List<dynamic> children;

  Occupancy({
    required this.adults,
    required this.children,
  });

  factory Occupancy.fromJson(Map<String, dynamic> json) => Occupancy(
    adults: json["adults"],
    children: List<dynamic>.from(json["children"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "adults": adults,
    "children": List<dynamic>.from(children.map((x) => x)),
  };
}

class StartLocation {
  String isoCode;
  LongLat longLat;
  String name;
  int utcOffsetHours;
  ParentCityLocation parentCityLocation;
  String iataCode;

  StartLocation({
    required this.isoCode,
    required this.longLat,
    required this.name,
    required this.utcOffsetHours,
    required this.parentCityLocation,
    required this.iataCode,
  });

  factory StartLocation.fromJson(Map<String, dynamic> json) => StartLocation(
    isoCode: json["ISOCode"],
    longLat: LongLat.fromJson(json["longLat"]),
    name: json["name"],
    utcOffsetHours: json["utcOffsetHours"],
    parentCityLocation: ParentCityLocation.fromJson(json["parentCityLocation"]),
    iataCode: json["IATACode"],
  );

  Map<String, dynamic> toJson() => {
    "ISOCode": isoCode,
    "longLat": longLat.toJson(),
    "name": name,
    "utcOffsetHours": utcOffsetHours,
    "parentCityLocation": parentCityLocation.toJson(),
    "IATACode": iataCode,
  };
}

class ParentCityLocation {
  String citySkyScannerCode;
  LongLat longLat;
  String name;
  String uri;
  int utcOffsetHours;

  ParentCityLocation({
    required this.citySkyScannerCode,
    required this.longLat,
    required this.name,
    required this.uri,
    required this.utcOffsetHours,
  });

  factory ParentCityLocation.fromJson(Map<String, dynamic> json) => ParentCityLocation(
    citySkyScannerCode: json["citySkyScannerCode"],
    longLat: LongLat.fromJson(json["longLat"]),
    name: json["name"],
    uri: json["uri"],
    utcOffsetHours: json["utcOffsetHours"],
  );

  Map<String, dynamic> toJson() => {
    "citySkyScannerCode": citySkyScannerCode,
    "longLat": longLat.toJson(),
    "name": name,
    "uri": uri,
    "utcOffsetHours": utcOffsetHours,
  };
}

class TemplateSummary {
  List<dynamic> entry;

  TemplateSummary({
    required this.entry,
  });

  factory TemplateSummary.fromJson(Map<String, dynamic> json) => TemplateSummary(
    entry: List<dynamic>.from(json["entry"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "entry": List<dynamic>.from(entry.map((x) => x)),
  };
}

class Travellers {
  List<Adult> adults;
  List<dynamic> childs;
  List<dynamic> infants;

  Travellers({
    required this.adults,
    required this.childs,
    required this.infants,
  });

  factory Travellers.fromJson(Map<String, dynamic> json) => Travellers(
    adults: List<Adult>.from(json["adults"].map((x) => Adult.fromJson(x))),
    childs: List<dynamic>.from(json["childs"].map((x) => x)),
    infants: List<dynamic>.from(json["infants"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "adults": List<dynamic>.from(adults.map((x) => x.toJson())),
    "childs": List<dynamic>.from(childs.map((x) => x)),
    "infants": List<dynamic>.from(infants.map((x) => x)),
  };
}

class Adult {
  int age;

  Adult({
    required this.age,
  });

  factory Adult.fromJson(Map<String, dynamic> json) => Adult(
    age: json["age"],
  );

  Map<String, dynamic> toJson() => {
    "age": age,
  };
}

class TripType {
  String typeUri;

  TripType({
    required this.typeUri,
  });

  factory TripType.fromJson(Map<String, dynamic> json) => TripType(
    typeUri: json["typeUri"],
  );

  Map<String, dynamic> toJson() => {
    "typeUri": typeUri,
  };
}

class UserInfo {
  AllUser userMetadata;

  UserInfo({
    required this.userMetadata,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
    userMetadata: AllUser.fromJson(json["userMetadata"]),
  );

  Map<String, dynamic> toJson() => {
    "userMetadata": userMetadata.toJson(),
  };
}

class NtdsModified {
  String name;
  String uri;
  int utcOffsetHours;
  VisitDuration visitDuration;
  List<PlanningInfo> planningInfo;
  String visitStatus;
  List<dynamic> tripTypes;
  int numberOfAttractions;
  int numberOfEvents;
  int hotelMinStarRating;

  NtdsModified({
    required this.name,
    required this.uri,
    required this.utcOffsetHours,
    required this.visitDuration,
    required this.planningInfo,
    required this.visitStatus,
    required this.tripTypes,
    required this.numberOfAttractions,
    required this.numberOfEvents,
    required this.hotelMinStarRating,
  });

  factory NtdsModified.fromJson(Map<String, dynamic> json) => NtdsModified(
    name: json["name"],
    uri: json["uri"],
    utcOffsetHours: json["utcOffsetHours"],
    visitDuration: VisitDuration.fromJson(json["visitDuration"]),
    planningInfo: List<PlanningInfo>.from(json["planningInfo"].map((x) => PlanningInfo.fromJson(x))),
    visitStatus: json["visitStatus"],
    tripTypes: List<dynamic>.from(json["tripTypes"].map((x) => x)),
    numberOfAttractions: json["numberOfAttractions"],
    numberOfEvents: json["numberOfEvents"],
    hotelMinStarRating: json["hotelMinStarRating"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "uri": uri,
    "utcOffsetHours": utcOffsetHours,
    "visitDuration": visitDuration.toJson(),
    "planningInfo": List<dynamic>.from(planningInfo.map((x) => x.toJson())),
    "visitStatus": visitStatus,
    "tripTypes": List<dynamic>.from(tripTypes.map((x) => x)),
    "numberOfAttractions": numberOfAttractions,
    "numberOfEvents": numberOfEvents,
    "hotelMinStarRating": hotelMinStarRating,
  };
}

class PortOfEntry {
  String isoCode;
  String citySkyScannerCode;
  String countryName;
  String countryUri;
  String expediaAirportIds;
  String expediaMultiAirportIds;
  LongLat longLat;
  String name;
  String timeZoneRegionName;
  String trawexAirportIds;
  String trawexMultiAirportIds;
  String uri;
  int utcOffsetHours;
  TransitDetailsToNextDestination transitDetailsToNextDestination;
  Ation transitTimeToNextLocation;
  bool colocated;

  PortOfEntry({
    required this.isoCode,
    required this.citySkyScannerCode,
    required this.countryName,
    required this.countryUri,
    required this.expediaAirportIds,
    required this.expediaMultiAirportIds,
    required this.longLat,
    required this.name,
    required this.timeZoneRegionName,
    required this.trawexAirportIds,
    required this.trawexMultiAirportIds,
    required this.uri,
    required this.utcOffsetHours,
    required this.transitDetailsToNextDestination,
    required this.transitTimeToNextLocation,
    required this.colocated,
  });

  factory PortOfEntry.fromJson(Map<String, dynamic> json) => PortOfEntry(
    isoCode: json["ISOCode"],
    citySkyScannerCode: json["citySkyScannerCode"],
    countryName: json["countryName"],
    countryUri: json["countryUri"],
    expediaAirportIds: json["expediaAirportIds"],
    expediaMultiAirportIds: json["expediaMultiAirportIds"],
    longLat: LongLat.fromJson(json["longLat"]),
    name: json["name"],
    timeZoneRegionName: json["timeZoneRegionName"],
    trawexAirportIds: json["trawexAirportIds"],
    trawexMultiAirportIds: json["trawexMultiAirportIds"],
    uri: json["uri"],
    utcOffsetHours: json["utcOffsetHours"],
    transitDetailsToNextDestination: TransitDetailsToNextDestination.fromJson(json["transitDetailsToNextDestination"]),
    transitTimeToNextLocation: Ation.fromJson(json["transitTimeToNextLocation"]),
    colocated: json["colocated"],
  );

  Map<String, dynamic> toJson() => {
    "ISOCode": isoCode,
    "citySkyScannerCode": citySkyScannerCode,
    "countryName": countryName,
    "countryUri": countryUri,
    "expediaAirportIds": expediaAirportIds,
    "expediaMultiAirportIds": expediaMultiAirportIds,
    "longLat": longLat.toJson(),
    "name": name,
    "timeZoneRegionName": timeZoneRegionName,
    "trawexAirportIds": trawexAirportIds,
    "trawexMultiAirportIds": trawexMultiAirportIds,
    "uri": uri,
    "utcOffsetHours": utcOffsetHours,
    "transitDetailsToNextDestination": transitDetailsToNextDestination.toJson(),
    "transitTimeToNextLocation": transitTimeToNextLocation.toJson(),
    "colocated": colocated,
  };
}

class TransitDetailsToNextDestination {
  TransitDetailsToNextDestinationSelectedMode selectedMode;

  TransitDetailsToNextDestination({
    required this.selectedMode,
  });

  factory TransitDetailsToNextDestination.fromJson(Map<String, dynamic> json) => TransitDetailsToNextDestination(
    selectedMode: TransitDetailsToNextDestinationSelectedMode.fromJson(json["selectedMode"]),
  );

  Map<String, dynamic> toJson() => {
    "selectedMode": selectedMode.toJson(),
  };
}

class TransitDetailsToNextDestinationSelectedMode {
  String type;
  Distance distance;
  Ation duration;
  DateTime departureTime;
  DateTime arrivalTime;
  String transportType;
  From from;
  To to;
  BookingStatus bookingStatus;
  DateTime pickupTime;
  DateTime dropOffTime;
  String serviceResourceType;
  String notes;
  TransportImage transportImage;
  TransferParameter transferParameter;
  bool isManual;
  String sipp;
  bool airConditioning;
  int numberOfBags;
  String carClass;
  int doors;
  bool mandatoryChauffeur;
  bool manual;
  int priceAllDays;
  String sippCode;
  String vehicle;
  String websiteName;
  int capacity;

  TransitDetailsToNextDestinationSelectedMode({
    required this.type,
    required this.distance,
    required this.duration,
    required this.departureTime,
    required this.arrivalTime,
    required this.transportType,
    required this.from,
    required this.to,
    required this.bookingStatus,
    required this.pickupTime,
    required this.dropOffTime,
    required this.serviceResourceType,
    required this.notes,
    required this.transportImage,
    required this.transferParameter,
    required this.isManual,
    required this.sipp,
    required this.airConditioning,
    required this.numberOfBags,
    required this.carClass,
    required this.doors,
    required this.mandatoryChauffeur,
    required this.manual,
    required this.priceAllDays,
    required this.sippCode,
    required this.vehicle,
    required this.websiteName,
    required this.capacity,
  });

  factory TransitDetailsToNextDestinationSelectedMode.fromJson(Map<String, dynamic> json) => TransitDetailsToNextDestinationSelectedMode(
    type: json["type"],
    distance: Distance.fromJson(json["distance"]),
    duration: Ation.fromJson(json["duration"]),
    departureTime: DateTime.parse(json["departureTime"]),
    arrivalTime: DateTime.parse(json["arrivalTime"]),
    transportType: json["transportType"],
    from: From.fromJson(json["from"]),
    to: To.fromJson(json["to"]),
    bookingStatus: BookingStatus.fromJson(json["bookingStatus"]),
    pickupTime: DateTime.parse(json["pickupTime"]),
    dropOffTime: DateTime.parse(json["dropOffTime"]),
    serviceResourceType: json["serviceResourceType"],
    notes: json["notes"],
    transportImage: TransportImage.fromJson(json["transportImage"]),
    transferParameter: TransferParameter.fromJson(json["transferParameter"]),
    isManual: json["isManual"],
    sipp: json["sipp"],
    airConditioning: json["airConditioning"],
    numberOfBags: json["numberOfBags"],
    carClass: json["carClass"],
    doors: json["doors"],
    mandatoryChauffeur: json["mandatoryChauffeur"],
    manual: json["manual"],
    priceAllDays: json["priceAllDays"],
    sippCode: json["SIPP_Code"],
    vehicle: json["vehicle"],
    websiteName: json["websiteName"],
    capacity: json["capacity"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "distance": distance.toJson(),
    "duration": duration.toJson(),
    "departureTime": departureTime.toIso8601String(),
    "arrivalTime": arrivalTime.toIso8601String(),
    "transportType": transportType,
    "from": from.toJson(),
    "to": to.toJson(),
    "bookingStatus": bookingStatus.toJson(),
    "pickupTime": pickupTime.toIso8601String(),
    "dropOffTime": dropOffTime.toIso8601String(),
    "serviceResourceType": serviceResourceType,
    "notes": notes,
    "transportImage": transportImage.toJson(),
    "transferParameter": transferParameter.toJson(),
    "isManual": isManual,
    "sipp": sipp,
    "airConditioning": airConditioning,
    "numberOfBags": numberOfBags,
    "carClass": carClass,
    "doors": doors,
    "mandatoryChauffeur": mandatoryChauffeur,
    "manual": manual,
    "priceAllDays": priceAllDays,
    "SIPP_Code": sippCode,
    "vehicle": vehicle,
    "websiteName": websiteName,
    "capacity": capacity,
  };
}

class PortOfExit {
  String isoCode;
  String citySkyScannerCode;
  String countryName;
  String countryUri;
  String expediaAirportIds;
  String expediaMultiAirportIds;
  LongLat longLat;
  String name;
  String timeZoneRegionName;
  String trawexAirportIds;
  String trawexMultiAirportIds;
  String uri;
  int utcOffsetHours;
  bool colocated;

  PortOfExit({
    required this.isoCode,
    required this.citySkyScannerCode,
    required this.countryName,
    required this.countryUri,
    required this.expediaAirportIds,
    required this.expediaMultiAirportIds,
    required this.longLat,
    required this.name,
    required this.timeZoneRegionName,
    required this.trawexAirportIds,
    required this.trawexMultiAirportIds,
    required this.uri,
    required this.utcOffsetHours,
    required this.colocated,
  });

  factory PortOfExit.fromJson(Map<String, dynamic> json) => PortOfExit(
    isoCode: json["ISOCode"],
    citySkyScannerCode: json["citySkyScannerCode"],
    countryName: json["countryName"],
    countryUri: json["countryUri"],
    expediaAirportIds: json["expediaAirportIds"],
    expediaMultiAirportIds: json["expediaMultiAirportIds"],
    longLat: LongLat.fromJson(json["longLat"]),
    name: json["name"],
    timeZoneRegionName: json["timeZoneRegionName"],
    trawexAirportIds: json["trawexAirportIds"],
    trawexMultiAirportIds: json["trawexMultiAirportIds"],
    uri: json["uri"],
    utcOffsetHours: json["utcOffsetHours"],
    colocated: json["colocated"],
  );

  Map<String, dynamic> toJson() => {
    "ISOCode": isoCode,
    "citySkyScannerCode": citySkyScannerCode,
    "countryName": countryName,
    "countryUri": countryUri,
    "expediaAirportIds": expediaAirportIds,
    "expediaMultiAirportIds": expediaMultiAirportIds,
    "longLat": longLat.toJson(),
    "name": name,
    "timeZoneRegionName": timeZoneRegionName,
    "trawexAirportIds": trawexAirportIds,
    "trawexMultiAirportIds": trawexMultiAirportIds,
    "uri": uri,
    "utcOffsetHours": utcOffsetHours,
    "colocated": colocated,
  };
}

class PricingSummary {
  Price finalPrice;
  Price flightPrice;
  ItneraryMargin itneraryMargin;
  List<ItneraryMargin> lineItems;
  List<RoomwisePricing> roomwisePricing;

  PricingSummary({
    required this.finalPrice,
    required this.flightPrice,
    required this.itneraryMargin,
    required this.lineItems,
    required this.roomwisePricing,
  });

  factory PricingSummary.fromJson(Map<String, dynamic> json) => PricingSummary(
    finalPrice: Price.fromJson(json["finalPrice"]),
    flightPrice: Price.fromJson(json["flightPrice"]),
    itneraryMargin: ItneraryMargin.fromJson(json["itneraryMargin"]),
    lineItems: List<ItneraryMargin>.from(json["lineItems"].map((x) => ItneraryMargin.fromJson(x))),
    roomwisePricing: List<RoomwisePricing>.from(json["roomwisePricing"].map((x) => RoomwisePricing.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "finalPrice": finalPrice.toJson(),
    "flightPrice": flightPrice.toJson(),
    "itneraryMargin": itneraryMargin.toJson(),
    "lineItems": List<dynamic>.from(lineItems.map((x) => x.toJson())),
    "roomwisePricing": List<dynamic>.from(roomwisePricing.map((x) => x.toJson())),
  };
}

class Price {
  bool addMargin;
  String currency;
  bool editable;
  String lineItemType;
  String name;
  int netValue;
  bool removable;
  int retailValue;
  int value;
  String valueType;
  String visibility;

  Price({
    required this.addMargin,
    required this.currency,
    required this.editable,
    required this.lineItemType,
    required this.name,
    required this.netValue,
    required this.removable,
    required this.retailValue,
    required this.value,
    required this.valueType,
    required this.visibility,
  });

  factory Price.fromJson(Map<String, dynamic> json) => Price(
    addMargin: json["addMargin"],
    currency: json["currency"],
    editable: json["editable"],
    lineItemType: json["lineItemType"],
    name: json["name"],
    netValue: json["netValue"],
    removable: json["removable"],
    retailValue: json["retailValue"],
    value: json["value"],
    valueType: json["valueType"],
    visibility: json["visibility"],
  );

  Map<String, dynamic> toJson() => {
    "addMargin": addMargin,
    "currency": currency,
    "editable": editable,
    "lineItemType": lineItemType,
    "name": name,
    "netValue": netValue,
    "removable": removable,
    "retailValue": retailValue,
    "value": value,
    "valueType": valueType,
    "visibility": visibility,
  };
}

class ItneraryMargin {
  bool addMargin;
  bool editable;
  String id;
  String lineItemType;
  String name;
  int netValue;
  bool removable;
  int retailValue;
  int value;
  String valueType;
  String visibility;

  ItneraryMargin({
    required this.addMargin,
    required this.editable,
    required this.id,
    required this.lineItemType,
    required this.name,
    required this.netValue,
    required this.removable,
    required this.retailValue,
    required this.value,
    required this.valueType,
    required this.visibility,
  });

  factory ItneraryMargin.fromJson(Map<String, dynamic> json) => ItneraryMargin(
    addMargin: json["addMargin"],
    editable: json["editable"],
    id: json["id"],
    lineItemType: json["lineItemType"],
    name: json["name"],
    netValue: json["netValue"],
    removable: json["removable"],
    retailValue: json["retailValue"],
    value: json["value"],
    valueType: json["valueType"],
    visibility: json["visibility"],
  );

  Map<String, dynamic> toJson() => {
    "addMargin": addMargin,
    "editable": editable,
    "id": id,
    "lineItemType": lineItemType,
    "name": name,
    "netValue": netValue,
    "removable": removable,
    "retailValue": retailValue,
    "value": value,
    "valueType": valueType,
    "visibility": visibility,
  };
}

class RoomwisePricing {
  Occupancy occupancy;
  int totalCost;

  RoomwisePricing({
    required this.occupancy,
    required this.totalCost,
  });

  factory RoomwisePricing.fromJson(Map<String, dynamic> json) => RoomwisePricing(
    occupancy: Occupancy.fromJson(json["occupancy"]),
    totalCost: json["totalCost"],
  );

  Map<String, dynamic> toJson() => {
    "occupancy": occupancy.toJson(),
    "totalCost": totalCost,
  };
}
