import 'package:country_picker/country_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../controllers/continue_planning_controller.dart';
import '../../controllers/LocationService.dart';
import '../../controllers/testimonial_controller.dart';

import '../appbar/app_drawer.dart';
import '../appbar/custom_appbar.dart';
import 'HomePage.dart';
import 'Login_Screen.dart';

class HomeScreen extends StatefulWidget {
  final bool showContinuePlanning;

  const HomeScreen({
    super.key,
    this.showContinuePlanning = false,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final PageController _pageController = PageController();
  final TextEditingController vacationController = TextEditingController();
  static const _kAskedLocationKey = 'location_permission_asked';
  final TestimonialController _controllerTestimonialController =
  TestimonialController();
  late ContinuePlanningController _continueController;

  int currentIndex = 0;
  String? _selectedTime;
  final List<String> _timeOptions = [
    'Morning (9 AM - 12 PM)',
    'Afternoon (1 PM - 4 PM)',
    'Evening (5 PM - 8 PM)',
  ];

  bool hasAskedLocationPermission = false;
  String selectedCountryCode = "+91";
  String selectedCountryFlag = "🇮🇳";
  String detectedCity = "Fetching...";
  String detectedAirport = "Fetching...";

  final GlobalKey whyUsKey = GlobalKey();
  bool isFetchingLocation = false;
  bool isScrollEnabled = true;

  /// 🔥 FIXED — This MUST be initialized in initState()
  late bool showContinuePlanning;


  @override
  void initState() {
    super.initState();

    _continueController = ContinuePlanningController();

    showContinuePlanning = widget.showContinuePlanning;
    Future.delayed(Duration.zero, autoSlide);

    // 🔥 Always call fetch here
    _continueController.fetchContinuePlanning();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      fetchLocationData();
    });
  }


