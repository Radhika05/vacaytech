//
// class ItineraryMetadata {
//   DateTime startDate;
//   DateTime endDate;
//   DateTime planningPeriodStartDate;
//   DateTime planningPeriodEndDate;
//   DateTime estimatedPlanningPeriodStartDate;
//   DateTime estimatedPlanningPeriodEndDate;
//   int maxHoursPerDay;
//   //List<TripType> tripTypes;
//   DateTime dayStartTime;
//   String attractionSelectionPreference;
//   String currency;
//   int numberOfDays;
//   int adults;
//   int children;
//   int infants;
//   UserInfo userInfo;
//   List<dynamic> eventCategories;
//   int popularity;
//   String name;
//   String state;
//   String budget;
//   StartLocation startLocation;
//   int modifiedTime;
//   String creationMode;
//   AppPermissions appPermissions;
//   int hotelStarRating;
//   bool deletePoeFlights;
//   int version;
//   bool roundTripTransitInfoExists;
//   bool portOfEntryTransitInfoExists;
//   List<AllUser> allUsers;
//   String poeFlightProvider;
//   bool multicity;
//   String advanced;
//   bool isTemplate;
//   bool processed;
//   PassengerInfo passengerInfo;
//   Travellers travellers;
//   List<dynamic> travelPassParameters;
//   DealDetails dealDetails;
//   TemplateSummary templateSummary;
//   String itineraryId;
//   String theme;
//   List<dynamic> notes;
//   bool portOfExitTransitInfoExists;
//   List<ContentProvider> contentProviders;
//
//   ItineraryMetadata({
//     this.startDate,
//     this.endDate,
//     this.planningPeriodStartDate,
//     this.planningPeriodEndDate,
//     this.estimatedPlanningPeriodStartDate,
//     this.estimatedPlanningPeriodEndDate,
//     this.maxHoursPerDay,
//     this.tripTypes,
//     this.dayStartTime,
//     this.attractionSelectionPreference,
//     this.currency,
//     this.numberOfDays,
//     this.adults,
//     this.children,
//     this.infants,
//     this.userInfo,
//     this.eventCategories,
//     this.popularity,
//     this.name,
//     this.state,
//     this.budget,
//     this.startLocation,
//     this.modifiedTime,
//     this.creationMode,
//     this.appPermissions,
//     this.hotelStarRating,
//     this.deletePoeFlights,
//     this.version,
//     this.roundTripTransitInfoExists,
//     this.portOfEntryTransitInfoExists,
//     this.allUsers,
//     this.poeFlightProvider,
//     this.multicity,
//     this.advanced,
//     this.isTemplate,
//     this.processed,
//     this.passengerInfo,
//     this.travellers,
//     this.travelPassParameters,
//     this.dealDetails,
//     this.templateSummary,
//     this.itineraryId,
//     this.theme,
//     this.notes,
//     this.portOfExitTransitInfoExists,
//     this.contentProviders,
//   });
//
//   factory ItineraryMetadata.fromJson(Map<String, dynamic> json) => ItineraryMetadata(
//     startDate: DateTime.parse(json["startDate"]),
//     endDate: DateTime.parse(json["endDate"]),
//     planningPeriodStartDate: DateTime.parse(json["planningPeriodStartDate"]),
//     planningPeriodEndDate: DateTime.parse(json["planningPeriodEndDate"]),
//     estimatedPlanningPeriodStartDate: DateTime.parse(json["estimatedPlanningPeriodStartDate"]),
//     estimatedPlanningPeriodEndDate: DateTime.parse(json["estimatedPlanningPeriodEndDate"]),
//     maxHoursPerDay: json["maxHoursPerDay"],
//     tripTypes: List<TripType>.from(json["tripTypes"].map((x) => TripType.fromJson(x))),
//     dayStartTime: DateTime.parse(json["dayStartTime"]),
//     attractionSelectionPreference: json["attractionSelectionPreference"],
//     currency: json["currency"],
//     numberOfDays: json["numberOfDays"],
//     adults: json["adults"],
//     children: json["children"],
//     infants: json["infants"],
//     userInfo: UserInfo.fromJson(json["userInfo"]),
//     eventCategories: List<dynamic>.from(json["eventCategories"].map((x) => x)),
//     popularity: json["popularity"],
//     name: json["name"],
//     state: json["state"],
//     budget: json["budget"],
//     startLocation: StartLocation.fromJson(json["startLocation"]),
//     modifiedTime: json["modifiedTime"],
//     creationMode: json["creationMode"],
//     appPermissions: AppPermissions.fromJson(json["appPermissions"]),
//     hotelStarRating: json["hotelStarRating"],
//     deletePoeFlights: json["deletePoeFlights"],
//     version: json["version"],
//     roundTripTransitInfoExists: json["roundTripTransitInfoExists"],
//     portOfEntryTransitInfoExists: json["portOfEntryTransitInfoExists"],
//     allUsers: List<AllUser>.from(json["allUsers"].map((x) => AllUser.fromJson(x))),
//     poeFlightProvider: json["poeFlightProvider"],
//     multicity: json["multicity"],
//     advanced: json["advanced"],
//     isTemplate: json["isTemplate"],
//     processed: json["processed"],
//     passengerInfo: PassengerInfo.fromJson(json["passengerInfo"]),
//     travellers: Travellers.fromJson(json["travellers"]),
//     travelPassParameters: List<dynamic>.from(json["travelPassParameters"].map((x) => x)),
//     dealDetails: DealDetails.fromJson(json["dealDetails"]),
//     templateSummary: TemplateSummary.fromJson(json["templateSummary"]),
//     itineraryId: json["itineraryId"],
//     theme: json["theme"],
//     notes: List<dynamic>.from(json["notes"].map((x) => x)),
//     portOfExitTransitInfoExists: json["portOfExitTransitInfoExists"],
//     contentProviders: List<ContentProvider>.from(json["contentProviders"].map((x) => ContentProvider.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "startDate": startDate.toIso8601String(),
//     "endDate": endDate.toIso8601String(),
//     "planningPeriodStartDate": planningPeriodStartDate.toIso8601String(),
//     "planningPeriodEndDate": planningPeriodEndDate.toIso8601String(),
//     "estimatedPlanningPeriodStartDate": estimatedPlanningPeriodStartDate.toIso8601String(),
//     "estimatedPlanningPeriodEndDate": estimatedPlanningPeriodEndDate.toIso8601String(),
//     "maxHoursPerDay": maxHoursPerDay,
//     "tripTypes": List<dynamic>.from(tripTypes.map((x) => x.toJson())),
//     "dayStartTime": dayStartTime.toIso8601String(),
//     "attractionSelectionPreference": attractionSelectionPreference,
//     "currency": currency,
//     "numberOfDays": numberOfDays,
//     "adults": adults,
//     "children": children,
//     "infants": infants,
//     "userInfo": userInfo.toJson(),
//     "eventCategories": List<dynamic>.from(eventCategories.map((x) => x)),
//     "popularity": popularity,
//     "name": name,
//     "state": state,
//     "budget": budget,
//     "startLocation": startLocation.toJson(),
//     "modifiedTime": modifiedTime,
//     "creationMode": creationMode,
//     "appPermissions": appPermissions.toJson(),
//     "hotelStarRating": hotelStarRating,
//     "deletePoeFlights": deletePoeFlights,
//     "version": version,
//     "roundTripTransitInfoExists": roundTripTransitInfoExists,
//     "portOfEntryTransitInfoExists": portOfEntryTransitInfoExists,
//     "allUsers": List<dynamic>.from(allUsers.map((x) => x.toJson())),
//     "poeFlightProvider": poeFlightProvider,
//     "multicity": multicity,
//     "advanced": advanced,
//     "isTemplate": isTemplate,
//     "processed": processed,
//     "passengerInfo": passengerInfo.toJson(),
//     "travellers": travellers.toJson(),
//     "travelPassParameters": List<dynamic>.from(travelPassParameters.map((x) => x)),
//     "dealDetails": dealDetails.toJson(),
//     "templateSummary": templateSummary.toJson(),
//     "itineraryId": itineraryId,
//     "theme": theme,
//     "notes": List<dynamic>.from(notes.map((x) => x)),
//     "portOfExitTransitInfoExists": portOfExitTransitInfoExists,
//     "contentProviders": List<dynamic>.from(contentProviders.map((x) => x.toJson())),
//   };
// }
//
// class StartLocation {
//   String isoCode;
//   LongLat longLat;
//   String name;
//   int utcOffsetHours;
//   ParentCityLocation parentCityLocation;
//   String iataCode;
//
//   StartLocation({
//     this.isoCode,
//     this.longLat,
//     this.name,
//     this.utcOffsetHours,
//     this.parentCityLocation,
//     this.iataCode,
//   });
//
//   factory StartLocation.fromJson(Map<String, dynamic> json) => StartLocation(
//     isoCode: json["ISOCode"],
//     longLat: LongLat.fromJson(json["longLat"]),
//     name: json["name"],
//     utcOffsetHours: json["utcOffsetHours"],
//     parentCityLocation: ParentCityLocation.fromJson(json["parentCityLocation"]),
//     iataCode: json["IATACode"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "ISOCode": isoCode,
//     "longLat": longLat.toJson(),
//     "name": name,
//     "utcOffsetHours": utcOffsetHours,
//     "parentCityLocation": parentCityLocation.toJson(),
//     "IATACode": iataCode,
//   };
// }
// class UserInfo {
//   //AllUser userMetadata;
//
//   UserInfo({
//    // this.userMetadata,
//   });
//
//   factory UserInfo.fromJson(Map<String, dynamic> json) => UserInfo(
//     userMetadata: AllUser.fromJson(json["userMetadata"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "userMetadata": userMetadata.toJson(),
//   };
// }
//
// class AppPermissions {
//   bool createItinerary;
//   //EditPermission editPermission;
//   bool finalizeItinerary;
//   //PricePermission pricePermission;
//   bool saveTemplate;
//   bool seeAllItineraries;
//
//   AppPermissions({
//     required this.createItinerary,
//    // this.editPermission,
//     required this.finalizeItinerary,
//    // this.pricePermission,
//     required this.saveTemplate,
//     required this.seeAllItineraries,
//   });
//
//   factory AppPermissions.fromJson(Map<String, dynamic> json) => AppPermissions(
//     createItinerary: json["createItinerary"],
//    // editPermission: EditPermission.fromJson(json["editPermission"]),
//     finalizeItinerary: json["finalizeItinerary"],
//    // pricePermission: PricePermission.fromJson(json["pricePermission"]),
//     saveTemplate: json["saveTemplate"],
//     seeAllItineraries: json["seeAllItineraries"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "createItinerary": createItinerary,
//    // "editPermission": editPermission.toJson(),
//     "finalizeItinerary": finalizeItinerary,
//    // "pricePermission": pricePermission.toJson(),
//     "saveTemplate": saveTemplate,
//     "seeAllItineraries": seeAllItineraries,
//   };
// }
//
// class PassengerInfo {
// RoomOccupancyDetails roomOccupancyDetails;
// List<dynamic> contentProviders;
// List<dynamic> propertyStarRatings;
// List<dynamic> propertyType;
//
// PassengerInfo({
// this.roomOccupancyDetails,
// this.contentProviders,
// this.propertyStarRatings,
// this.propertyType,
// });
//
// factory PassengerInfo.fromJson(Map<String, dynamic> json) => PassengerInfo(
// roomOccupancyDetails: RoomOccupancyDetails.fromJson(json["roomOccupancyDetails"]),
// contentProviders: List<dynamic>.from(json["contentProviders"].map((x) => x)),
// propertyStarRatings: List<dynamic>.from(json["propertyStarRatings"].map((x) => x)),
// propertyType: List<dynamic>.from(json["propertyType"].map((x) => x)),
// );
//
// Map<String, dynamic> toJson() => {
// "roomOccupancyDetails": roomOccupancyDetails.toJson(),
// "contentProviders": List<dynamic>.from(contentProviders.map((x) => x)),
// "propertyStarRatings": List<dynamic>.from(propertyStarRatings.map((x) => x)),
// "propertyType": List<dynamic>.from(propertyType.map((x) => x)),
// };
// }
//
// class RoomOccupancyDetails {
// int numberOfGuests;
// int numberOfRooms;
// List<Occupancy> roomDetails;
//
// RoomOccupancyDetails({
// this.numberOfGuests,
// this.numberOfRooms,
// this.roomDetails,
// });
//
// factory RoomOccupancyDetails.fromJson(Map<String, dynamic> json) => RoomOccupancyDetails(
// numberOfGuests: json["numberOfGuests"],
// numberOfRooms: json["numberOfRooms"],
// roomDetails: List<Occupancy>.from(json["roomDetails"].map((x) => Occupancy.fromJson(x))),
// );
//
// Map<String, dynamic> toJson() => {
// "numberOfGuests": numberOfGuests,
// "numberOfRooms": numberOfRooms,
// "roomDetails": List<dynamic>.from(roomDetails.map((x) => x.toJson())),
// };
// }
