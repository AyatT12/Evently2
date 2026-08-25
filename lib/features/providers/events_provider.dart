import 'package:flutter/widgets.dart';

import 'package:evently2/features/models/event.dart';
import 'package:evently2/core/utils/firebase_utils.dart';

enum EventsErrorCode { couldNotLoad, couldNotSave }

class EventsProvider extends ChangeNotifier {
  static const String allCategory = 'All';

  List<Event> events = [];
  bool isLoading = false;

  EventsErrorCode? errorCode;

  String? ownerUid;
  bool disposed = false;
  List<Event> eventsForCategory(String category) {
    if (category == allCategory) return events;
    return events.where((e) => e.eventType == category).toList();
  }

  List<Event> get favouriteEvents {
    return events.where((e) => e.isFavourite).toList();
  }

  void syncWithUser(String? uid) {
    if (ownerUid == uid) return;
    ownerUid = uid;

    events = [];
    errorCode = null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (disposed) return;
      if (uid == null) {
        notifyListeners();
      } else {
        getEvents();
      }
    });
  }

  Future<void> getEvents() async {
    isLoading = true;
    errorCode = null;
    safeNotify();

    try {
      events = await FirebaseUtils.getEvents();
    } catch (e) {
      errorCode = EventsErrorCode.couldNotLoad;
      events = [];
    } finally {
      isLoading = false;
      safeNotify();
    }
  }

  Future<bool> addEvent(Event event) async {
    isLoading = true;
    errorCode = null;
    safeNotify();

    try {
      await FirebaseUtils.addEvent(event);
      events = await FirebaseUtils.getEvents();
      return true;
    } catch (e) {
      errorCode = EventsErrorCode.couldNotSave;
      return false;
    } finally {
      isLoading = false;
      safeNotify();
    }
  }

  Future<bool> updateEvent(Event event) async {
    isLoading = true;
    errorCode = null;
    safeNotify();

    try {
      await FirebaseUtils.updateEvent(event);
      events = await FirebaseUtils.getEvents();
      return true;
    } catch (e) {
      errorCode = EventsErrorCode.couldNotSave;
      return false;
    } finally {
      isLoading = false;
      safeNotify();
    }
  }

  Future<bool> deleteEvent(String eventId) async {
    isLoading = true;
    errorCode = null;
    safeNotify();

    try {
      await FirebaseUtils.deleteEvent(eventId);
      events = await FirebaseUtils.getEvents();
      return true;
    } catch (e) {
      errorCode = EventsErrorCode.couldNotSave;
      return false;
    } finally {
      isLoading = false;
      safeNotify();
    }
  }

  Future<bool> toggleFavourite(Event event) async {
    final flipped = event.copyWith(isFavourite: !event.isFavourite);
    return updateEvent(flipped);
  }

  void safeNotify() {
    if (disposed) return;
    notifyListeners();
  }

  @override
  void dispose() {
    disposed = true;
    super.dispose();
  }
}
