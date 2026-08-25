import 'package:evently2/core/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EventType {
  final FaIconData icon;
  final String name;
  final String imagePathlight;
  final String imagePathDark;
  EventType({
    required this.icon,
    required this.name,
    required this.imagePathlight,
    required this.imagePathDark,
  });

  static List<EventType> getEventTypes() {
    return [
      EventType(
        icon: FontAwesomeIcons.compass,
        imagePathlight: "",
        name: "All",
        imagePathDark: "",
      ),
      EventType(
        icon: FontAwesomeIcons.bicycle,
        imagePathlight: Assets.imagesSportLight,
        imagePathDark: Assets.imagesSportDark,
        name: "Sport",
      ),
      EventType(
        icon: FontAwesomeIcons.cakeCandles,
        imagePathlight: Assets.imagesBirthdayLight,
        imagePathDark: Assets.imagesBirthdayDark,
        name: "Birthday",
      ),
      EventType(
        icon: FontAwesomeIcons.handshake,
        imagePathlight: Assets.imagesMeetingLight,
        imagePathDark: Assets.imagesMeetingDark,
        name: "Meeting",
      ),
      EventType(
        icon: FontAwesomeIcons.bookOpen,
        imagePathlight: Assets.imagesBookClubLight,
        imagePathDark: Assets.imagesBookClubDark,
        name: "Book Club",
      ),
    ];
  }

  static EventType byName(String name) {
    final types = getEventTypes();
    if (name == 'All') return types[1];
    return types.firstWhere(
      (type) => type.name == name,
      orElse: () => types[1],
    );
  }

  String imagePath(Brightness brightness) {
    return brightness == Brightness.dark ? imagePathDark : imagePathlight;
  }
}
