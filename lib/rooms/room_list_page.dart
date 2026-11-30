import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import 'booking_form_page.dart';
import 'data/sample_rooms.dart';
import 'models/room_item.dart';
import 'widgets/room_card.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  static const String routeName = '/rooms';

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  final List<RoomItem> _rooms = createSampleRooms();
  final Set<String> _selectedFacilities = <String>{};

  String _roomType = roomTypeOptions.first;
  double _maxPrice = maxRoomPrice;

  List<RoomItem> get _visibleRooms {
    return _rooms.where((RoomItem room) {
      final bool withinBudget = room.nightlyRate <= _maxPrice.round();
      final bool typeMatches =
          _roomType == 'All' || room.roomType == _roomType;
      final bool facilitiesMatch = _selectedFacilities.every(
        room.facilities.contains,
      );
      return withinBudget && typeMatches && facilitiesMatch;
    }).toList();
  }

  void _openBooking(RoomItem room) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => BookingFormPage(room: room),
      ),
    );
  }

  void _toggleFacility(String facility) {
    setState(() {
      if (_selectedFacilities.contains(facility)) {
        _selectedFacilities.remove(facility);
      } else {
        _selectedFacilities.add(facility);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<RoomItem> visible = _visibleRooms;

    return Scaffold(
      backgroundColor: AppTheme.sand,
      body: Column(
        children: <Widget>[
          _header(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              children: <Widget>[
                _preferenceCard(),
                const SizedBox(height: 16),
                Text(
                  visible.length == 1
                      ? '1 room available'
                      : '${visible.length} rooms available',
                  style: const TextStyle(
                    color: AppTheme.mutedInk,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                if (visible.isEmpty)
                  _emptyState()
                else
                  _roomPanels(visible),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    final bool canPop = Navigator.of(context).canPop();

    return GradientBackdrop(
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 20, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  if (canPop)
                    IconButton(
                      tooltip: 'Back',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                      ),
                    )
                  else
                    const SizedBox(width: 12),
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(38),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white.withAlpha(90)),
                    ),
                    child: const Icon(
                      Icons.hotel_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'HOTEL SUITES',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.4,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Select your room',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(left: canPop ? 56 : 12),
                child: Text(
                  'Set a price, type, and facilities, then open a suite.',
                  style: TextStyle(
                    color: Colors.white.withAlpha(210),
                    fontSize: 13.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _preferenceCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppTheme.ink.withAlpha(22),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Room preferences',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppTheme.ink,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Room type',
            style: TextStyle(
              color: AppTheme.ink,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          RadioGroup<String>(
            groupValue: _roomType,
            onChanged: (String? value) {
              if (value == null) {
                return;
              }
              setState(() => _roomType = value);
            },
            child: Wrap(
              children: roomTypeOptions.map((String type) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Radio<String>(value: type),
                    GestureDetector(
                      onTap: () => setState(() => _roomType = type),
                      child: Text(
                        type,
                        style: const TextStyle(
                          color: AppTheme.ink,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Facilities',
            style: TextStyle(
              color: AppTheme.ink,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Wrap(
            children: facilityOptions.map((String facility) {
              final bool selected = _selectedFacilities.contains(facility);
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Checkbox(
                    value: selected,
                    visualDensity: VisualDensity.compact,
                    onChanged: (bool? checked) => _toggleFacility(facility),
                  ),
                  GestureDetector(
                    onTap: () => _toggleFacility(facility),
                    child: Text(
                      facility,
                      style: const TextStyle(
                        color: AppTheme.ink,
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          const Text(
            'Price preference',
            style: TextStyle(
              color: AppTheme.ink,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Up to RM ${_maxPrice.round()} / night',
            style: const TextStyle(
              color: AppTheme.deepTeal,
              fontWeight: FontWeight.w700,
              fontSize: 13.5,
            ),
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppTheme.deepTeal,
              inactiveTrackColor: AppTheme.teal.withAlpha(50),
              thumbColor: AppTheme.gold,
              overlayColor: AppTheme.gold.withAlpha(40),
              valueIndicatorColor: AppTheme.deepTeal,
            ),
            child: Slider(
              value: _maxPrice,
              min: minRoomPrice,
              max: maxRoomPrice,
              divisions: 15,
              label: 'RM ${_maxPrice.round()}',
              onChanged: (double value) => setState(() => _maxPrice = value),
            ),
          ),
        ],
      ),
    );
  }

  Widget _roomPanels(List<RoomItem> visible) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppTheme.ink.withAlpha(22),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        child: ExpansionPanelList(
          elevation: 0,
          materialGapSize: 0,
          expandedHeaderPadding: EdgeInsets.zero,
          dividerColor: AppTheme.sand,
          expandIconColor: AppTheme.teal,
          expansionCallback: (int index, bool isExpanded) {
            setState(() => visible[index].isExpanded = isExpanded);
          },
          children: visible.map((RoomItem room) {
            return buildRoomPanel(
              room: room,
              onReserve: () => _openBooking(room),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      ),
      child: const Text(
        'No rooms match these preferences. Raise the price or clear a facility.',
        textAlign: TextAlign.center,
        style: TextStyle(color: AppTheme.mutedInk, height: 1.4),
      ),
    );
  }
}
