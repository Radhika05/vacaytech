import 'package:flutter/material.dart';

class AdvancedSearchPage extends StatefulWidget {
  const AdvancedSearchPage({super.key});

  @override
  State<AdvancedSearchPage> createState() => _AdvancedSearchPageState();
}

class _AdvancedSearchPageState extends State<AdvancedSearchPage> {
  String selectedDateType = 'creation';
  String selectedStatus = 'All';
  String selectedOwnership = 'All';

  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advance Search'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        leading: const Icon(Icons.menu),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _sectionCard(
              title: 'Customer',
              child: Column(
                children: [
                  _inputRow('Name', 'Customer Name', nameController),
                  const SizedBox(height: 16),
                  _inputRow('Mobile no', 'xxx xxx xxx', mobileController),
                ],
              ),
            ),
            const SizedBox(height: 16),

            _sectionCard(
              title: 'Date',
              child: Column(
                children: [
                  Row(
                    children: [
                      Radio(
                        value: 'creation',
                        groupValue: selectedDateType,
                        onChanged: (val) => setState(() => selectedDateType = val!),
                      ),
                      const Text('Creation Date'),
                      const SizedBox(width: 20),
                      Radio(
                        value: 'itinerary',
                        groupValue: selectedDateType,
                        onChanged: (val) => setState(() => selectedDateType = val!),
                      ),
                      const Text('Itinerary Date'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _dateInputRow('Start Date', startDateController),
                  const SizedBox(height: 12),
                  _dateInputRow('End Date', endDateController),
                  const SizedBox(height: 12),
                  _inputRow('Days', '0', TextEditingController()),
                ],
              ),
            ),
            const SizedBox(height: 16),

            _sectionCard(
              title: 'Destination',
              child: Stack(
                children: [
                  Container(
                    height: 80,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue.shade200),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    top: 10,
                    child: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            _sectionCard(
              title: 'Status / Ownership',
              child: Column(
                children: [
                  _dropdownRow('Status', selectedStatus, [
                    'All', 'Open', 'Closed', 'Pending'
                  ], (val) => setState(() => selectedStatus = val!)),
                  const SizedBox(height: 16),
                  _dropdownRow('Ownership', selectedOwnership, [
                    'All', 'Self', 'Team', 'Admin'
                  ], (val) => setState(() => selectedOwnership = val!)),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFFFFFFFF), // ✅ Changed Search bar color (Green)
        padding: const EdgeInsets.all(12),
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF146AEA),
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () {},
          icon: const Icon(Icons.search, color: Colors.white),
          label: const Text(
            'Search',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      controller.text = "${picked.day.toString().padLeft(2, '0')}/"
          "${picked.month.toString().padLeft(2, '0')}/"
          "${picked.year}";
    }
  }

  Widget _dateInputRow(String label, TextEditingController controller) {
    return Row(
      children: [
        SizedBox(width: 100, child: Text(label)),
        Expanded(
          child: TextField(
            controller: controller,
            readOnly: true,
            decoration: const InputDecoration(
              hintText: 'DD/MM/YYYY',
              suffixIcon: Icon(Icons.calendar_today),
              border: UnderlineInputBorder(),
            ),
            onTap: () => _selectDate(context, controller),
          ),
        ),
      ],
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _inputRow(String label, String hint, TextEditingController controller) {
    return Row(
      children: [
        SizedBox(width: 100, child: Text(label)),
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              border: const UnderlineInputBorder(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _dropdownRow(String label, String value, List<String> items,
      ValueChanged<String?> onChanged) {
    return Row(
      children: [
        SizedBox(width: 100, child: Text(label)),
        Expanded(
          child: DropdownButtonFormField<String>(
            value: value,
            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: onChanged,
            decoration: const InputDecoration(border: UnderlineInputBorder()),
          ),
        ),
      ],
    );
  }
}