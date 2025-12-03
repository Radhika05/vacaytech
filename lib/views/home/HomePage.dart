import 'dart:async';

import 'package:flutter/material.dart';
import '../../controllers/location_search_controller.dart';
import '../../models/location_model.dart';
import 'PlanVacation.dart';
import 'otp_verification/otp_request_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late LocationSearchController controller;
  List<LocationModel> results = [];
  TextEditingController searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    controller = LocationSearchController();
  }
  @override
  void dispose() {
    // Cancel debounce timer
    _debounce?.cancel();

    // Dispose search controller
    searchController.dispose();

    // Dispose API controller if needed
    // (Only if it holds streams or listeners, but safe to include)
   // controller.dispose(); // Add dispose() inside LocationSearchController if needed

    super.dispose();
  }

  void _onSearch(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 400), () async {
      final apiResults = await controller.search(query);

      if (!mounted) return;

      setState(() {
        results = apiResults;
      });
    });
  }

  void _onSelect(LocationModel item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlanVacationPage(selectedAirport: item.title),
      ),
    );
    searchController.clear();
    results.clear();
    setState(() {});

    // Optionally remove keyboard focus
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        title: const Text(
          "Where do you start from?",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
      ),

      body: Column(
        children: [
          // 🔍 Search TextField
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      onChanged: (query) {
                        _onSearch(query);
                      },
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search airport...",
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      searchController.clear();
                      _onSearch(""); // triggers empty search cleanly
                    },
                    child: Icon(Icons.close, size: 20),
                  ),

                ],
              ),
            ),
          ),

          // 📌 Results List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: results.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = results[index];

                return ListTile(
                  onTap: () => _onSelect(item),
                  title: Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    item.subtitle,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                );
              },
            ),
          ),
          SizedBox(
            height: 50,
          ),
          GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                    const OtpRequestPage()
                    ,
                  ),
                );
              },
              child: Text("for testing otp Request",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),)),
          SizedBox(
            height: 50,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const PlanVacationPage(selectedAirport: 'pune airport'),
            ),
          );
        },
        child: Text("Next"),
      ),
    );
  }
}
