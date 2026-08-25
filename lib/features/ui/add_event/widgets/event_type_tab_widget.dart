import 'package:evently2/features/models/event_type.dart';
import 'package:evently2/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class EventTypeTabWidget extends StatelessWidget {
  final bool isSelected;
  final EventType eventType;
  const EventTypeTabWidget({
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
        border: Border.all(color: theme.colorScheme.outline, width: 1),
        color: isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 12,
        children: [
          FaIcon(
            eventType.icon,
            color: isSelected ? AppColors.white : theme.colorScheme.primary,
          ),
          Text(
            eventType.name,
            style: textTheme.bodyLarge!.copyWith(
              color: isSelected ? AppColors.white : theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
