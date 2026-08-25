import 'package:evently2/features/models/event_type.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EventTypeTab extends StatelessWidget {
  final bool isSelected;
  final EventType eventType;
  const EventTypeTab({
    super.key,
    required this.eventType,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Container(
      padding: EdgeInsets.all(9),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.primary, width: 1.5),
        color: isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        spacing: 12,
        children: [
          FaIcon(
            eventType.icon,
            color: isSelected
                ? theme.colorScheme.surface
                : theme.colorScheme.primary,
          ),
          Text(
            eventType.name,
            style: textTheme.bodyLarge!.copyWith(
              color: isSelected
                  ? theme.colorScheme.surface
                  : theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
