import 'package:flutter/material.dart';
import '../../../controllers/template_service.dart';
import '../../../models/template_metadata_model.dart';
import '../../home/itineary_plan/itinerary_summary_page.dart';


class ShowTemplate extends StatefulWidget {
  const ShowTemplate({super.key});

  @override
  State<ShowTemplate> createState() => _ShowTemplateState();
}

class _ShowTemplateState extends State<ShowTemplate> {
  late Future<List<TemplateItem>> futureTemplates;

  @override
  void initState() {
    super.initState();
    futureTemplates = TemplateService.fetchTemplates();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Templates"),
      ),
      body: FutureBuilder<List<TemplateItem>>(
        future: futureTemplates,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error loading templates"));
          }

          final templates = snapshot.data!;

          return ListView.builder(
            itemCount: templates.length,
            itemBuilder: (context, index) {
              return TemplateCard(item: templates[index]);
            },
          );
        },
      ),
    );
  }
}

class TemplateCard extends StatelessWidget {
  final TemplateItem item;

  const TemplateCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final date = item.templates.isNotEmpty
        ? item.templates.first.creationDate
        : "";

    final String itineraryId =
    item.templates.isNotEmpty ? item.templates.first.itineraryId : "";

    return GestureDetector(
      onTap: () async {
        if (itineraryId.isEmpty) {
          print("❌ No itineraryId found");
          return;
        }

        print("➡ Navigating with itineraryId: $itineraryId");

        // -----------------------------------------
        // ✅ CORRECT API CALL
        // -----------------------------------------
        final summary = await TemplateDetailsService
            .fetchTemplateDetails(itineraryId);

        if (summary == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Failed to load itinerary")),
          );
          return;
        }

        // -----------------------------------------
        // ➡ Navigate to Itinerary Summary
        // -----------------------------------------
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ItinerarySummaryPage(
              summaryData: summary,
              selectedAirport: "",
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            colors: [Colors.grey, Colors.black87],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 30,
                alignment: Alignment.center,
                child: RotatedBox(
                  quarterTurns: 3,
                  child: Text(
                    item.templateType,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Icon(Icons.close, color: Colors.white),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(45, 16, 16, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    item.templateName,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),
                  Text(item.templateQualifier,
                      style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 6),
                  Text(item.theme,
                      style: const TextStyle(color: Colors.white)),

                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      date,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// class TemplateCard extends StatelessWidget {
//   final TemplateItem item;
//
//   const TemplateCard({super.key, required this.item});
//
//   @override
//   Widget build(BuildContext context) {
//     final date = item.templates.isNotEmpty
//         ? item.templates.first.creationDate
//         : "";
//
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       padding: const EdgeInsets.only(bottom: 4), // small safe padding
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10),
//         gradient: const LinearGradient(
//           colors: [Colors.grey, Colors.black87],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//       ),
//       child: Stack(
//         children: [
//
//           /// LEFT VERTICAL LABEL
//           Positioned(
//             left: 0,
//             top: 0,
//             bottom: 0,
//             child: Container(
//               width: 30,
//               alignment: Alignment.center,
//               child: RotatedBox(
//                 quarterTurns: 3,
//                 child: Text(
//                   item.templateType,
//                   style: const TextStyle(
//                     color: Colors.white70,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           /// CLOSE ICON
//           Positioned(
//             right: 8,
//             top: 8,
//             child: Icon(Icons.close, color: Colors.white),
//           ),
//
//           /// MAIN CONTENT
//           Padding(
//             padding: const EdgeInsets.fromLTRB(45, 16, 16, 12),
//             child: Column(
//               mainAxisSize: MainAxisSize.min, // ✅ important
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//
//                 Text(
//                   item.templateName,
//                   textAlign: TextAlign.center,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//
//                 const SizedBox(height: 8),
//
//                 Text(
//                   item.templateQualifier,
//                   style: const TextStyle(color: Colors.white),
//                 ),
//
//                 const SizedBox(height: 6),
//
//                 Text(
//                   item.theme,
//                   style: const TextStyle(color: Colors.white),
//                 ),
//
//                 const SizedBox(height: 10),
//
//                 Align(
//                   alignment: Alignment.bottomRight,
//                   child: Text(
//                     date,
//                     style: const TextStyle(
//                       color: Colors.white70,
//                       fontSize: 12,
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
