import 'dart:async';
import 'package:flutter/material.dart';
import '../../controllers/onboarding_controller.dart';
import '../../widgets/onboarding_widgets.dart';
import '../home/Home_Screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();
  final OnboardingController controller = OnboardingController();

  Timer? autoSlideTimer;

  @override
  void initState() {
    super.initState();
    startAutoSlide();
  }

  @override
  void dispose() {
    autoSlideTimer?.cancel();
    super.dispose();
  }

  // ------------------------------------------------------------
  // AUTO SLIDE FUNCTION
  // ------------------------------------------------------------

  void startAutoSlide() {
    autoSlideTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (!mounted) return;

      int nextPage = controller.currentPage + 1;

      // Stop when reaching last page
      if (nextPage >= controller.pages.length) {
        timer.cancel();
        return;
      }

      pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );

      setState(() {
        controller.updatePage(nextPage);
      });
    });
  }

  // ------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: pageController,
        itemCount: controller.pages.length,
        onPageChanged: (i) {
          setState(() => controller.updatePage(i));
        },
        itemBuilder: (context, index) {
          final page = controller.pages[index];

          return Stack(
            children: [
              OnboardingBackground(image: page.image),
              const OnboardingGradientMask(),

              Positioned(
                bottom: 40,
                left: 20,
                right: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OnboardingDots(
                      currentPage: controller.currentPage,
                      count: controller.pages.length,
                    ),
                    const SizedBox(height: 20),

                    OnboardingTitle(title: page.title),
                    const SizedBox(height: 10),
                    OnboardingSubtitle(subtitle: page.subtitle),
                    const SizedBox(height: 30),

                    OnboardingButtons(
                      onSkip: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HomeScreen(),
                          ),
                        );
                      },
                      onNext: () {
                        if (controller.currentPage < 2) {
                          pageController.nextPage(
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HomeScreen(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
