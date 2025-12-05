//
// import 'dart:convert';
//
// import 'itineraryMetadata_model.dart';
//
// ItineraryResponseModel itineraryResponseModelFromJson(String str) => ItineraryResponseModel.fromJson(json.decode(str));
//
// String itineraryResponseModelToJson(ItineraryResponseModel data) => json.encode(data.toJson());
//
// class ItineraryResponseModel {
//   ItineraryMetadata itineraryMetadata;
//   String itineraryId;
//   //PortOfEntry portOfEntry;
//   //PortOfExit portOfExit;
//   // List<DaysPlan> daysPlan;
//   // List<NtdsModified> ntdsModified;
//   // List<dynamic> attractionsModified;
//   // List<dynamic> alternateFLights;
//   // bool transportUpdateComplete;
//   //PricingSummary pricingSummary;
//   //int conversionRate;
//
//   ItineraryResponseModel({
//     required this.itineraryMetadata,
//     required this.itineraryId,
//     // this.portOfEntry,
//     // this.portOfExit,
//     // this.daysPlan,
//    // this.ntdsModified,
//     //this.attractionsModified,
//     //this.alternateFLights,
//     //this.transportUpdateComplete,
//     //this.pricingSummary,
//   //  this.conversionRate,
//   });
//
//   factory ItineraryResponseModel.fromJson(Map<String, dynamic> json) => ItineraryResponseModel(
//     itineraryMetadata: ItineraryMetadata.fromJson(json["itineraryMetadata"]),
//     itineraryId: json["itineraryId"],
//     // portOfEntry: PortOfEntry.fromJson(json["portOfEntry"]),
//     // portOfExit: PortOfExit.fromJson(json["portOfExit"]),
//     // daysPlan: List<DaysPlan>.from(json["daysPlan"].map((x) => DaysPlan.fromJson(x))),
//     // ntdsModified: List<NtdsModified>.from(json["ntdsModified"].map((x) => NtdsModified.fromJson(x))),
//     // attractionsModified: List<dynamic>.from(json["attractionsModified"].map((x) => x)),
//     // alternateFLights: List<dynamic>.from(json["alternateFLights"].map((x) => x)),
//     // transportUpdateComplete: json["transportUpdateComplete"],
//     // pricingSummary: PricingSummary.fromJson(json["pricingSummary"]),
//     // conversionRate: json["conversionRate"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "itineraryMetadata": itineraryMetadata.toJson(),
//     "itineraryId": itineraryId,
//     // "portOfEntry": portOfEntry.toJson(),
//     // "portOfExit": portOfExit.toJson(),
//     // "daysPlan": List<dynamic>.from(daysPlan.map((x) => x.toJson())),
//     // "ntdsModified": List<dynamic>.from(ntdsModified.map((x) => x.toJson())),
//     // "attractionsModified": List<dynamic>.from(attractionsModified.map((x) => x)),
//     // "alternateFLights": List<dynamic>.from(alternateFLights.map((x) => x)),
//     // "transportUpdateComplete": transportUpdateComplete,
//     // "pricingSummary": pricingSummary.toJson(),
//     // "conversionRate": conversionRate,
//   };
// }