  Future<bool> _readAskedFlag() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_kAskedLocationKey) ?? false;
  }

  Future<void> _setAskedFlag(bool value) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_kAskedLocationKey, value);
  }
  /// TESTIMONIAL AUTO SLIDER
  void autoSlide() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));
      if (!mounted) return;

      if (currentIndex ==
          _controllerTestimonialController.testimonials.length - 1) {
        break;
      }

      int nextPage = currentIndex + 1;

      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );

      setState(() {
        currentIndex = nextPage;
      });
    }
  }
  /// Show custom permission dialog BEFORE requesting system permission
  Future<void> fetchLocationData() async {
    debugPrint("⚡ Starting location fetch...");

    setState(() => isFetchingLocation = true);

    final prefs = await SharedPreferences.getInstance();
    bool alreadyAsked = prefs.getBool("location_permission_asked") ?? false;

    debugPrint("📌 Already Asked (from prefs): $alreadyAsked");

    // ========== SHOW POPUP ONLY FIRST TIME ==========
    if (!alreadyAsked) {
      bool userApproved = await _showLocationPermissionDialog();
      debugPrint("User Approved Permission: $userApproved");

      if (!userApproved) {
        setState(() {
          detectedCity = "Permission Needed";
          detectedAirport = "Enable Location";
          isFetchingLocation = false;
        });
        return;
      }
    } else {
      debugPrint("⏩ Skipping popup (saved flag says already asked)");
    }

    // ========== SYSTEM PERMISSION ==========
    bool granted = await LocationService.requestLocationPermission();
    debugPrint("System Permission Granted: $granted");

    if (!granted) {
      setState(() {
        detectedCity = "Permission Denied";
        detectedAirport = "Enable Location";
        isFetchingLocation = false;
      });
      return;
    }

    // SAVE FLAG → NEVER ASK AGAIN
    await prefs.setBool("location_permission_asked", true);

    // ========== API CALL ==========
    try {
      debugPrint("📍 Fetching city + airport from API...");

      final result = await LocationService.getNearestAirportAndCity();

      setState(() {
        detectedCity = result["city"]!;
        detectedAirport = result["airport"]!;
        isFetchingLocation = false;
      });

    } catch (e) {
      debugPrint("❌ Error fetching location: $e");
      setState(() {
        detectedCity = "Unknown";
        detectedAirport = "Unknown Airport";
        isFetchingLocation = false;
      });
    }
  }


  Future<bool> _showLocationPermissionDialog() async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: const EdgeInsets.symmetric(horizontal: 30),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ICON + TITLE
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.blue, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "Allow Voyazer to access this device’s location?",
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // BUTTONS ROW
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.grey.shade700,
                      ),
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text(
                        "DENY",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.blue,
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text(
                        "ALLOW",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    ) ?? false;
  }

  // ==============================================================
  //                          BUILD UI
  // ==============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: CustomAppBar(
        city: detectedCity,
        airport: detectedAirport,
        fetchIcon: IconButton(
          icon: isFetchingLocation
              ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
          )
              : const Icon(Icons.my_location, color: Colors.white),
          onPressed: isFetchingLocation ? null : fetchLocationData,
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        controller: _scrollController,
        physics: isScrollEnabled
            ? const BouncingScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _heroSection(),
            const SizedBox(height: 30),

            // WHY US SECTION
            Container(
              key: whyUsKey,
              child: Center(child: _sectionTitle("Why us?")),
            ),

            _whyUsItem(
              title: "Hassle-free Planning",
              subtitle:
              "Create an itinerary in minutes and make changes to meet your unique travel requirements.",
            ),
            _whyUsItem(
              title: "Get Expert Advise",
              subtitle:
              "Call our travel experts during itinerary planning or while on trip.",
            ),
            _whyUsItem(
              title: "Quick Itinerary Sharing",
              subtitle: "Effortlessly share itineraries with your friends.",
            ),

            const SizedBox(height: 30),

            _testimonialSection(),

            const SizedBox(height: 40),

            _supportSection(),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  // ==============================================================
  //                        HERO SECTION
  // ==============================================================

  Widget _heroSection() {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: 650,
          child: Image.asset(
            "assets/images/home_hero.png",
            fit: BoxFit.cover,
          ),
        ),

        // Gradient overlay
        Container(
          height: 430,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.black.withOpacity(0.05),
                Colors.black.withOpacity(0.75),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),

        Positioned(
          top: 36,
          left: 20,
          right: 20,
          child: _heroContent(),
        ),
      ],
    );
  }

  Widget _heroContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 34,
          width: 40,
          child: Image.asset("assets/images/shopping.png"),
        ),

        const SizedBox(height: 20),

        Text(
          "Welcome to Voyazer",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          "Plan and book travel experiences seamlessly.",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 20),
        vacationInput(context),

        const SizedBox(height: 20),

        /// 🔥 CONDITIONAL BLOCK
        if (!showContinuePlanning) ...[
          const SizedBox(height: 180),
          Center(
            child: Text(
              "Account helps us save your \n itinerary automatically.",
              textAlign: TextAlign.center,
              style: GoogleFonts.aBeeZee(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Center(child: _outlineButton()),

          const SizedBox(height: 10),

          GestureDetector(
            onTap: _openSignInDialog,
            child: Center(
              child: Text(
                "Already a user? Sign In",
                style: GoogleFonts.aBeeZee(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ] else ...[
          _continuePlanningSectionHero(),
        ],

        const SizedBox(height: 16),

        _scrollDown(),
      ],
    );
  }

  Widget vacationInput(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to HomePage
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      },
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Plan your vacation now",
              style: GoogleFonts.aBeeZee(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const Icon(Icons.arrow_forward, size: 22),
          ],
        ),
      ),
    );
  }


  // ==============================================================
  //                     SCROLL DOWN SUPPORT
  // ==============================================================

  Widget _scrollDown() {
    return GestureDetector(
      onTap: () {
        setState(() => isScrollEnabled = true);

        Future.delayed(const Duration(milliseconds: 200), () {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          );
        });
      },
      child: Center(
        child: Column(
          children: [
            Text("Scroll down",
                style: GoogleFonts.inter(color: Colors.white, fontSize: 12)),
            Text("for support",
                style: const TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ==============================================================
  //                    CONTINUE PLANNING SECTION
  // ==============================================================

  Widget _continuePlanningSectionHero() {
    final controller = _continueController;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Continue planning",
                style: GoogleFonts.inter(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "VIEW ALL",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 150,
          child: controller.data.isEmpty
              ? Center(
            child: Text(
              "Loading trips...",
              style: TextStyle(color: Colors.white70),
            ),
          )
              : ListView.builder(
            padding: const EdgeInsets.only(left: 6),
            scrollDirection: Axis.horizontal,
            itemCount: controller.data.length,
            itemBuilder: (context, index) {
              final item = controller.data[index];

              return Container(
                width: 260,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.location.toUpperCase(),
                          style: GoogleFonts.inter(
                              fontSize: 10, color: Colors.black54)),
                      const SizedBox(height: 4),

                      Text(item.title,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          )),
                      const SizedBox(height: 4),

                      Text(item.dateRange,
                          style: GoogleFonts.inter(
                              fontSize: 12, color: Colors.black54)),

                      const SizedBox(height: 4),

                      Text(
                        "Max hrs/day: ${item.maxHoursPerDay}",
                        style: TextStyle(
                            fontSize: 11, color: Colors.black87),
                      ),

                      Text(
                        "Popularity: ${item.popularity}",
                        style: TextStyle(
                            fontSize: 11, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 100),
      ],
    );
  }

  // ==============================================================
  //                     SIGN IN DIALOG HANDLER
  // ==============================================================

  void _openSignInDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Sign In"),
          content:
          const Text("Do you want to continue to the Sign In section?"),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel")),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  showContinuePlanning = true;
                });
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  // ==============================================================
  //                   TESTIMONIAL SECTION
  // ==============================================================

  Widget _testimonialSection() {
    return Column(
      children: [
        Text(
          "What our users say?",
          style: GoogleFonts.aBeeZee(
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          height: 280,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _controllerTestimonialController.testimonials.length,
            onPageChanged: (index) {
              setState(() => currentIndex = index);
            },
            itemBuilder: (context, index) {
              final item = _controllerTestimonialController.testimonials[index];

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    CircleAvatar(
                        radius: 42, backgroundImage: AssetImage(item.image)),
                    const SizedBox(height: 12),
                    Text(item.name,
                        style: GoogleFonts.aBeeZee(fontSize: 18)),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        item.review,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.aBeeZee(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 5),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _controllerTestimonialController.testimonials.length,
                (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: currentIndex == index ? 10 : 8,
              height: currentIndex == index ? 10 : 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                currentIndex == index ? Colors.black : Colors.grey.shade400,
              ),
            ),
          ),
        )
      ],
    );
  }

  // ==============================================================
  //                    SUPPORT SECTION
  // ==============================================================

  Widget _supportSection() {
    return Column(
      children: [
        _sectionTitle("Doubts? Let us call you."),
        Center(
          child: Text(
            "Fill in the details and we will \n         reach out to you.",
            style: GoogleFonts.aBeeZee(
                fontSize: 18, fontWeight: FontWeight.w700, color: Colors.grey),
          ),
        ),

        const SizedBox(height: 20),

        _nameInput(),
        _mobileInput(),
        _timeDropdown(),

        Container(
          margin: const EdgeInsets.only(top: 15),
          width: 150,
          height: 42,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            child: const Text(
              "SUBMIT",
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.white,
              ),
            ),
          ),
        ),

        const SizedBox(height: 30),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
            style: GoogleFonts.aBeeZee(fontSize: 18),
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "About • FAQ • Terms & Conditions • Careers\n • Contact Us • Privacy Policy",
          textAlign: TextAlign.center,
          style: GoogleFonts.aBeeZee(color: Colors.grey, fontSize: 14),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/facebook.png", width: 26),
            const SizedBox(width: 12),
            Image.asset("assets/images/twitter.png", width: 26),
            const SizedBox(width: 12),
            Image.asset("assets/images/instagram.png", width: 26),
          ],
        ),

        const SizedBox(height: 12),
        const Text(
          "Voyzer Private Ltd. © 2019, All rights reserved.",
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }

  // ==============================================================
  //              INPUT HELPERS FOR SUPPORT SECTION
  // ==============================================================

  Widget _nameInput() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: const Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const TextField(
          decoration: InputDecoration(
            hintText: "Your Name",
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _mobileInput() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                showCountryPicker(
                  context: context,
                  showPhoneCode: true,
                  onSelect: (country) {
                    setState(() {
                      selectedCountryFlag = country.flagEmoji;
                      selectedCountryCode = "+${country.phoneCode}";
                    });
                  },
                );
              },
              child: Row(
                children: [
                  Text(selectedCountryFlag, style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_drop_down, size: 20),
                ],
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: TextField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: "Mobile Number",
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timeDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: Container(
        height: 50,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(4),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _selectedTime,
            hint: const Text("Preferred time of the day"),
            items: _timeOptions.map((time) {
              return DropdownMenuItem(
                value: time,
                child: Text(time),
              );
            }).toList(),
            onChanged: (value) {
              setState(() => _selectedTime = value);
            },
          ),
        ),
      ),
    );
  }

  // ==============================================================
  //                      UI HELPERS
  // ==============================================================

  Widget _outlineButton() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => LoginScreen()));
      },
      child: Container(
        width: 150,
        height: 44,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            "Sign Up",
            style: GoogleFonts.aBeeZee(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String txt) {
    return Text(
      txt,
      style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700),
    );
  }

  Widget _whyUsItem({required String title, required String subtitle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          const CircleAvatar(
              radius: 26, backgroundColor: Color(0xFFE0E0E0)),
          const SizedBox(height: 10),
          Text(title,
              style: GoogleFonts.inter(
                  fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text(subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.aBeeZee(fontSize: 14)),
        ],
      ),
    );
  }
}
