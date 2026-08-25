import 'package:evently2/l10n/app_localizations.dart';
import 'package:evently2/features/providers/events_provider.dart';
import 'package:evently2/features/ui/main_layout/tabs/home/widgets/events_list_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavouriteTab extends StatelessWidget {
  const FavouriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    final favourites = context.watch<EventsProvider>().favouriteEvents;

    if (favourites.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            AppLocalizations.of(context)!.noFavouriteEvents,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      );
    }

    return SafeArea(child: EventsListView(events: favourites));
  }
}
