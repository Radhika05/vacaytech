import 'dart:async';

import 'package:flutter/material.dart';
import '../../controllers/location_search_controller.dart';
import '../../models/location_model.dart';
import 'SelectPlanOption/select_option_plan.dart';

class PlanVacationPage extends StatefulWidget {
  final String selectedAirport;

  const PlanVacationPage({
    super.key,
    required this.selectedAirport,
  });

  @override
  State<PlanVacationPage> createState() => _PlanVacationPageState();
}

class _PlanVacationPageState extends State<PlanVacationPage> {
  final PageController _pageController = PageController();
  final TextEditingController airportController = TextEditingController();
  final GlobalKey _textFieldKey = GlobalKey();

  String selectedAirport = "";
  int currentPage = 0;

  // Overlay / suggestion state
  OverlayEntry? _overlayEntry;
  List<LocationModel> airportResults = [];
  final LayerLink _layerLink = LayerLink();
  bool isSearching = false;

  // focus & debounce
  final FocusNode _focusNode = FocusNode();
  Timer? _debounce;

  final List<String> images = [
    "assets/images/PlanVacationOne.png",
    "assets/images/PlanVacationTwo.png",
  ];

  final List<String> bigTitles = [
    "Explore the world",
    "Like to explore the world but don’t\nknow where to start?",
  ];

  final List<String> smallSubtitles = [
    "Plan and book travel experiences seamlessly.",
    "Plan and book travel experiences seamlessly.",
  ];

  @override
  void initState() {
    super.initState();
    selectedAirport = widget.selectedAirport;
    airportController.text = selectedAirport;

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        // remove overlay when textfield loses focus
        _removeOverlay();
      } else {
        // if gaining focus and text not empty, show overlay
        if (airportController.text.isNotEmpty) {
          _showOverlay();
        }
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _removeOverlay();
    airportController.dispose();
    _focusNode.removeListener(() {});
    _focusNode.dispose();
    _pageController.dispose();
    super.dispose();
  }

  // create overlay which follows the textfield position
  OverlayEntry _createOverlayEntry() {
    RenderBox renderBox =
    _textFieldKey.currentContext!.findRenderObject() as RenderBox;

    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    return OverlayEntry(
      builder: (context) {
        return Positioned(
         // left: offset.dx-80,
          top: offset.dy + size.height + 4,
          width: size.width+900,
          child: Material(
            elevation: 6,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(12),
            ),
            child: Container(
              constraints: const BoxConstraints(maxHeight: 300),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                const BorderRadius.vertical(bottom: Radius.circular(12)),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: airportResults.isEmpty
                  ? const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  "No results",
                  style: TextStyle(color: Colors.black54),
                ),
              )
                  : ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: airportResults.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = airportResults[index];

                  return ListTile(
                    leading: const Icon(Icons.flight_takeoff, color: Colors.blue),
                    title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(item.subtitle, style: const TextStyle(color: Colors.grey)),
                    onTap: () {
                      airportController.text = item.title;
                      selectedAirport = item.title;

                      _removeOverlay();
                      _focusNode.unfocus();

                      setState(() {});
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  void _showOverlay() {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry();
      Overlay.of(context)?.insert(_overlayEntry!);
    } else {
      _overlayEntry!.markNeedsBuild();
    }
  }

  void _removeOverlay() {
    if (_overlayEntry != null) {
      try {
        _overlayEntry!.remove();
      } catch (_) {}
      _overlayEntry = null;
    }
  }

  // Debounced search using existing LocationSearchController
  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () async {
      if (!mounted) return;

      if (query.trim().isEmpty) {
        airportResults = [];
        isSearching = false;
        _removeOverlay();
        setState(() {});
        return;
      }

      setState(() {
        isSearching = true;
      });

      final controller = LocationSearchController();
      try {
        final results = await controller.search(query);

        if (!mounted) return;
        airportResults = results;
      } catch (e) {
        airportResults = [];
      } finally {
        isSearching = false;
      }

      // show or rebuild overlay
      if (_overlayEntry == null && _focusNode.hasFocus) {
          _showOverlay();
      } else {
        _overlayEntry?.markNeedsBuild();
      }

      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ---------------- APPBAR ----------------
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,

        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Image.asset(
            "assets/images/logo.png",
            width: 20,
            height: 20,
          ),
        ),

        title: Container(
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),

          child: Row(
            children: [
              const Icon(Icons.location_on, color: Colors.blue, size: 22),
              const SizedBox(width: 6),

              // Wrap TextField with CompositedTransformTarget so overlay can follow it
              Expanded(
                child: CompositedTransformTarget(
                  link: _layerLink,
                  child: Container(
                    key: _textFieldKey,
                    child: TextField(
                      focusNode: _focusNode,
                      controller: airportController,
                      onChanged: (value) {
                        selectedAirport = value;
                        _onSearchChanged(value);
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: selectedAirport.isEmpty ? widget.selectedAirport : selectedAirport,
                        hintStyle: TextStyle(color: Colors.grey.shade600),
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 6),

              GestureDetector(
                onTap: () {
                  // focus the field and clear text to start a fresh search
                  airportController.clear();
                  selectedAirport = "";
                  _onSearchChanged(""); // ensure overlay cleared
                  FocusScope.of(context).requestFocus(_focusNode);
                },
                child: const Icon(Icons.search, color: Colors.grey, size: 22),
              ),
            ],
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: const AssetImage("assets/images/profile.png"),
            ),
          ),
        ],
      ),

      // ---------------- BODY ----------------
      body: GestureDetector(
        // tap anywhere to dismiss suggestions
        onTap: () {
          _focusNode.unfocus();
          _removeOverlay();
        },
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: images.length,
              onPageChanged: (index) {
                setState(() => currentPage = index);
              },
              itemBuilder: (context, index) {
                return SizedBox.expand(
                  child: Image.asset(
                    images[index],
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),

            Positioned(
              top: MediaQuery.of(context).size.height * 0.28,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Text(
                    bigTitles[currentPage],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 32,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    smallSubtitles[currentPage],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 25,
              left: 20,
              right: 20,
              child: SizedBox(
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0740B6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SelectOptionPlan(selectedAirport: widget.selectedAirport,),
                      ),
                    );
                  },
                  child: const Text(
                    "PLAN VACATION",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
