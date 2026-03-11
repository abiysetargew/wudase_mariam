// lib/screens/prayer_content_screen.dart - MODIFIED FOR INLINE ADS

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart'; // <--- NEW IMPORT
import 'package:wudase_mariam/models/prayer_model.dart';
import 'package:wudase_mariam/screens/settings_screen.dart';
import 'package:wudase_mariam/providers/theme_provider.dart';
import 'package:wudase_mariam/services/ad_helper.dart'; // <--- NEW IMPORT

// =================== CHANGE 1: Convert to ConsumerStatefulWidget ===================
class PrayerContentScreen extends ConsumerStatefulWidget {
  final Prayer prayer;

  const PrayerContentScreen({super.key, required this.prayer});

  @override
  ConsumerState<PrayerContentScreen> createState() => _PrayerContentScreenState();
}

class _PrayerContentScreenState extends ConsumerState<PrayerContentScreen> {
  // =================== CHANGE 2: Add state for the ad ===================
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
  // =====================================================================

  String _getLanguageCode(PrayerLanguage lang) {
    switch (lang) {
      case PrayerLanguage.amharic: return 'am';
      case PrayerLanguage.tigrigna: return 'ti';
      case PrayerLanguage.oromo: return 'or';
      case PrayerLanguage.geez: return 'gez';
      case PrayerLanguage.english:
      default: return 'en';
    }
  }

  @override
  Widget build(BuildContext context) {
    // This part of your build method is unchanged
    final prayerLanguage = ref.watch(prayerLanguageProvider);
    final double currentFontSize = ref.watch(fontSizeProvider);

    final languageCode = _getLanguageCode(prayerLanguage);
    final prayerContent = widget.prayer.getContent(languageCode);

    final headerStyle = TextStyle(
      fontSize: currentFontSize * 1.2,
      fontWeight: FontWeight.bold,
      height: 1.5,
    );
    final bodyStyle = TextStyle(
      fontSize: currentFontSize,
      height: 1.8,
    );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text(prayerContent?.title ?? "Prayer"),
            pinned: true,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: prayerContent == null
                  ? _buildNotAvailableWidget(context)
              // =================== CHANGE 3: Pass ad state to the content widget ===================
                  : _buildPrayerContent(
                prayerContent,
                headerStyle,
                bodyStyle,
                _isInlineAdReady,
                _adHelper.inlineBannerAd,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =================== CHANGE 4: Update the helper widget to display the ad ===================
  Widget _buildPrayerContent(
      PrayerContent content,
      TextStyle headerStyle,
      TextStyle bodyStyle,
      bool isAdReady,
      BannerAd? ad,
      ) {
    // Split the body text to insert the ad
    final bodyParts = content.body.split('\n\n');
    final firstHalf = bodyParts.length > 1 ? bodyParts.sublist(0, bodyParts.length ~/ 2).join('\n\n') : content.body;
    final secondHalf = bodyParts.length > 1 ? bodyParts.sublist(bodyParts.length ~/ 2).join('\n\n') : '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(content.title, style: headerStyle),
        const SizedBox(height: 24),
        Text(firstHalf, style: bodyStyle),
        const SizedBox(height: 20),

        // --- AD PLACEMENT LOGIC ---
        if (AdHelper.showAds && isAdReady && ad != null)
          Center(
            child: SizedBox(
              width: ad.size.width.toDouble(),
              height: ad.size.height.toDouble(),
              child: AdWidget(ad: ad),
            ),
          ),

        const SizedBox(height: 20),
        if (secondHalf.isNotEmpty) Text(secondHalf, style: bodyStyle),
      ],
    );
  }

  // This helper widget is unchanged.
  Widget _buildNotAvailableWidget(BuildContext context) {
    return const Center(/* ... */);
  }
}
