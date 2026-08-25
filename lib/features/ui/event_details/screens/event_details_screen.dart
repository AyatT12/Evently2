import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/models/event.dart';
import 'package:evently2/features/models/event_type.dart';
import 'package:evently2/features/providers/events_provider.dart';
import 'package:evently2/core/utils/app_assets.dart';
import 'package:evently2/core/utils/app_colors.dart';
import 'package:evently2/core/utils/app_routes.dart';
import 'package:evently2/core/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final eventArg = ModalRoute.of(context)!.settings.arguments as Event;

    final event = context.watch<EventsProvider>().events.firstWhere(
      (e) => e.id == eventArg.id,
      orElse: () => eventArg,
    );

    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isDark = theme.brightness == Brightness.dark;
    final iconBgColor = isDark
        ? theme.colorScheme.primary.withValues(alpha: 0.06)
        : AppColors.white;

    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: Text(l10n.eventTitle, style: theme.textTheme.titleLarge),
        actions: [
          Container(
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: Image.asset(Assets.editIcon),
              onPressed: () => Navigator.of(
                context,
              ).pushNamed(AppRoutes.addEvent, arguments: event),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: Image.asset(Assets.deleteIcon),
              onPressed: () => _confirmDelete(context, event),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                EventType.byName(event.eventType).imagePath(theme.brightness),
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              event.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _InfoRow(
              icon: Icons.calendar_month_outlined,
              title: DateFormat('d MMMM y').format(event.dateTime),
              subtitle: DateFormat('hh:mm a').format(event.dateTime),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.description,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                event.description,
                style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, Event event) async {
    final l10n = AppLocalizations.of(context)!;
    final events = context.read<EventsProvider>();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteEvent),
        content: Text(l10n.deleteEventConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final success = await events.deleteEvent(event.id);
    if (success && context.mounted) {
      Navigator.of(context).pop();
    }
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark
            ? theme.colorScheme.primary.withValues(alpha: 0.06)
            : AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: theme.colorScheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: isDark ? theme.colorScheme.primary : AppColors.black,
                  ),
                ),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
