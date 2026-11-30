import 'package:material_ui/material_ui.dart';

import '../../app_theme.dart';
import '../models/room_item.dart';

/// One room inside the room-list [ExpansionPanelList].
ExpansionPanel buildRoomPanel({
  required RoomItem room,
  required VoidCallback onReserve,
}) {
  return ExpansionPanel(
    canTapOnHeader: true,
    isExpanded: room.isExpanded,
    backgroundColor: Colors.white,
    headerBuilder: (BuildContext context, bool isExpanded) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
        child: Row(
          children: <Widget>[
            _RoomImage(url: room.imageUrl),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    room.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: AppTheme.ink,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    room.roomType,
                    style: const TextStyle(
                      color: AppTheme.teal,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${room.price} / night',
                    style: const TextStyle(
                      color: AppTheme.deepTeal,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
    body: Container(
      width: double.infinity,
      color: AppTheme.sand,
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            room.details,
            style: const TextStyle(
              color: AppTheme.ink,
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Room type',
            style: TextStyle(color: AppTheme.mutedInk, fontSize: 12.5),
          ),
          const SizedBox(height: 2),
          Text(
            room.roomType,
            style: const TextStyle(
              color: AppTheme.deepTeal,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Facilities',
            style: TextStyle(color: AppTheme.mutedInk, fontSize: 12.5),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: room.facilities.map((String facility) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.teal.withAlpha(90)),
                ),
                child: Text(
                  facility,
                  style: const TextStyle(
                    color: AppTheme.teal,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          const Row(
            children: <Widget>[
              Icon(Icons.bed_rounded, size: 18, color: AppTheme.teal),
              SizedBox(width: 6),
              Text(
                'Bed information',
                style: TextStyle(color: AppTheme.mutedInk, fontSize: 12.5),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            room.bedInfo,
            style: const TextStyle(
              color: AppTheme.deepTeal,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: onReserve,
            child: const Text('Reserve this room'),
          ),
        ],
      ),
    ),
  );
}

class _RoomImage extends StatelessWidget {
  const _RoomImage({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Image.network(
        url,
        width: 72,
        height: 72,
        fit: BoxFit.cover,
        errorBuilder: (BuildContext context, Object error, StackTrace? stack) {
          return Container(
            width: 72,
            height: 72,
            color: AppTheme.sand,
            child: const Icon(Icons.hotel_rounded, color: AppTheme.teal),
          );
        },
      ),
    );
  }
}
