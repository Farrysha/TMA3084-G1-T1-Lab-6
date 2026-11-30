import '../models/room_item.dart';

/// Room-type choices for the radio buttons. "All" does not filter.
const List<String> roomTypeOptions = <String>[
  'All',
  'King',
  'Double',
  'Family',
];

/// Facility choices for the checkboxes.
const List<String> facilityOptions = <String>[
  'Wi-Fi',
  'Breakfast',
  'Parking',
  'Swimming pool',
];

/// Lowest and highest values on the price-preference slider.
const double minRoomPrice = 200;
const double maxRoomPrice = 500;

/// Suites shown on the room list. A new list is created per page state
/// so expansion stays local to that visit.
List<RoomItem> createSampleRooms() {
  return <RoomItem>[
    RoomItem(
      name: 'King Room',
      details:
          'A quiet suite with a large bed, breakfast included, and a sea view.',
      bedInfo: '1 King Bed',
      price: 'RM 320',
      nightlyRate: 320,
      roomType: 'King',
      facilities: const <String>['Wi-Fi', 'Breakfast', 'Swimming pool'],
      imageUrl:
          'https://images.unsplash.com/photo-1611892440504-42a792e24d32?auto=format&fit=crop&w=600&q=60',
    ),
    RoomItem(
      name: 'Double Bed Room',
      details: 'Two beds, a city view, and a balcony for longer stays.',
      bedInfo: '2 Single Beds',
      price: 'RM 240',
      nightlyRate: 240,
      roomType: 'Double',
      facilities: const <String>['Wi-Fi', 'Parking'],
      imageUrl:
          'https://images.unsplash.com/photo-1566665797739-1674de7a421a?auto=format&fit=crop&w=600&q=60',
    ),
    RoomItem(
      name: 'Family Room',
      details: 'Two bedrooms, a living room, and a small kitchen.',
      bedInfo: '2 Queen Beds + Sofa Bed',
      price: 'RM 480',
      nightlyRate: 480,
      roomType: 'Family',
      facilities: const <String>[
        'Wi-Fi',
        'Breakfast',
        'Parking',
        'Swimming pool',
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?auto=format&fit=crop&w=600&q=60',
    ),
    RoomItem(
      name: 'City King',
      details: 'A king room above the street, with a work desk and blackout curtains.',
      bedInfo: '1 King Bed',
      price: 'RM 400',
      nightlyRate: 400,
      roomType: 'King',
      facilities: const <String>['Wi-Fi', 'Breakfast', 'Parking'],
      imageUrl:
          'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?auto=format&fit=crop&w=600&q=60',
    ),
  ];
}
