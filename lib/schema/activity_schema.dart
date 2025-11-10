class ActivitySchema {
  final String activity;
  final double availability;
  final String type;
  final int participants;
  final double price;
  final String accessibility;
  final String duration;
  final bool kidFriendly;
  final String link;
  final String key;

  const ActivitySchema({
    required this.activity,
    required this.availability,
    required this.type,
    required this.participants,
    required this.price,
    required this.accessibility,
    required this.duration,
    required this.kidFriendly,
    required this.link,
    required this.key,
  });

  /// Creates an [ActivitySchema] from a JSON map (e.g., `jsonDecode(res.body)`).
  factory ActivitySchema.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'activity': String activity,
        'availability': num availability,
        'type': String type,
        'participants': int participants,
        'price': num price,
        'accessibility': String accessibility,
        'duration': String duration,
        'kidFriendly': bool kidFriendly,
        'link': String link,
        'key': String key,
      } =>
        ActivitySchema(
          activity: activity,
          availability: availability.toDouble(),
          type: type,
          participants: participants,
          price: price.toDouble(),
          accessibility: accessibility,
          duration: duration,
          kidFriendly: kidFriendly,
          link: link,
          key: key,
        ),
      _ => throw FormatException('Invalid JSON structure for ActivitySchema'),
    };
  }
}
