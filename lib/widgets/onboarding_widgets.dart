import 'package:flutter/material.dart';

/// ------------------------------------------------------------
/// BACKGROUND IMAGE WIDGET
/// ------------------------------------------------------------
class OnboardingBackground extends StatelessWidget {
  final String image;

  const OnboardingBackground({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Image.asset(
        image,
        fit: BoxFit.cover,
      ),
    );
  }
}

/// ------------------------------------------------------------
/// GRADIENT MASK
/// ------------------------------------------------------------
class OnboardingGradientMask extends StatelessWidget {
  const OnboardingGradientMask({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.black.withOpacity(0.2),
              Colors.black.withOpacity(0.85),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------
/// PAGE INDICATOR DOTS
/// ------------------------------------------------------------
class OnboardingDots extends StatelessWidget {
  final int currentPage;
  final int count;

  const OnboardingDots({
    super.key,
    required this.currentPage,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        count,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.only(right: 6),

          // ⭐ Active dot gets wider + rounded rectangle
          width: currentPage == index ? 20 : 8,
          height: 8,

          decoration: BoxDecoration(
            color: currentPage == index ? Colors.white : Colors.grey,
            borderRadius: BorderRadius.circular(20),   // ⭐ Makes pill shape
          ),
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------
/// TITLE TEXT
/// ------------------------------------------------------------
class OnboardingTitle extends StatelessWidget {
  final String title;

  const OnboardingTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }
}

/// ------------------------------------------------------------
/// SUBTITLE TEXT
/// ------------------------------------------------------------
class OnboardingSubtitle extends StatelessWidget {
  final String subtitle;

  const OnboardingSubtitle({super.key, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Text(
      subtitle,
      style: const TextStyle(
        fontSize: 14,
        height: 1.4,
        color: Color(0xFFB2B2B2), // Light gray subtitle
      ),
    );
  }
}

/// ------------------------------------------------------------
/// BOTTOM BUTTONS (SKIP + NEXT)
/// ------------------------------------------------------------
class OnboardingButtons extends StatelessWidget {
  final VoidCallback? onSkip;
  final VoidCallback onNext;

  const OnboardingButtons({
    super.key,
    this.onSkip,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// SKIP BUTTON
        GestureDetector(
          onTap: onSkip,
          child: const Text(
            "SKIP",
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              letterSpacing: 1,
            ),
          ),
        ),

        /// NEXT BUTTON
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(6),
          ),
          child: MaterialButton(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
            onPressed: onNext,
            child: const Text(
              "NEXT",
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
