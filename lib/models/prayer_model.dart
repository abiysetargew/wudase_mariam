// lib/models/prayer_model.dart

class Prayer {
  final String id;
  final String category;
  final Map<String, PrayerContent> content;

  const Prayer({
    required this.id,
    required this.category,
    required this.content,
  });

  // THIS IS THE ROBUST `defaultTitle` GETTER.
  // It finds the first title from any language available in the prayer's data.
  String get defaultTitle {
    if (content.isNotEmpty) {
      return content.values.first.title;
    }
    // Final, unlikely fallback.
    return 'Prayer';
  }

  PrayerContent? getContent(String languageCode) {
    return content[languageCode];
  }
}

class PrayerContent {
  final String title;
  final String body;

  const PrayerContent({
    required this.title,
    required this.body,
  });
}
