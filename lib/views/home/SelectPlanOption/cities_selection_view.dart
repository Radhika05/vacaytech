// ✅ FULLY OPTIMIZED CitiesSelectionView
// - Grouped by country
// - Horizontal scroll per country
// - Network image with loader & error handling
// - Suggestion search retained

import 'package:flutter/material.dart';
import '../../../controllers/select_option_controller.dart';
import '../../../models/select_option_model.dart';

class CitiesSelectionView extends StatefulWidget {
  final SelectOptionController controller;
  final VoidCallback? onChanged;

  const CitiesSelectionView({
    super.key,
    required this.controller,
    this.onChanged,
  });

  @override
  State<CitiesSelectionView> createState() => _CitiesSelectionViewState();
}

class _CitiesSelectionViewState extends State<CitiesSelectionView> {
  final TextEditingController searchController = TextEditingController();
  List<OptionItem> suggestions = [];

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        suggestions = []; // show all cities
      } else {
        suggestions = widget.controller.cities
            .where((c) => c.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _selectSuggestion(OptionItem city) {
    setState(() {
      widget.controller.toggleSelect(city);
      searchController.text = city.title;
      suggestions = [];
    });
    widget.onChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    // ✅ THIS decides what cities will be displayed (all or filtered)
    final List<OptionItem> cities = suggestions.isEmpty
        ? widget.controller.cities
        : suggestions;
    //final cities = widget.controller.cities;

    if (cities.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    // ✅ GROUP BY COUNTRY
    final Map<String, List<OptionItem>> groupedCities = {};
    for (var city in cities) {
      groupedCities.putIfAbsent(city.country, () => []).add(city);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // SEARCH BAR
        TextField(
          controller: searchController,
          onChanged: _onSearchChanged,
          decoration: InputDecoration(
            hintText: "Search city...",
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        // if (suggestions.isNotEmpty)
        //   Container(
        //     margin: const EdgeInsets.only(top: 6),
        //     decoration: BoxDecoration(
        //       color: Colors.white,
        //       borderRadius: BorderRadius.circular(12),
        //       boxShadow: [
        //         BoxShadow(
        //           color: Colors.black.withOpacity(0.1),
        //           blurRadius: 8,
        //         ),
        //       ],
        //     ),
        //     child: SizedBox(
        //       height: 200,
        //       child: ListView.separated(
        //         itemCount: suggestions.length,
        //         separatorBuilder: (_, __) => const Divider(height: 1),
        //         itemBuilder: (context, index) {
        //           final city = suggestions[index];
        //           return ListTile(
        //             title: Text(city.title),
        //             subtitle: Text(city.country),
        //             onTap: () => _selectSuggestion(city),
        //           );
        //         },
        //       ),
        //     ),
        //   ),

        const SizedBox(height: 16),

        // ✅ COUNTRY SECTIONS
        Expanded(
          child: ListView.builder(
            itemCount: groupedCities.keys.length,
            itemBuilder: (context, index) {
              final country = groupedCities.keys.elementAt(index);
              final countryCities = groupedCities[country]!;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      country,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 190,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: countryCities.length,
                      itemBuilder: (context, i) {
                        return _cityCard(countryCities[i]);
                      },
                    ),
                  ),

                  const SizedBox(height: 12),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  // ✅ CITY CARD WITH NETWORK IMAGE + LOADER
  Widget _cityCard(OptionItem city) {
    final isSelected = city.isSelected;

    return Container(

      width: 180,
      margin: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: () {
          setState(() => widget.controller.toggleSelect(city));
          widget.onChanged?.call();
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? Colors.blue : Colors.grey.shade300,
            ),
            color: isSelected ? Colors.blue.shade50 : Colors.white,
          ),
          child: Column(
            children: [
              Spacer(),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                  child: SizedBox(
                    height: 100,
                    width: double.infinity,
                    child:
                    Image.network(
                      city.photoUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                      errorBuilder: (_, __, ___) {
                        return Container(
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.image_not_supported, size: 40),
                        );
                      },
                    )
                ,
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.all(5),
                child: Column(
                  children: [
                    Text(
                      city.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      city.country,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),

            ],
          ),
        ),
      ),
    );
  }
}
