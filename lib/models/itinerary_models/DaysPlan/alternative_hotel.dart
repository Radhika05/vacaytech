import 'package:flutter/foundation.dart';
import '../AlternateFlightModel.dart';
import 'DaysPlan.dart';

class AlternativeHotel {
  final Address? address;
  final LocationPoint? longLat;
  final String? name;
  final String? primaryUri;
  final String? serviceResourceType;
  final String? shortDescription;
  final String? uri;
  final double? utcOffsetHours;
  final int? category;
  final String? hotelStarRating;
  final String? availibilityDescription;
  final String? providerRating;
  final String? locationDescription;
  final String? id;
  final int? numberOfRooms;
  final int? numberOfFloors;
  final DateTime? checkinTime;
  final DateTime? checkoutTime;
  final String? deepLink;
  final Pricing? pricing;
  final BookingStatus? bookingStatus;
  final RoomType? roomType;
  final List<ValueAddition> valueAdditions;
  final DistanceFromCenter? distanceFromCenter;
  final bool? preferred;
  final int? numberOfNights;
  final bool? hasDetails;
  final bool? freeCancellation;
  final DateTime? freeCancellationEndDateTime;
  final String? provider;
  final DateTime? defaultCheckoutTime;
  final List<ImageModel> images;
  final String? thumbnail;

  AlternativeHotel({
    this.address,
    this.longLat,
    this.name,
    this.primaryUri,
    this.serviceResourceType,
    this.shortDescription,
    this.uri,
    this.utcOffsetHours,
    this.category,
    this.hotelStarRating,
    this.availibilityDescription,
    this.providerRating,
    this.locationDescription,
    this.id,
    this.numberOfRooms,
    this.numberOfFloors,
    this.checkinTime,
    this.checkoutTime,
    this.deepLink,
    this.pricing,
    this.bookingStatus,
    this.roomType,
    this.valueAdditions = const [],
    this.distanceFromCenter,
    this.preferred,
    this.numberOfNights,
    this.hasDetails,
    this.freeCancellation,
    this.freeCancellationEndDateTime,
    this.provider,
    this.defaultCheckoutTime,
    this.images = const [],
    this.thumbnail,
  });

  factory AlternativeHotel.fromJson(Map<String, dynamic> json) {
    return AlternativeHotel(
      address: json['address'] != null ? Address.fromJson(json['address']) : null,
      longLat: json['longLat'] != null ? LocationPoint.fromJson(json['longLat']) : null,
      name: json['name'],
      primaryUri: json['primaryUri'],
      serviceResourceType: json['serviceResourceType'],
      shortDescription: json['shortDescription'],
      uri: json['uri'],
      utcOffsetHours: (json['utcOffsetHours'] as num?)?.toDouble(),
      category: json['category'],
      hotelStarRating: json['hotelStarRating'],
      availibilityDescription: json['availibilityDescription'],
      providerRating: json['providerRating'],
      locationDescription: json['locationDescription'],
      id: json['id'],
      numberOfRooms: json['numberOfRooms'],
      numberOfFloors: json['numberOfFloors'],
      checkinTime: json['checkinTime'] != null ? DateTime.parse(json['checkinTime']) : null,
      checkoutTime: json['checkoutTime'] != null ? DateTime.parse(json['checkoutTime']) : null,
      deepLink: json['deepLink'],
      pricing: json['pricing'] != null ? Pricing.fromJson(json['pricing']) : null,
      bookingStatus: json['bookingStatus'] != null ? BookingStatus.fromJson(json['bookingStatus']) : null,
      roomType: json['roomType'] != null ? RoomType.fromJson(json['roomType']) : null,
      valueAdditions: (json['valueAdditions'] as List? ?? []).map((e) => ValueAddition.fromJson(e)).toList(),
      distanceFromCenter: json['distanceFromCenter'] != null ? DistanceFromCenter.fromJson(json['distanceFromCenter']) : null,
      preferred: json['preferred'],
      numberOfNights: json['numberOfNights'],
      hasDetails: json['hasDetails'],
      freeCancellation: json['freeCancellation'],
      freeCancellationEndDateTime: json['freeCancellationEndDateTime'] != null ? DateTime.parse(json['freeCancellationEndDateTime']) : null,
      provider: json['provider'],
      defaultCheckoutTime: json['defaultCheckoutTime'] != null ? DateTime.parse(json['defaultCheckoutTime']) : null,
      images: (json['images'] as List? ?? []).map((e) => ImageModel.fromJson(e)).toList(),
      thumbnail: json['thumbnail'],
    );
  }

  Map<String, dynamic> toJson() => {
    'address': address?.toJson(),
    'longLat': longLat?.toJson(),
    'name': name,
    'primaryUri': primaryUri,
    'serviceResourceType': serviceResourceType,
    'shortDescription': shortDescription,
    'uri': uri,
    'utcOffsetHours': utcOffsetHours,
    'category': category,
    'hotelStarRating': hotelStarRating,
    'availibilityDescription': availibilityDescription,
    'providerRating': providerRating,
    'locationDescription': locationDescription,
    'id': id,
    'numberOfRooms': numberOfRooms,
    'numberOfFloors': numberOfFloors,
    'checkinTime': checkinTime?.toIso8601String(),
    'checkoutTime': checkoutTime?.toIso8601String(),
    'deepLink': deepLink,
    'pricing': pricing?.toJson(),
    'bookingStatus': bookingStatus?.toJson(),
    'roomType': roomType?.toJson(),
    'valueAdditions': valueAdditions.map((e) => e.toJson()).toList(),
    'distanceFromCenter': distanceFromCenter?.toJson(),
    'preferred': preferred,
    'numberOfNights': numberOfNights,
    'hasDetails': hasDetails,
    'freeCancellation': freeCancellation,
    'freeCancellationEndDateTime': freeCancellationEndDateTime?.toIso8601String(),
    'provider': provider,
    'defaultCheckoutTime': defaultCheckoutTime?.toIso8601String(),
    'images': images.map((e) => e.toJson()).toList(),
    'thumbnail': thumbnail,
  };
}

// small helper used above
class DistanceFromCenter {
  final String? direction;
  final double? distance;
  final String? unit;

  DistanceFromCenter({this.direction, this.distance, this.unit});

  factory DistanceFromCenter.fromJson(Map<String, dynamic> json) => DistanceFromCenter(
    direction: json['direction'],
    distance: (json['distance'] as num?)?.toDouble(),
    unit: json['unit'],
  );

  Map<String, dynamic> toJson() => {
    'direction': direction,
    'distance': distance,
    'unit': unit,
  };
}
