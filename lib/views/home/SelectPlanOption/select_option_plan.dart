import 'package:flutter/material.dart';
import '../../../controllers/select_option_controller.dart';
import '../../../models/select_option_model.dart';
import 'cities_selection_view.dart';
import '../itineary_plan/itinerary_summary_page.dart';

class SelectOptionPlan extends StatefulWidget {
  final String selectedAirport;

  const SelectOptionPlan({super.key, required this.selectedAirport});

  @override
  State<SelectOptionPlan> createState() => _SelectOptionPlanState();
}

class _SelectOptionPlanState extends State<SelectOptionPlan> {
  final SelectOptionController controller = SelectOptionController();

  int tabIndex = 2;
  bool bitOfEverything = false;
  late String selectedAirport; // ✅ ADD
  DateTime? selectedDate;

  String _monthName(int month) {
    const date = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    return date[month - 1];
  }

  @override
  void initState() {
    super.initState();

    controller.fetchCitiesFromApi().then((_) {
      setState(() {});
    });

    controller.fetchDeals().then((_) {
      setState(() {});
    });

    controller.fetchThemes().then((_) {
      if (mounted) setState(() {});
    });
    selectedAirport = widget.selectedAirport;
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
      print("Selected Date: $selectedDate");
    }
  }

  List<dynamic> get currentList {
    switch (tabIndex) {
      // case 0:
      //   return controller.attractions;
      // case 1:
      //   return controller.events;
      case 2:
        return controller.date;
      case 3:
        return controller.cities;
      case 4:
        return [];
      case 5:
        return [];
      case 6:
        return controller.place;
      case 7:
        return controller.budget;
      case 8:
        return controller.occupancy;

      default:
        return controller.date;
    }
  }

  //bool get isNextEnabled => currentList.any((e) => e.isSelected);
  bool get isNextEnabled {
    // ✅ Attractions (0) & Events (1) → OPTIONAL
    if (tabIndex == 0 || tabIndex == 1) {
      return true;
    }

    // ✅ DATE TAB (2) → REQUIRED
    if (tabIndex == 2) {
      return selectedDate != null;
    }

    // ✅ CITIES TAB (3) → REQUIRED
    if (tabIndex == 3) {
      return controller.cities.any((e) => e.isSelected);
    }

    // ✅ DEAL TAB (4) → REQUIRED (FIXED)
    if (tabIndex == 4) {
      return controller.selectedDealStatus != null &&
          controller.selectedDealValue != null;
    }

    // ✅ THEME TAB (5)
    if (tabIndex == 5) {
      return controller.selectedThemes.isNotEmpty;
    }

    // ✅ PLACE TAB (6)
    if (tabIndex == 6) {
      return controller.place.isNotEmpty;
    }

    // ✅ BUDGET TAB (7)
    if (tabIndex == 7) {
      return controller.budget.isNotEmpty;
    }

    // ✅ OCCUPANCY TAB (8)
    if (tabIndex == 8) {
      bool hasRating = controller.selectedRating > 0;
      bool hasPropertyType = controller.propertyTypes.any((e) => e.isSelected);
      bool hasPeople = controller.people > 0;
      bool hasRooms = controller.rooms > 0;

      return hasRating || hasPropertyType || hasPeople || hasRooms;
    }

    return false;
  }

  void _selectTab(int idx) {
    setState(() {
      tabIndex = idx;
      bitOfEverything = false;
    });

    // ✅ Force reload and rebuild when Theme is selected
    if (idx == 5) {
      controller.fetchThemes().then((_) {
        if (mounted) {
          setState(() {}); // 🔥 THIS is the key line
        }
      });
    }
  }

  void _toggleItem(OptionItem item) {
    setState(() => controller.toggleSelect(item));
  }

  void _resetCurrent() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Reset current tab?"),
        content: const Text("This will remove all selections in this tab."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              _performReset(); // ✅ Correct call
              Navigator.pop(context);
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  void _performReset() {
    setState(() {
      bitOfEverything = false;

      // Handle normal selectable tabs
      if (tabIndex <= 4) {
        for (final it in currentList) {
          it.isSelected = false;
        }
      }

      // Theme tab
      if (tabIndex == 5) {
        controller.selectedThemes.clear();
      }

      // Place tab
      if (tabIndex == 6) {
        controller.place.clear();
      }

      // Budget tab
      if (tabIndex == 7) {
        controller.budget.clear();
      }

      // Occupancy tab
      if (tabIndex == 8) {
        controller.selectedRating = 0;
        for (final p in controller.propertyTypes) {
          p.isSelected = false;
        }
        controller.rooms = 1;
        controller.people = 1;
      }
    });
  }

  void _onNext() async {
    if (!isNextEnabled) return;

    if (tabIndex < 8) {
      setState(() {
        tabIndex++;

        // ✅ DO NOT reset bitOfEverything blindly
        // Only reset for new tab
        bitOfEverything = false;
      });
    } else {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );

      try {
        controller.selectedDate = selectedDate;
        final response = await controller.submitItinerary();

        if (!mounted) return;
        Navigator.pop(context);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ItinerarySummaryPage(summaryData: response, selectedAirport: widget.selectedAirport, ),
          ),
        );
      } catch (e) {
        if (!mounted) return;
        Navigator.pop(context);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Itinerary creation failed")),
        );
      }
    }
  }

  // void _onNext() {
  //   if (!isNextEnabled) return;
  //
  //   if (tabIndex < 8) {
  //     setState(() {
  //       tabIndex++;
  //       bitOfEverything = false;
  //     });
  //   } else {
  //     _showSummaryDialog();
  //   }
  // }

  void _showSummaryDialog() {
    final selected = [
      "Airport: ${widget.selectedAirport}",
      // ...controller.attractions.where((e) => e.isSelected).map((e) => e.title),
      // ...controller.events.where((e) => e.isSelected).map((e) => e.title),
      ...controller.date,
      ...controller.cities,
      ...controller.Deal,
      ...controller.selectedThemes,
      ...controller.place,
      ...controller.budget,
      ...controller.occupancy,
    ];

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Selected"),
        content: selected.isEmpty
            ? const Text("No items selected.")
            : Wrap(
                spacing: 8,
                runSpacing: 6,
                children: selected
                    .map((s) => Chip(label: Text(s.toString())))
                    .toList(),
              ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  String get titleText {
    switch (tabIndex) {
      // case 0:
      //   return "What kind of attractions do you like?";
      // case 1:
      //   return "What kind of events do you like?";
      case 2:
        return "Select your Date";
      case 3:
        return "Which cities interest you?";
      case 4:
        return "Select your Deal";
      case 5:
        return "Select your Theme";
      case 6:
        return "Select pace of your trip";
      case 7:
        return "Select your Budget";
      case 8:
        return "Select Occupancy";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Row(
          children: [
            _buildLeftMenu(),
            Expanded(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      titleText,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Content area
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: tabIndex == 2
                          ? dateWidget()
                          : tabIndex == 3
                          ? controller.isCitiesLoading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : CitiesSelectionView(
                                    controller: controller,
                                    onChanged: () => setState(() {}),
                                  )
                          : tabIndex == 4
                          ? dealWidget()
                          : tabIndex == 5
                          ? themeWidget()
                          : tabIndex == 6
                          ? placeWidget()
                          : tabIndex == 7
                          ? budgetWidget()
                          : tabIndex == 8
                          ? occupancyWidget()
                          : _buildGridUI(),
                    ),
                  ),

                  const SizedBox(height: 8),
                  _buildOrDivider(),

                  // Next / Finish button
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: isNextEnabled ? _onNext : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isNextEnabled
                              ? const Color(0xFF0740B6)
                              : Colors.grey.shade300,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          tabIndex < 8 ? "NEXT" : "FINISH", // ✅ UPDATED LIMIT
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //-------------------- Widget------
  Widget placeWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Select pace of your trip\n(hours per day)",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 20),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.placeOptions.length,
          // ✅ SOURCE LIST
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            mainAxisExtent: 120,
          ),
          itemBuilder: (context, index) {
            final item = controller.placeOptions[index];
            final String title = item['title'];

            final bool isSelected = controller.place.contains(
              title,
            ); // ✅ SELECTED LIST

            return GestureDetector(
              onTap: () {
                setState(() {
                  controller.place.clear(); // single select
                  controller.place.add(title); // ✅ STORE SELECTION
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF4CAF50) : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF4CAF50)
                        : Colors.grey.shade300,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFFEFF5EF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        item['icon'],
                        size: 28,
                        color: const Color(0xFF4CAF50),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "(${item['subtitle']})",
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected ? Colors.white70 : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget budgetWidget() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.budgetOptions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisExtent: 120,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        final item = controller.budgetOptions[index];
        final String title = item['title'];

        final bool isSelected = controller.budget.contains(title);

        return GestureDetector(
          onTap: () {
            setState(() {
              controller.budget.clear();
              controller.budget.add(title);
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? Colors.green : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected ? Colors.green : Colors.grey.shade300,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item['icon'], color: Colors.green, size: 30),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
                Text(
                  item['subtitle'],
                  style: TextStyle(
                    fontSize: 12,
                    color: isSelected ? Colors.white70 : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget occupancyWidget() {
    // Load API data if empty
    if (controller.starRatings.isEmpty && controller.propertyTypes.isEmpty) {
      controller.fetchOccupancyOptions().then((_) {
        if (mounted) setState(() {});
      });
      return const Center(child: CircularProgressIndicator());
    }

    // --------- KEEP OCCUPANCY LIST IN SYNC ----------
    controller.occupancy.clear();

    if (controller.selectedRating > 0) {
      controller.occupancy.add("Rating: ${controller.selectedRating} Star");
    }

    controller.occupancy.addAll(
      controller.propertyTypes.where((e) => e.isSelected).map((e) => e.name),
    );

    controller.occupancy.add("Rooms: ${controller.rooms}");
    controller.occupancy.add("People: ${controller.people}");

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ================= RATING =================
          const Text(
            "Rating",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(5, (index) {
                int rating = index + 1;
                bool selected = controller.selectedRating == rating;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      controller.selectedRating = rating;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: selected ? Colors.amber : Colors.grey.shade400,
                      ),
                      color: selected
                          ? Colors.amber.withOpacity(0.1)
                          : Colors.white,
                    ),
                    child: Row(
                      children: [
                        Text(
                          rating.toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: selected ? Colors.amber : Colors.black,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.star,
                          size: 16,
                          color: selected ? Colors.amber : Colors.black,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 24),

          // ================= PROPERTY TYPE =================
          const Text(
            "Property Type",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),

          Column(
            children: controller.propertyTypes.map((type) {
              return CheckboxListTile(
                value: type.isSelected,
                onChanged: (_) {
                  setState(() {
                    controller.togglePropertyType(type);
                  });
                },
                activeColor: const Color(0xFFF4C430),
                title: Text(type.name),
                controlAffinity: ListTileControlAffinity.leading,
              );
            }).toList(),
          ),

          const SizedBox(height: 24),

          // ================= ROOMS =================
          const Text(
            "Rooms",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),

          _counterSection(
            value: controller.rooms,
            onMinus: () {
              if (controller.rooms > 1) {
                setState(() => controller.rooms--);
              }
            },
            onPlus: () {
              setState(() => controller.rooms++);
            },
          ),

          const SizedBox(height: 24),

          // ================= PEOPLE =================
          const Text(
            "People",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),

          _counterSection(
            value: controller.people,
            onMinus: () {
              if (controller.people > 1) {
                setState(() => controller.people--);
              }
            },
            onPlus: () {
              setState(() => controller.people++);
            },
          ),
        ],
      ),
    );
  }

  // ------- Counter UI builder -------
  Widget dateWidget() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: InkWell(
        onTap: _pickDate,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 80,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              // ✅ SAME BACKGROUND ALWAYS
              borderRadius: BorderRadius.circular(16),
              // border: Border.all(
              //   color: selectedDate == null
              //       ? Colors.grey.shade300
              //       : Colors.blue, // subtle highlight instead of full blue bg
              //   width: 1.2,
              // ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6EDFF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.calendar_month_rounded,
                    color: selectedDate == null
                        ? Colors.blue
                        : Colors.blueAccent,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Travel Date",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        selectedDate == null
                            ? "Tap to choose your date"
                            : "${selectedDate!.day} ${_monthName(selectedDate!.month)} ${selectedDate!.year}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.grey.shade600,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _counterSection({
    required int value,
    required VoidCallback onMinus,
    required VoidCallback onPlus,
  }) {
    return Row(
      children: [
        _counterButton(Icons.remove, onMinus),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            value.toString(),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        _counterButton(Icons.add, onPlus),
      ],
    );
  }

  Widget _counterButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }

  // Small reusable +/- button
  //   Widget _counterButton({required IconData icon, required VoidCallback onTap}) {
  //     return InkWell(
  //       onTap: onTap,
  //       borderRadius: BorderRadius.circular(8),
  //       child: Container(
  //         width: 32,
  //         height: 32,
  //         decoration: BoxDecoration(
  //           borderRadius: BorderRadius.circular(8),
  //           border: Border.all(color: Colors.grey.shade400),
  //         ),
  //         child: Icon(
  //           icon,
  //           size: 18,
  //         ),
  //       ),
  //     );
  //   }

  Widget themeWidget() {

    // ✅ SHOW LOADER UNTIL API COMPLETES
    // if (controller.isThemeLoading) {
    //   return const Center(
    //     child: CircularProgressIndicator(),
    //   );
    // }
    //
    // // ✅ SHOW EMPTY MESSAGE ONLY AFTER LOADING FINISHED
    // if (controller.theme.isEmpty) {
    //   return const Center(
    //     child: Text(
    //       "No themes available",
    //       style: TextStyle(fontSize: 16, color: Colors.grey),
    //     ),
    //   );
    // }

    return GridView.builder(
      itemCount: controller.theme.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 100,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final themeName = controller.theme[index];
        final isSelected = controller.selectedThemes.contains(themeName);

        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                controller.selectedThemes.remove(themeName);
              } else {
                controller.selectedThemes.add(themeName);
              }
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFE8F0FF) : Colors.white,
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey.shade300,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                themeName,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.blue : Colors.black87,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget dealWidget() {
    return StatefulBuilder(
      builder: (context, localSetState) {
        final dealStatuses = controller.dealStatuses;

        final List<String> dealNames = controller.selectedDealStatus == null
            ? []
            : controller.getDealNamesForStage(controller.selectedDealStatus!);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Deal Status",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            // ================= STATUS DROPDOWN =================
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: controller.selectedDealStatus,
                  hint: const Text("Select Status"),
                  isExpanded: true,
                  items: dealStatuses.map((stage) {
                    return DropdownMenuItem<String>(
                      value: stage,
                      child: Text(stage),
                    );
                  }).toList(),
                  onChanged: (value) {
                    localSetState(() {
                      controller.selectedDealStatus = value;

                      // ✅ IMPORTANT: reset deal name when status changes
                      controller.selectedDealValue = null;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Deal Name",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),

            // ================= DEAL NAME DROPDOWN =================
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: controller.selectedDealValue,
                  hint: const Text("Select Deal Name"),
                  isExpanded: true,

                  // ✅ Rebuild list dynamically based on status
                  items: dealNames.map((name) {
                    return DropdownMenuItem<String>(
                      value: name,
                      child: Text(name),
                    );
                  }).toList(),

                  onChanged: (value) {
                    localSetState(() {
                      controller.selectedDealValue = value;
                    });
                    setState(() {

                    });
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildGridUI() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: currentList.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 120,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
      ),
      itemBuilder: (_, index) {
        final item = currentList[index];
        return GestureDetector(
          onTap: () => _toggleItem(item),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: item.isSelected ? const Color(0xFFFFF0F0) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: item.isSelected
                    ? Colors.redAccent
                    : Colors.grey.shade300,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: item.isSelected
                        ? Colors.redAccent.withOpacity(0.12)
                        : Colors.pink.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.layers,
                    color: item.isSelected ? Colors.redAccent : Colors.pink,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  item.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: item.isSelected ? Colors.redAccent : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLeftMenu() {
    return Container(
      width: 90,
      color: const Color(0xFFF6F8FF),
      child: Column(
        children: [
          const SizedBox(height: 16),
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  //   _sideNavItem(Icons.attractions, "Attractor", 0),
                  // const SizedBox(height: 20),
                  // _sideNavItem(Icons.event_available, "Events", 1),
                  const SizedBox(height: 20),
                  _sideNavItem(Icons.calendar_today, "Select Date", 2),
                  const SizedBox(height: 20),
                  _sideNavItem(Icons.location_city, "Cities", 3),
                  const SizedBox(height: 20),
                  _sideNavItem(Icons.discount_outlined, "Deal", 4),
                  const SizedBox(height: 20),
                  _sideNavItem(Icons.color_lens, "Theme", 5),
                  const SizedBox(height: 20),
                  _sideNavItem(Icons.location_city, "place", 6),
                  const SizedBox(height: 20),
                  _sideNavItem(Icons.discount_outlined, "budget", 7),
                  const SizedBox(height: 20),
                  _sideNavItem(Icons.people, "occupancy", 8),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: TextButton(
              onPressed: _resetCurrent,
              child: const Text(
                "RESET",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sideNavItem(IconData icon, String label, int index) {
    final bool active = index == tabIndex;

    return InkWell(
      onTap: () => _selectTab(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 230),
        width: 70,
        // ✅ FIXED WIDTH to stop expansion
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active ? Colors.blue : Colors.grey.shade300,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 24,
              color: active ? Colors.white : Colors.grey.shade600,
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: 60,
              child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2, // ✅ prevents overflow
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: active ? Colors.white : Colors.grey.shade600,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Divider(color: Colors.grey.shade300, thickness: 1),
              ),
              const SizedBox(width: 8),
              Text("or", style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(width: 8),
              Expanded(
                child: Divider(color: Colors.grey.shade300, thickness: 1),
              ),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: bitOfEverything,
                onChanged: (v) {
                  setState(() {
                    bitOfEverything = v ?? false;
                    for (final it in currentList) {
                      it.isSelected = bitOfEverything;
                    }
                  });
                },
              ),
              const Text(
                "Bit of Everything",
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
