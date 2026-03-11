// lib/screens/article_detail_screen.dart - CORRECTED FOR INLINE ADS

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart'; // <--- NEW IMPORT
import 'package:wudase_mariam/models/article_model.dart';
import 'package:wudase_mariam/services/ad_helper.dart';   // <--- NEW IMPORT

// =================== CHANGE 1: Convert to StatefulWidget ===================
class ArticleDetailScreen extends StatefulWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  // =================== CHANGE 2: Add state variables for the ad ===================
  late final AdHelper _adHelper;
  bool _isInlineAdReady = false;

  @override
  void initState() {
    super.initState();
    _adHelper = AdHelper();
    // Load the inline ad when this screen is opened
    _adHelper.loadInlineBannerAd(onAdLoaded: () {
      if (mounted) {
        setState(() {
          _isInlineAdReady = true;
        });
      }
    });
  }

  @override
  void dispose() {
    // Dispose the ad when the screen is closed to free up resources
    _adHelper.dispose();
    super.dispose();
  }
  // =================================================================================

  @override
  Widget build(BuildContext context) {
    // =================== CHANGE 3: Split content to make space for the ad ===================
    final contentParts = widget.article.content.split('\n\n');
    // This logic safely splits the content. If there's only one paragraph, it goes in the first half.
    final firstHalf = contentParts.length > 1 ? contentParts.sublist(0, contentParts.length ~/ 2).join('\n\n') : widget.article.content;
    final secondHalf = contentParts.length > 1 ? contentParts.sublist(contentParts.length ~/ 2).join('\n\n') : '';
    // ==========================================================================================

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Your SliverAppBar is unchanged and correct.
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            stretch: true,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  (widget.article.imageUrl != null && widget.article.imageUrl!.isNotEmpty)
                      ? Image.network(
                    widget.article.imageUrl!,
                    fit: BoxFit.cover,
                    frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                      if (wasSynchronouslyLoaded) return child;
                      return AnimatedOpacity(
                        opacity: frame == null ? 0 : 1,
                        duration: const Duration(seconds: 1),
                        curve: Curves.easeOut,
                        child: child,
                      );
                    },
                  )
                      : Container(color: Colors.grey.shade400),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.6, 1.0],
                        colors: [Colors.transparent, Colors.black45],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 24.0, 20.0, 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.article.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Divider(color: Colors.grey.shade300),
                  const SizedBox(height: 16),

                  // =================== CHANGE 4: Display content and the ad ===================
                  // Display the first part of the article
                  Text(
                    firstHalf,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 18,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // --- AD PLACEMENT LOGIC ---
                  // Conditionally display the ad here
                  if (AdHelper.showAds && _isInlineAdReady && _adHelper.inlineBannerAd != null)
                    Center(
                      child: SizedBox(
                        width: _adHelper.inlineBannerAd!.size.width.toDouble(),
                        height: _adHelper.inlineBannerAd!.size.height.toDouble(),
                        child: AdWidget(ad: _adHelper.inlineBannerAd!),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Display the rest of the article
                  if (secondHalf.isNotEmpty)
                    Text(
                      secondHalf,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 18,
                        height: 1.6,
                      ),
                    ),
                  // =========================================================================
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
