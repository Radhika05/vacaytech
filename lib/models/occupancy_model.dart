class OccupancyResponse {
  List<PropertyStarRating> propertyStarRatings;
  List<PropertyType> propertyTypes;

  OccupancyResponse({
    required this.propertyStarRatings,
    required this.propertyTypes,
  });

  factory OccupancyResponse.fromJson(Map<String, dynamic> json) {
    return OccupancyResponse(
      propertyStarRatings: (json['propertyStarRatings'] as List)
          .map((e) => PropertyStarRating.fromJson(e))
          .toList(),
      propertyTypes: (json['propertyType'] as List)
          .map((e) => PropertyType.fromJson(e))
          .toList(),
    );
  }
}

class PropertyStarRating {
  String id;
  String name;

  PropertyStarRating({
    required this.id,
    required this.name,
  });

  factory PropertyStarRating.fromJson(Map<String, dynamic> json) {
    return PropertyStarRating(
      id: json['id'],
      name: json['name'],
    );
  }
}

class PropertyType {
  String id;
  String name;
  bool isSelected;

  PropertyType({
    required this.id,
    required this.name,
    this.isSelected = false,
  });

  factory PropertyType.fromJson(Map<String, dynamic> json) {
    return PropertyType(
      id: json['id'],
      name: json['name'],
      isSelected: false,
    );
  }
}
