class OptionItem {
  final int id;
  final String title;
  final String uri;
  final String country;
  final String photoUrl;
  final double latitude;
  final double longitude;
  bool isSelected;

  OptionItem({
    required this.id,
    required this.title,
    required this.uri,
    required this.country,
    required this.photoUrl,
    required this.latitude,
    required this.longitude,
    this.isSelected = false,
  });
}
