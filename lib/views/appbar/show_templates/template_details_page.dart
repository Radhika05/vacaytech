// import 'package:flutter/material.dart';
// import '../../../controllers/template_service.dart';
//
// class TemplateDetailsPage extends StatefulWidget {
//   final String itineraryId;
//
//   const TemplateDetailsPage({super.key, required this.itineraryId});
//
//   @override
//   State<TemplateDetailsPage> createState() => _TemplateDetailsPageState();
// }
//
// class _TemplateDetailsPageState extends State<TemplateDetailsPage> {
//   Map<String, dynamic>? templateData;
//
//   @override
//   void initState() {
//     super.initState();
//     fetchTemplateDetails();
//   }
//
//   /// ---------------------------------------------------------
//   /// 🔥 LOAD TEMPLATE DETAILS FROM SERVICE FILE
//   /// ---------------------------------------------------------
//   Future<void> fetchTemplateDetails() async {
//     final data =
//     await TemplateDetailsService.fetchTemplateDetails(widget.itineraryId);
//
//     if (data != null) {
//       setState(() {
//         templateData = data;
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to load template details")),
//       );
//     }
//   }
//   String formatIsoDate(String? iso) {
//     if (iso == null || iso.isEmpty) return "N/A";
//     try {
//       final dt = DateTime.parse(iso);
//       return "${dt.day.toString().padLeft(2, '0')} "
//           "${_monthName(dt.month)} "
//           "${dt.year}";
//     } catch (e) {
//       return iso; // return as-is if invalid format
//     }
//   }
//
//   String _monthName(int m) {
//     const months = [
//       "", "Jan", "Feb", "Mar", "Apr", "May", "Jun",
//       "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
//     ];
//     return months[m];
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Template Details")),
//       body: templateData == null
//           ? const Center(child: CircularProgressIndicator())
//           : buildTemplateDetails(),
//     );
//   }
//
//   /// ---------------------------------------------------------
//   /// 🌟 DISPLAY MAIN DETAILS (Name, Budget, Dates)
//   /// ---------------------------------------------------------
//   Widget buildTemplateDetails() {
//     final meta = templateData!['itineraryMetadata'] ?? {};
//
//     return ListView(
//       padding: const EdgeInsets.all(16),
//       children: [
//         Text(
//           meta['name'] ?? "No Name",
//           style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 10),
//
//         Text("Budget: ${meta['budget'] ?? 'N/A'}"),
//         Text("Start Date: ${formatIsoDate(meta['startDate'])}"),
//         Text("End Date: ${formatIsoDate(meta['endDate'])}"),
//
//
//         const SizedBox(height: 20),
//         const Divider(),
//
//         const Text(
//           "Destinations:",
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//
//         const SizedBox(height: 10),
//
//         ..._buildDestinations(),
//       ],
//     );
//   }
//
//   /// ---------------------------------------------------------
//   /// 🗺 SHOW DESTINATIONS FROM daysPlan
//   /// ---------------------------------------------------------
//   List<Widget> _buildDestinations() {
//     final daysPlan = templateData?['daysPlan'] ?? [];
//
//     if (daysPlan.isEmpty) {
//       return [
//         const Text("No destinations available"),
//       ];
//     }
//
//     List<Widget> widgets = [];
//
//     for (var day in daysPlan) {
//       final parts = day["partDaysPlanned"] ?? [];
//
//       for (var part in parts) {
//         final dest = part["destination"];
//
//         if (dest != null) {
//           widgets.add(
//             ListTile(
//               leading: const Icon(Icons.location_on, color: Colors.blue),
//               title: Text(dest["name"] ?? "Unknown City"),
//               subtitle: Text(dest["countryName"] ?? "Unknown Country"),
//             ),
//           );
//         }
//       }
//     }
//
//     return widgets;
//   }
// }
