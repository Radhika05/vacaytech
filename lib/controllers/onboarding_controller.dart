import '../models/onboarding_model.dart';

class OnboardingController {
  int currentPage = 0;

  List<OnboardingModel> pages = [
    OnboardingModel(
      title: "Discover",
      subtitle:
      "Tell us where you want to go and your travel preferences; discover a hand crafted itinerary up to the minute",
      image: "assets/images/onboard1.png",
    ),

    OnboardingModel(
      title: "Personalize",
      subtitle:
      "Design your itinerary as per your preferences and likings",
      image: "assets/images/onboard2.png",
    ),

    OnboardingModel(
      title: "Finalize",
      subtitle:
      "Finalize the itinerary so that we can prepare all bookings item for you",
      image: "assets/images/onboard3.png",
    ),
  ];

  void updatePage(int index) {
    currentPage = index;
  }
}
