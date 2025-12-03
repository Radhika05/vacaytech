import 'package:flutter/material.dart';
import 'dart:ui';

import 'package:vacays_flutter/views/home/Home_Screen.dart'; // For BackdropFilter

// NOTE: The main entry point for a Flutter app is typically 'main()'
// and 'runApp(const MyApp())'. The main widget would then be used in the home property.

// A custom color palette based on the image's logo
const Color kRedSuitcase = Color(0xFFEC407A); // Using a slightly softer red/pink
const Color kYellowSuitcase = Color(0xFFFFCA28); // Bright yellow
const Color kBlueSuitcase = Color(0xFF42A5F5); // Bright blue
const Color kTextColor = Colors.white;
const Color kButtonColor = Color(0xFFEC407A); // Using the same red/pink for the button

class VoiceAssistance extends StatelessWidget {
  const VoiceAssistance({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine screen height for responsive spacing
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      // Using a Stack to place the main content on top of a subtle,
      // full-screen background effect (like the city silhouettes,
      // which are represented here by the black background only).
      body: Stack(
        children: [
          // 1. Main Content Column (Logo, Title, Button)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  // Top Spacer to push content down
                  SizedBox(height: screenHeight * 0.1),

                  // --- Logo Implementation (Simulating the Layered Suitcases) ---
                  SizedBox(

                      child: Image.asset('assets/images/shopping.png',height: 100,width: 100,)),
                  const SizedBox(height: 24.0),

                  // --- Brand Name (vacays) ---
                  const Text(
                    'vacays',
                    style: TextStyle(
                      fontFamily: 'Roboto', // Simulating a wide, custom font
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: kTextColor,
                      letterSpacing: 2,
                    ),
                  ),

                  // --- Tagline (IT STARTS WITH YOU!) ---
                  const Text(
                    'IT STARTS WITH YOU!',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: kTextColor,
                      letterSpacing: 2,
                    ),
                  ),

                  // Spacer to push the next elements further down
                  SizedBox(height: screenHeight * 0.15),

                  // --- Main Title Text ---
                  const Text(
                    'Vacays! Your Own Travel AI Assistant',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: kTextColor,
                      height: 1.3,
                    ),
                  ),

                  // Spacer before the button
                  const SizedBox(height: 48.0),

                  // --- GET STARTED Button ---
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        // Action for button press
                        print('Get Started Pressed');
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const HomeScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kButtonColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'GET STARTED',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kTextColor,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),

                  // Bottom Spacer
                  const Spacer(),
                ],
              ),
            ),
          ),

          // 2. Version Number (Fixed at the bottom)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: screenHeight * 0.05),
              child: const Text(
                'Version 1.0',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}

