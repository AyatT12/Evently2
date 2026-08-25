import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  String id;
  String title;
  String description;
  DateTime dateTime;
  String eventType;
  bool isFavourite;

  Event({
    this.id = '',
    required this.eventType,
    required this.dateTime,
    required this.title,
    required this.description,
    this.isFavourite = false,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      eventType: json['eventType'] as String? ?? '',
      dateTime: (json['dateTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isFavourite: json['isFavourite'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dateTime': Timestamp.fromDate(dateTime),
      'eventType': eventType,
      'isFavourite': isFavourite,
    };
  }

  Event copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dateTime,
    String? eventType,
    bool? isFavourite,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      eventType: eventType ?? this.eventType,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }
}
