class ContinuePlanningItem {
  final String title;
  final String dateRange;
  final String location;
  final int maxHoursPerDay;
  final int popularity;
  final String startDate;

  ContinuePlanningItem({
    required this.title,
    required this.dateRange,
    required this.location,
    required this.maxHoursPerDay,
    required this.popularity,
    required this.startDate,
  });

  factory ContinuePlanningItem.fromJson(Map<String, dynamic> json) {
    final meta = json["itineraryMetadata"] ?? {};

    final start = meta["startDate"] ?? "";
    final formattedDate = _formatDate(start);

    return ContinuePlanningItem(
      title: meta["name"] ?? "Untitled Trip",
      location: meta["name"] ?? "",
      dateRange: formattedDate,
      startDate: formattedDate,

      /// FIXED NULL → INT CRASH
      maxHoursPerDay: (meta["maxHoursPerDay"] is int)
          ? meta["maxHoursPerDay"] ?? 0
          : int.tryParse((meta["maxHoursPerDay"] ?? "0").toString()) ?? 0,

      popularity: (meta["popularity"] is int)
          ? meta["popularity"] ?? 0
          : int.tryParse((meta["popularity"] ?? "0").toString()) ?? 0,
    );
  }

  static String _formatDate(String isoString) {
    if (isoString.isEmpty) return "";
    try {
      final date = DateTime.parse(isoString);
      return "${date.day} ${_month(date.month)} ${date.year}";
    } catch (e) {
      return isoString;
    }
  }

  static String _month(int m) {
    const months = [
      "", "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[m];
  }
}
