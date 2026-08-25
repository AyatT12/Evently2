import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/models/event.dart';
import 'package:evently2/features/models/event_type.dart';
import 'package:evently2/features/providers/events_provider.dart';
import 'package:evently2/features/ui/main_layout/tabs/home/widgets/events_list_view.dart';
import 'package:evently2/features/ui/main_layout/tabs/home/widgets/home_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  static final List<EventType> _categories = EventType.getEventTypes();

  @override
  Widget build(BuildContext context) {
    final events = context.watch<EventsProvider>();

    return DefaultTabController(
      length: _categories.length,
      child: Column(
        children: [
          HomeHeader(categories: _categories),
          Expanded(
            child: TabBarView(
              children: [
                for (final category in _categories)
                  _CategoryEvents(
                    events: events.eventsForCategory(category.name),
                    isLoading: events.isLoading,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryEvents extends StatelessWidget {
  const _CategoryEvents({required this.events, required this.isLoading});

  final List<Event> events;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (isLoading && events.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (events.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            AppLocalizations.of(context)!.noEventsYet,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      );
    }

    return EventsListView(events: events);
  }
}
