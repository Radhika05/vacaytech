import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controllers/auth_controller.dart';
import 'Home_Screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  void openUrl(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    print("in the login screen open url");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              /// App Logo
              const Icon(
                Icons.travel_explore,
                size: 90,
                color: Colors.blueAccent,
              ),
              const SizedBox(height: 16),
              const Text(
                "Welcome to Vacys",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 40),

              /// Google Login Button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(double.infinity, 50),
                ),
                icon: const Icon(Icons.login, color: Colors.white),
                label: const Text("Continue with Google",
                    style: TextStyle(color: Colors.white)),
                onPressed: () => signIn(context),
              ),

              const SizedBox(height: 12),

              /// Facebook Login Button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[800],
                  minimumSize: const Size(double.infinity, 50),
                ),
                icon: const Icon(Icons.facebook, color: Colors.white),
                label: const Text("Continue with Facebook",
                    style: TextStyle(color: Colors.white)),
                onPressed: () async {
                  final success = await FacebookAuthService().signIn();

                  if (success) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                        Text("Facebook login failed. Please try again."),
                      ),
                    );
                  }
                },
              ),

              const SizedBox(height: 20),

              /// Skip Button — fixed version
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HomeScreen(
                        showContinuePlanning: true,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Skip for now",
                  style: TextStyle(
                    fontSize: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              const Spacer(),

              /// Terms Text
              GestureDetector(
                onTap: () => openUrl("https://www.vacays.travel/terms-and-conditions"),
                child: const Text(
                  "By continuing, you agree to our Terms of Service\nand Privacy Policy",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  /// GOOGLE SIGN-IN with Navigation
  Future<void> signIn(BuildContext context) async {
    // show instant UI feedback
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Signing in...")),
    );
    final result = await GoogleAuthService().signIn(context);

    if (result) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(showContinuePlanning: false),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login failed. Please try again.")),
      );
    }
  }
}
