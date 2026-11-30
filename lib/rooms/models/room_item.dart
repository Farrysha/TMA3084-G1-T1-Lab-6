/// One bookable suite shown on the room list.
class RoomItem {
  RoomItem({
    required this.name,
    required this.details,
    required this.bedInfo,
    required this.price,
    required this.imageUrl,
    this.roomType = 'King',
    this.nightlyRate = 320,
    this.facilities = const <String>[],
    this.isExpanded = false,
  });

  final String name;
  final String details;
  final String bedInfo;
  final String price;
  final String imageUrl;
  final String roomType;
  final int nightlyRate;
  final List<String> facilities;
  bool isExpanded;
}
