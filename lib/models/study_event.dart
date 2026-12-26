/// Represents a scheduled study or exam calendar event.
class StudyEvent {
  final int? id;
  final String title;
  final String description;
  final DateTime eventDate;

  const StudyEvent({
    this.id,
    required this.title,
    required this.description,
    required this.eventDate,
  });

  factory StudyEvent.fromMap(Map<String, dynamic> map) {
    return StudyEvent(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: (map['description'] as String?) ?? '',
      eventDate: DateTime.parse(map['event_date'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'event_date': eventDate.toIso8601String(),
    };
  }
}
