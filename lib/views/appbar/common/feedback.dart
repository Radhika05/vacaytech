import 'package:flutter/material.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  String selectedCategory = "General";

  final List<String> categories = [
    "General",
    "Bug Report",
    "UI Issue",
    "Feature Request",
    "Performance",
    "Other"
  ];

  final TextEditingController feedbackController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Send Feedback"),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: const BackButton(color: Colors.black),
        centerTitle: true,
      ),
      body: Column(
        children: [

          /// Yellow Info Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: const Color(0xFFF7D34C),
            child: const Text(
              "We take feedback very seriously\n\n"
                  "Tell us what you love and what you want us to improve "
                  "about the app. We also welcome you to suggest some "
                  "features you would like to see in this app.",
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),

          const SizedBox(height: 16),

          /// DropDown
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCategory,
                  isExpanded: true,
                  items: categories.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value!;
                    });
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          /// Feedback Text Box
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 220,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6),
              ),
              child: TextField(
                controller: feedbackController,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Please enter your feedback",
                ),
              ),
            ),
          ),
        ],
      ),

      /// SEND BUTTON
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        color: const Color(0xFF245D8E),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF245D8E),
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () {
            debugPrint("Category: $selectedCategory");
            debugPrint("Feedback: ${feedbackController.text}");
          },
          child: const Text(
            "SEND",
            style: TextStyle(
              fontSize: 16,
              letterSpacing: 1.2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
