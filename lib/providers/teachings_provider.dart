// lib/providers/teachings_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wudase_mariam/models/article_model.dart';
import 'package:wudase_mariam/services/article_service.dart';

// This provider fetches ALL articles by calling your service.
// This is the provider your UI screen will use.
final allArticlesProvider = FutureProvider<List<Article>>((ref) {
  final articleService = ref.watch(articleServiceProvider);
  return articleService.getArticles();
});

// This provider efficiently gets only the LATEST article from the list above.
final latestArticleProvider = FutureProvider<Article?>((ref) async {
  final allArticles = await ref.watch(allArticlesProvider.future);
  return allArticles.isNotEmpty ? allArticles.first : null;
});
