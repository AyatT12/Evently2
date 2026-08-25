import 'package:evently2/features/models/event_type.dart';
import 'package:evently2/features/ui/add_event/widgets/event_type_tab.dart';
import 'package:flutter/material.dart';

class EventTypeSelector extends StatelessWidget {
  final List<EventType> eventTypes;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const EventTypeSelector({
    super.key,
    required this.eventTypes,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selected = eventTypes[selectedIndex];

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            isDark ? selected.imagePathDark : selected.imagePathlight,
            isAntiAlias: true,
          ),
        ),
        SizedBox(height: 20),
        SizedBox(
          height: 50,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => GestureDetector(
              onTap: () => onChanged(index),
              child: EventTypeTab(
                eventType: eventTypes[index],
                isSelected: selectedIndex == index,
              ),
            ),
            separatorBuilder: (context, index) => SizedBox(width: 15),
            itemCount: eventTypes.length,
          ),
        ),
      ],
    );
  }
}
