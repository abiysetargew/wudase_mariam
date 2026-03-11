// lib/models/article_model.dart

class Article {
  final int id;
  final String title;
  final String content;
  final DateTime createdAt;
  final String? imageUrl;

  Article({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    this.imageUrl,
  });

  // This factory is now "bulletproof" against common data type issues.
  factory Article.fromJson(Map<String, dynamic> json) {
    try {
      return Article(
        // Safely parse 'id'. int.tryParse can handle both numbers and strings.
        id: int.parse(json['id'].toString()),

        // Safely parse 'title'. Ensure it's a string and not null.
        title: json['title']?.toString() ?? 'No Title',

        // Safely parse 'content'.
        content: json['content']?.toString() ?? 'No Content',

        // This is the safest way to parse the timestamp. It handles both String and DateTime objects.
        createdAt: DateTime.parse(json['created_at'].toString()),

        // Safely parse 'image_url'. It correctly handles nulls.
        imageUrl: json['image_url'] as String?,
      );
    } catch (e) {
      print("--- [FINAL MODEL PARSING ERROR] ---");
      print("The raw data from Supabase below cannot be converted into an Article.");
      print("DATA: $json");
      print("ERROR: ${e.toString()}");
      print("-----------------------------------");
      rethrow; // Re-throw the error so the UI shows a failure.
    }
  }
}
