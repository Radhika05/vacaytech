import 'package:intl/intl.dart';

import '../AlternateFlightModel.dart';
import 'alternate_transfer.dart';
import 'alternative_hotel.dart';

class DaysPlan {
  final DateTime? day;
  final double? hoursPlanned;
  final List<PartDaysPlanned> partDaysPlanned;

  DaysPlan({
    this.day,
    this.hoursPlanned,
    required this.partDaysPlanned,
  });

  factory DaysPlan.fromJson(Map<String, dynamic> json) {
    return DaysPlan(
      day: json['day'] != null ? DateTime.parse(json['day']) : null,
      hoursPlanned: (json['hoursPlanned'] as num?)?.toDouble(),
      partDaysPlanned: (json['partDaysPlanned'] as List? ?? [])
          .map((e) => PartDaysPlanned.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "day": day?.toIso8601String(),
    "hoursPlanned": hoursPlanned,
    "partDaysPlanned": partDaysPlanned.map((e) => e.toJson()).toList(),
  };
}
class PartDaysPlanned {
  final double? hoursPlanned;
  final Destination? destination;
  final List<Attraction> attractions;
  final Hotel? hotel;
  final List<AlternativeHotel> alternativeHotels;
  final List<TransferModel> transfers;
  final List<AlternateTransfer> alternateTransfers;

  PartDaysPlanned({
    this.hoursPlanned,
    this.destination,
    required this.attractions,
    this.hotel,
    required this.alternativeHotels,
    required this.transfers,
    required this.alternateTransfers,
  });

  factory PartDaysPlanned.fromJson(Map<String, dynamic> json) {
    return PartDaysPlanned(
      hoursPlanned: (json["hoursPlanned"] as num?)?.toDouble(),
      destination: json["destination"] != null
          ? Destination.fromJson(json["destination"])
          : null,
      attractions: (json["attractions"] as List? ?? [])
          .map((e) => Attraction.fromJson(e))
          .toList(),
      hotel: json["hotel"] != null ? Hotel.fromJson(json["hotel"]) : null,
      alternativeHotels: (json["alternativeHotels"] as List? ?? [])
          .map((e) => AlternativeHotel.fromJson(e))
          .toList(),
      transfers: (json["transfers"] as List? ?? [])
          .map((e) => TransferModel.fromJson(e))
          .toList(),
      alternateTransfers: (json["alternateTransfers"] as List? ?? [])
          .map((e) => AlternateTransfer.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "hoursPlanned": hoursPlanned,
    "destination": destination?.toJson(),
    "attractions": attractions.map((e) => e.toJson()).toList(),
    "hotel": hotel?.toJson(),
    "alternativeHotels": alternativeHotels.map((e) => e.toJson()).toList(),
    "transfers": transfers.map((e) => e.toJson()).toList(),
    "alternateTransfers":
    alternateTransfers.map((e) => e.toJson()).toList(),
  };
}
class Destination {
  final String? name;
  final VisitPeriod? visitPeriod;
  final VisitDuration? visitDuration;
  final LocationPoint? longLat;

  Destination({
    this.name,
    this.visitPeriod,
    this.visitDuration,
    this.longLat,
  });

  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      name: json["name"],
      visitPeriod: json["visitPeriod"] != null
          ? VisitPeriod.fromJson(json["visitPeriod"])
          : null,
      visitDuration: json["visitDuration"] != null
          ? VisitDuration.fromJson(json["visitDuration"])
          : null,
      longLat: json["longLat"] != null
          ? LocationPoint.fromJson(json["longLat"])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "visitPeriod": visitPeriod?.toJson(),
    "visitDuration": visitDuration?.toJson(),
    "longLat": longLat?.toJson(),
  };
}
class RoomType {
  final bool? available;
  final String? description;

  RoomType({
    this.available,
    this.description,
  });

  factory RoomType.fromJson(Map<String, dynamic> json) {
    return RoomType(
      available: json['available'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() => {
    "available": available,
    "description": description,
  };
}
class ValueAddition {
  final String? description;

  ValueAddition({this.description});

  factory ValueAddition.fromJson(Map<String, dynamic> json) {
    return ValueAddition(
      description: json["description"],
    );
  }

  Map<String, dynamic> toJson() => {
    "description": description,
  };
}

class VisitPeriod {
  final DateTime? startDate;
  final DateTime? endDate;

  final int? numberOfNights;

  VisitPeriod({
    this.startDate,
    this.endDate,
    this.numberOfNights,
  });

  factory VisitPeriod.fromJson(Map<String, dynamic> json) {
    return VisitPeriod(
      startDate: json["startDate"] != null
          ? DateTime.parse(json["startDate"])
          : null,
      endDate:
      json["endDate"] != null ? DateTime.parse(json["endDate"]) : null,
      numberOfNights: json["numberOfNights"],

    );
  }

  Map<String, dynamic> toJson() => {
    "startDate": startDate?.toIso8601String(),
    "endDate": endDate?.toIso8601String(),

    "numberOfNights": numberOfNights,
  };
}
class VisitDuration {
  final double? duration;
  final String? durationUnit;

  VisitDuration({
    this.duration,
    this.durationUnit,
  });

  factory VisitDuration.fromJson(Map<String, dynamic> json) {
    return VisitDuration(
      duration: (json["duration"] as num?)?.toDouble(),
      durationUnit: json["durationUnit"],
    );
  }

  Map<String, dynamic> toJson() => {
    "duration": duration,
    "durationUnit": durationUnit,
  };
}

class Attraction {
  final String? name;
  final LocationPoint? longLat;
  final VisitPeriod? visitPeriod;
  final String? shortDescription;
  final List<ImageModel> images;

  Attraction({
    this.name,
    this.longLat,
    this.visitPeriod,
    this.shortDescription,
    required this.images,
  });

  factory Attraction.fromJson(Map<String, dynamic> json) {
    return Attraction(
      name: json["name"],
      longLat:
      json["longLat"] != null ? LocationPoint.fromJson(json["longLat"]) : null,
      visitPeriod: json["visitPeriod"] != null
          ? VisitPeriod.fromJson(json["visitPeriod"])
          : null,
      shortDescription: json["shortDescription"],
      images: (json["images"] as List? ?? [])
          .map((e) => ImageModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "longLat": longLat?.toJson(),
    "visitPeriod": visitPeriod?.toJson(),
    "shortDescription": shortDescription,
    "images": images.map((e) => e.toJson()).toList(),
  };
}
class ImageModel {
  final int? height;
  final int? width;
  final String? photoFileURL;
  final String? photoURL;

  ImageModel({
    this.height,
    this.width,
    this.photoFileURL,
    this.photoURL,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      height: json["height"],
      width: json["width"],
      photoFileURL: json["photoFileURL"],
      photoURL: json["photoURL"],
    );
  }

  Map<String, dynamic> toJson() => {
    "height": height,
    "width": width,
    "photoFileURL": photoFileURL,
    "photoURL": photoURL,
  };
}

class Hotel {
  final String? name;
  final String? shortDescription;
  final Pricing? pricing;
  final BookingStatus? bookingStatus;
  final Address? address;
  final List<HotelImage> images;

  Hotel({
    this.name,
    this.shortDescription,
    this.pricing,
    this.bookingStatus,
    this.address,
    this.images = const [],
  });

  factory Hotel.fromJson(Map<String, dynamic> json) {
    return Hotel(
      name: json["name"],
      shortDescription: json["shortDescription"],
      pricing: json["pricing"] != null ? Pricing.fromJson(json["pricing"]) : null,
      bookingStatus: json["bookingStatus"] != null
          ? BookingStatus.fromJson(json["bookingStatus"])
          : null,

      // NEW
      address: json["address"] != null ? Address.fromJson(json["address"]) : null,
      images: (json["images"] as List? ?? [])
          .map((e) => HotelImage.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "name": name,
    "shortDescription": shortDescription,
    "pricing": pricing?.toJson(),
    "bookingStatus": bookingStatus?.toJson(),
    "address": address?.toJson(),
    "images": images.map((e) => e.toJson()).toList(),
  };
}
class HotelImage {
  final String? photoFileURL;
  final int? height;
  final int? width;
  final String? photoTitle;

  HotelImage({
    this.photoFileURL,
    this.height,
    this.width,
    this.photoTitle,
  });

  factory HotelImage.fromJson(Map<String, dynamic> json) {
    return HotelImage(
      photoFileURL: json["photoFileURL"],
      height: json["height"],
      width: json["width"],
      photoTitle: json["photoTitle"],
    );
  }

  Map<String, dynamic> toJson() => {
    "photoFileURL": photoFileURL,
    "height": height,
    "width": width,
    "photoTitle": photoTitle,
  };
}

class Pricing {
  final double? totalCost;
  final String? currency;

  Pricing({this.totalCost, this.currency});

  factory Pricing.fromJson(Map<String, dynamic> json) {
    return Pricing(
      totalCost: (json["totalCost"] as num?)?.toDouble(),
      currency: json["currency"],
    );
  }

  Map<String, dynamic> toJson() => {
    "totalCost": totalCost,
    "currency": currency,
  };
}
class BookingStatus {
  final String? bookingStatus;

  BookingStatus({this.bookingStatus});

  factory BookingStatus.fromJson(Map<String, dynamic> json) {
    return BookingStatus(
      bookingStatus: json["bookingStatus"],
    );
  }

  Map<String, dynamic> toJson() => {"bookingStatus": bookingStatus};
}
class TransferModel {
  final String? from;
  final String? to;
  final String? transportType;
  final double? price;

  TransferModel({
    this.from,
    this.to,
    this.transportType,
    this.price,
  });

  factory TransferModel.fromJson(Map<String, dynamic> json) {
    return TransferModel(
      from: json["from"],
      to: json["myto"],
      transportType: json["transportType"],
      price: (json["price"] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    "from": from,
    "to": to,
    "transportType": transportType,
    "price": price,
  };
}
class Address {
  final String? city;
  final String? countryCode;
  final String? postalAddress;

  Address({this.city, this.countryCode, this.postalAddress});

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    city: json['city'],
    countryCode: json['countryCode'],
    postalAddress: json['postalAddress'],
  );

  Map<String, dynamic> toJson() => {
    'city': city,
    'countryCode': countryCode,
    'postalAddress': postalAddress,
  };
}
class Distance {
  final double? distance;
  final String? unit;
  final double? value;

  Distance({this.distance, this.unit, this.value});

  factory Distance.fromJson(Map<String, dynamic> json) => Distance(
    distance: (json['distance'] as num?)?.toDouble(),
    unit: json['unit'],
    value: (json['value'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'distance': distance,
    'unit': unit,
    'value': value,
  };
}
