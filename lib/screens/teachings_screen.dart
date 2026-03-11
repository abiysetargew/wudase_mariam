// lib/screens/teachings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wudase_mariam/models/article_model.dart';
import 'package:wudase_mariam/providers/teachings_provider.dart';
import 'package:wudase_mariam/screens/article_detail_screen.dart';

class TeachingsScreen extends ConsumerWidget {
  const TeachingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // This now correctly calls the provider defined in your teachings_provider.dart
    final articlesAsync = ref.watch(allArticlesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Teachings'),
      ),
      body: articlesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'Failed to load teachings.\nPlease check your connection.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        ),
        data: (articles) {
          if (articles.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.article_outlined, size: 60, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No teachings have been posted yet.', style: TextStyle(fontSize: 16)),
                ],
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16.0),
            itemCount: articles.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final article = articles[index];
              return _UpgradedArticleTile(article: article);
            },
          );
        },
      ),
    );
  }
}

class _UpgradedArticleTile extends StatelessWidget {
  const _UpgradedArticleTile({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ArticleDetailScreen(article: article),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: (article.imageUrl != null && article.imageUrl!.isNotEmpty)
                      ? Image.network(
                    article.imageUrl!,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) => (progress == null)
                        ? child
                        : const Center(child: CircularProgressIndicator(strokeWidth: 2.0)),
                    errorBuilder: (context, error, stack) =>
                    const Icon(Icons.image_not_supported_outlined, color: Colors.grey, size: 40),
                  )
                      : Container(
                    color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
                    child: Center(
                        child: Icon(Icons.article_outlined,
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5), size: 40)),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      article.content,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7)),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
