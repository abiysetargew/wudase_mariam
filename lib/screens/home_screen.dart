// lib/screens/home_screen.dart
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Your project imports
import 'package:wudase_mariam/services/ad_helper.dart';
import 'package:wudase_mariam/providers/prayer_provider.dart';
import 'package:wudase_mariam/providers/teachings_provider.dart';
import 'package:wudase_mariam/models/article_model.dart';
import 'package:wudase_mariam/models/prayer_model.dart';
import 'package:wudase_mariam/screens/article_detail_screen.dart';
import 'package:wudase_mariam/screens/prayer_content_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _isAdShown = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showInitialAd());
  }

  void _showInitialAd() {
    if (_isAdShown || !AdHelper.showAds) return;

    // A small delay so the ad doesn't feel too intrusive right at launch
    Future.delayed(const Duration(seconds: 3), () {
      // Check if the widget is still in the tree before proceeding
      if (!mounted) return;

      final adHelper = ref.read(adHelperProvider);

      adHelper.loadInterstitialAd(onAdLoaded: () {
        // Check again if the widget is mounted before showing the ad
        if (mounted) {
          adHelper.showInterstitialAd();
          setState(() {
            _isAdShown = true;
          });
        }
      });
    });
  }

  Prayer? _getPrayerForToday(List<Prayer> prayers) {
    final dayOfWeek = DateTime.now().weekday;
    final dayIdMap = {
      1: 'wudase_mariam_monday', 2: 'wudase_mariam_tuesday', 3: 'wudase_mariam_wednesday',
      4: 'wudase_mariam_thursday', 5: 'wudase_mariam_friday', 6: 'wudase_mariam_saturday',
      7: 'wudase_mariam_sunday',
    };
    final todaysId = dayIdMap[dayOfWeek];
    if (todaysId == null) return null;
    try {
      return prayers.firstWhere((p) => p.id == todaysId);
    } catch (e) {
      return prayers.isNotEmpty ? prayers.first : null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final wudaseMariamPrayers = ref.watch(wudaseMariamProvider);
    final Prayer? prayerOfDay = _getPrayerForToday(wudaseMariamPrayers);
    final latestArticle = ref.watch(latestArticleProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text('Wudase Mariam', style: Theme.of(context).appBarTheme.titleTextStyle),
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            pinned: true,
          ),

          // The ad logic runs invisibly. The UI below builds normally.
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  _SectionHeader(title: 'Prayer of the Day'),
                  const SizedBox(height: 16),
                  if (prayerOfDay != null)
                    _ThemedPrayerCard(prayer: prayerOfDay)
                  else
                    const _ThemedErrorCard(message: "Today's prayer is not available."),
                  const SizedBox(height: 32),
                  _SectionHeader(title: 'Latest Teaching'),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          latestArticle.when(
            loading: () => SliverToBoxAdapter(
              child: Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary)),
            ),
            error: (err, stack) => SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: _ThemedErrorCard(message: 'Failed to load teaching.'),
              ),
            ),
            data: (article) {
              if (article == null) {
                return const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: _ThemedErrorCard(message: 'No teachings available at the moment.'),
                  ),
                );
              }
              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 32.0),
                sliver: SliverToBoxAdapter(child: _ThemedLatestArticleCard(article: article)),
              );
            },
          ),
        ],
      ),
    );
  }
}

// --- Helper Widgets ---

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.9),
      ),
    );
  }
}

class _ThemedErrorCard extends StatelessWidget {
  final String message;
  const _ThemedErrorCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.5),
        border: Border.all(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
      ),
    );
  }
}

class _ThemedPrayerCard extends StatefulWidget {
  final Prayer prayer;
  const _ThemedPrayerCard({required this.prayer});

  @override
  State<_ThemedPrayerCard> createState() => _ThemedPrayerCardState();
}

class _ThemedPrayerCardState extends State<_ThemedPrayerCard> with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(vsync: this, duration: const Duration(seconds: 3));
    _shimmerController.repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prayer = widget.prayer;
    final String dayName;
    if (prayer.id.contains('_')) {
      final parts = prayer.id.split('_');
      final name = parts.last;
      dayName = name.isNotEmpty ? '${name[0].toUpperCase()}${name.substring(1)}' : 'Prayer';
    } else {
      dayName = 'Prayer';
    }

    final String displayTitle;
    final amharicContent = prayer.getContent('am');
    if (amharicContent != null) {
      displayTitle = amharicContent.title;
    } else if (prayer.content.isNotEmpty) {
      displayTitle = prayer.content.values.first.title;
    } else {
      displayTitle = "Prayer of the Day";
    }

    final primaryColor = Theme.of(context).colorScheme.primary;
    const Color cardTextColor = Color(0xFFFAF9F6);

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PrayerContentScreen(prayer: prayer))),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [primaryColor, Color.lerp(primaryColor, Colors.black, 0.2)!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15, spreadRadius: 2, offset: const Offset(0, 5)),
          ],
        ),
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _shimmerController,
              builder: (context, child) {
                return Positioned.fill(
                  child: Transform.rotate(
                    angle: 3.14 / 6,
                    child: Transform.translate(
                      offset: Offset(MediaQuery.of(context).size.width * _shimmerController.value * 1.5 - MediaQuery.of(context).size.width, 0),
                      child: Container(
                        width: 100,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.white.withOpacity(0.0), Colors.white.withOpacity(0.2), Colors.white.withOpacity(0.0)],
                            stops: const [0.4, 0.5, 0.6],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            Row(
              children: [
                Icon(Icons.auto_stories_rounded, color: cardTextColor, size: 44),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        dayName.toUpperCase(),
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: cardTextColor.withOpacity(0.7),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        displayTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: cardTextColor,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: cardTextColor.withOpacity(0.7), size: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemedLatestArticleCard extends StatelessWidget {
  final Article article;
  const _ThemedLatestArticleCard({required this.article});

  @override
  Widget build(BuildContext context) {
    final cardColor = Theme.of(context).colorScheme.surface;
    final textColor = Theme.of(context).colorScheme.onSurface;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ArticleDetailScreen(article: article))),
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.15) : Colors.black.withOpacity(0.1)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (article.imageUrl != null && article.imageUrl!.isNotEmpty)
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(image: DecorationImage(image: NetworkImage(article.imageUrl!), fit: BoxFit.cover)),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(0.6), Colors.black.withOpacity(0.0)],
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          article.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 10)],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (article.imageUrl == null || article.imageUrl!.isEmpty)
                      Text(
                        article.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: textColor),
                      ),
                    if (article.imageUrl == null || article.imageUrl!.isEmpty) const SizedBox(height: 8),
                    Text(
                      article.content,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: textColor.withOpacity(0.7), height: 1.5),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('Read More', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: primaryColor, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 6),
                        Icon(Icons.arrow_forward, size: 16, color: primaryColor),
                      ],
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
