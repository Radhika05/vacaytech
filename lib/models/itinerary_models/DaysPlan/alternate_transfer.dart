import 'DaysPlan.dart';

class AlternateTransfer {
  final String? transferProvider;
  final DateTime? day;
  final String? cityUri;
  final String? transportType;
  final String? from;
  final String? to; // 'myto' in your JSON
  final DateTime? pickupTime;
  final DateTime? arrivalTime;
  final String? notes;
  final String? id;
  final double? price;
  final String? currency;
  final bool? intercity;
  final String? title;
  final List<ImageModel> images;
  final bool? force;
  final String? transferType;
  final Distance? distance;
  final String? vehicle;
  final int? seats;
  final String? baggage;

  AlternateTransfer({
    this.transferProvider,
    this.day,
    this.cityUri,
    this.transportType,
    this.from,
    this.to,
    this.pickupTime,
    this.arrivalTime,
    this.notes,
    this.id,
    this.price,
    this.currency,
    this.intercity,
    this.title,
    this.images = const [],
    this.force,
    this.transferType,
    this.distance,
    this.vehicle,
    this.seats,
    this.baggage,
  });

  factory AlternateTransfer.fromJson(Map<String, dynamic> json) {
    return AlternateTransfer(
      transferProvider: json['transferProvider'],
      day: json['day'] != null ? DateTime.parse(json['day']) : null,
      cityUri: json['cityUri'],
      transportType: json['transportType'],
      from: json['from'],
      to: json['myto'] ?? json['to'],
      pickupTime: json['pickupTime'] != null ? DateTime.parse(json['pickupTime']) : null,
      arrivalTime: json['arrivalTime'] != null ? DateTime.parse(json['arrivalTime']) : null,
      notes: json['notes'],
      id: json['id'],
      price: (json['price'] as num?)?.toDouble(),
      currency: json['currency'],
      intercity: json['intercity'],
      title: json['title'],
      images: (json['images'] as List? ?? []).map((e) => ImageModel.fromJson(e)).toList(),
      force: json['force'],
      transferType: json['transferType'],
      distance: json['distance'] != null ? Distance.fromJson(json['distance']) : null,
      vehicle: json['vehicle'],
      seats: json['seats'],
      baggage: json['baggage'],
    );
  }

  Map<String, dynamic> toJson() => {
    'transferProvider': transferProvider,
    'day': day?.toIso8601String(),
    'cityUri': cityUri,
    'transportType': transportType,
    'from': from,
    'myto': to,
    'pickupTime': pickupTime?.toIso8601String(),
    'arrivalTime': arrivalTime?.toIso8601String(),
    'notes': notes,
    'id': id,
    'price': price,
    'currency': currency,
    'intercity': intercity,
    'title': title,
    'images': images.map((e) => e.toJson()).toList(),
    'force': force,
    'transferType': transferType,
    'distance': distance?.toJson(),
    'vehicle': vehicle,
    'seats': seats,
    'baggage': baggage,
  };
}
