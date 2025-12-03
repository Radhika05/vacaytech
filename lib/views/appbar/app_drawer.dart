import 'package:flutter/material.dart';
import 'package:vacays_flutter/views/appbar/show_templates/show_template.dart';
import 'package:vacays_flutter/views/appbar/voice_assictance/voice_assistant.dart';

import '../../views/Onboarding/onboarding_screen.dart';
import 'common/advancesearch.dart';
import 'common/feedback.dart';
import 'common/help.dart';
import 'my_trips/my_trips_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            // --------------------------------------------------------
            // HEADER WITH PROFILE
            // --------------------------------------------------------
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: const BoxDecoration(color: Color(0xFF1E88E5)),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage("assets/images/profile.png"),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Demo Name",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Text(
                    "zanjurneanuj@gmail.com",
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // --------------------------------------------------------
            // MENU ITEMS
            // --------------------------------------------------------
            _drawerItem(Icons.add_circle_outline, "Plan a New Trip", () {
              Navigator.pop(context);
              debugPrint("Plan a New Trip tapped");
            }),

            _drawerItem(Icons.flight_rounded, "My Trips", () {
              Navigator.pop(context);
              debugPrint("My Trips opened");
              // TODO: Navigate to MyTrips screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MyTripsScreen()),
              );
            }),

            _drawerItem(Icons.mic_none, "Voice Assistant", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const VoiceAssistance()),
              );
            }),

            _drawerItem(Icons.file_copy_outlined, "Show Templates", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ShowTemplate()),
              );
            }),

            _drawerItem(Icons.help_outline, "Help", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HelpScreen()),
              );
            }),

            _drawerItem(Icons.chat_bubble_outline_rounded, "Feedback", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FeedbackPage()),
              );            }),

            _drawerItem(Icons.info_outline, "About Us", () {
              Navigator.pop(context);
            }),

            _drawerItem(Icons.share_outlined, "Share", () {
              Navigator.pop(context);
            }),

            _drawerItem(Icons.search_outlined, "Advance Search", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdvancedSearchPage()),
              );               }),

            _drawerItem(
              Icons.logout,
              "Logout",
                  () {
                Navigator.pop(context); // close drawer first

                // Navigate to onboarding and remove history
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                      (route) => false,
                );
              },
            ),


            // const Spacer(),
            //
            // // bottom beta or footer section can go here if needed
            // const Padding(
            //   padding: EdgeInsets.only(bottom: 12),
            //   child: Text(
            //     "© 2025 Voyazer",
            //     style: TextStyle(color: Colors.grey),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------
  // Drawer Item Builder
  // --------------------------------------------------------
  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, size: 24, color: Colors.grey.shade700),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }
}
