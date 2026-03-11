// lib/services/article_service.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wudase_mariam/models/article_model.dart';

// This is the simple, correct provider for your service.
final articleServiceProvider = Provider<ArticleService>((ref) {
  final client = Supabase.instance.client;
  return ArticleService(client);
});

class ArticleService {
  final SupabaseClient _client;
  ArticleService(this._client);

  Future<List<Article>> getArticles() async {
    try {
      print("--- [DIAGNOSTIC] Step 1: Attempting to fetch from Supabase... ---");

      final List<dynamic> data = await _client
          .from('articles')
          .select()
          .order('created_at', ascending: false);

      print("--- [DIAGNOSTIC] Step 2: Raw data received from Supabase: ---");
      print(data);
      print("---------------------------------------------------------------");

      if (data.isEmpty) {
        print("[DIAGNOSTIC] Step 3: Data is empty. Returning an empty list.");
        return [];
      }

      print("[DIAGNOSTIC] Step 3: Data is not empty. Attempting to convert to Article objects...");

      final articles = data.map((item) => Article.fromJson(item)).toList();

      print("[DIAGNOSTIC] Step 4: Conversion successful. Returning articles.");
      return articles;

    } catch (e) {
      print("--- [DIAGNOSTIC] CRITICAL ERROR CAUGHT in ArticleService: ---");
      print(e.toString());
      print("-------------------------------------------");
      throw Exception('Failed to load articles. Check the debug console for diagnostic logs.');
    }
  }
}
