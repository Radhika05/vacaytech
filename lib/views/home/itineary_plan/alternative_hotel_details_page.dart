import 'package:flutter/material.dart';
import '../../../models/itinerary_models/DaysPlan/alternative_hotel.dart';


class AlternativeHotelDetailsPage extends StatelessWidget {
  final AlternativeHotel hotel;

  const AlternativeHotelDetailsPage({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(hotel.name ?? "Hotel Details"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hotel Image
        ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: hotel.primaryUri != null && hotel.primaryUri!.isNotEmpty
            ? Image.network(
          hotel.primaryUri!,
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,

          /// 🔄 Loading state
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;

            return Container(
              height: 180,
              width: double.infinity,
              color: Colors.grey[200],
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },

          /// ❌ Error state (broken URL / 404 / no internet)
          errorBuilder: (context, error, stackTrace) {
            debugPrint("❌ Hotel image load failed: $error");

            return Container(
              height: 180,
              width: double.infinity,
              color: Colors.grey[300],
              child: const Icon(
                Icons.hotel,
                size: 80,
                color: Colors.grey,
              ),
            );
          },
        )
            : Container(
          height: 180,
          width: double.infinity,
          color: Colors.grey[300],
          child: const Icon(
            Icons.hotel,
            size: 80,
            color: Colors.grey,
          ),
        ),
      ),

            const SizedBox(height: 16),

            // Hotel Name
            Text(
              hotel.name ?? "No Name",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Star Rating / Category
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  hotel.hotelStarRating ?? hotel.category?.toString() ?? "-",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Address Section
            if (hotel.address != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Address:", style: sectionTitle),
                  const SizedBox(height: 4),
                  Text(
                    "${hotel.address!.postalAddress ?? ''}, ${hotel.address!.city ?? ''}, ${hotel.address!.countryCode ?? ''}"
                        ?? "-",
                    style: sectionText,
                  ),
                  const SizedBox(height: 16),
                ],
              ),

            // Short Description
            if (hotel.shortDescription != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Description:", style: sectionTitle),
                  const SizedBox(height: 4),
                  Text(hotel.shortDescription!, style: sectionText),
                  const SizedBox(height: 16),
                ],
              ),

            // Check-in & Check-out
            Text("Check-in: ${hotel.checkinTime ?? '-'}", style: sectionText),
            Text("Check-out: ${hotel.checkoutTime ?? '-'}", style: sectionText),

            const SizedBox(height: 16),

            // Provider Rating
            if (hotel.providerRating != null)
              Text("Provider Rating: ${hotel.providerRating}", style: sectionText),

            const SizedBox(height: 16),

            // Deep Link
            if (hotel.deepLink != null)
              ElevatedButton(
                onPressed: () {
                  // TODO: open hotel.deepLink
                },
                child: Text("Open Hotel Page"),
              ),
          ],
        ),
      ),
    );
  }

  TextStyle get sectionTitle =>
      TextStyle(fontSize: 18, fontWeight: FontWeight.bold);

  TextStyle get sectionText =>
      TextStyle(fontSize: 15, color: Colors.black87, height: 1.4);
}
