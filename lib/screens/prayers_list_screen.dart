// lib/screens/prayers_list_screen.dart - FINAL, BRUTE-FORCE FIX

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wudase_mariam/models/prayer_model.dart';
import 'package:wudase_mariam/providers/prayer_provider.dart';
import 'package:wudase_mariam/screens/settings_screen.dart';
import 'package:wudase_mariam/providers/theme_provider.dart';
import 'package:wudase_mariam/screens/prayer_content_screen.dart';

class PrayersListScreen extends ConsumerWidget {
  const PrayersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: PrayersListView(),
    );
  }
}

class PrayersListView extends ConsumerWidget {
  const PrayersListView({super.key});

  String _getLanguageCode(PrayerLanguage lang) {
    switch (lang) {
      case PrayerLanguage.amharic: return 'am';
      case PrayerLanguage.tigrigna: return 'ti';
      case PrayerLanguage.oromo: return 'or';
      case PrayerLanguage.geez: return 'gez';
      case PrayerLanguage.english: default: return 'en';
    }
  }

  // This function is now ONLY for prayers that are NOT 'yewedase_melakit'
  String _getPrayerTitle({
    required Prayer? prayer,
    required String selectedLanguageCode,
    required String fallbackTitle,
  }) {
    if (prayer == null) return fallbackTitle;
    final content = prayer.getContent(selectedLanguageCode);
    if (content != null && content.title.isNotEmpty) return content.title;
    if (prayer.content.isNotEmpty) return prayer.content.values.first.title;
    return fallbackTitle;
  }

  String _getTranslatedDay(Map<String, String> dayInfo, PrayerLanguage language) {
    switch (language) {
      case PrayerLanguage.amharic:
        return dayInfo['am'] ?? dayInfo['label']!;
      case PrayerLanguage.geez:
        return dayInfo['gez'] ?? dayInfo['label']!;
      default:
        return dayInfo['label']!;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prayerLanguage = ref.watch(prayerLanguageProvider);
    final double currentFontSize = ref.watch(fontSizeProvider);
    final selectedLanguageCode = _getLanguageCode(prayerLanguage);

    final yezewutirPrayers = ref.watch(yezewutirTselotProvider);
    final wudaseMariamPrayers = ref.watch(wudaseMariamProvider);
    final anqetseBirhanPrayers = ref.watch(anqetseBirhanProvider);
    final yewedaseMelakitPrayers = ref.watch(yewedaseMelakitProvider);

    // RESTORED TO ORIGINAL - All prayers are back in the same list.
    final otherPrayers = [...anqetseBirhanPrayers, ...yewedaseMelakitPrayers];

    final wudaseMariamDays = [
      {'id': 'wudase_mariam_sunday',    'day': 'Sunday',    'label': 'Sun', 'am': 'እሑድ', 'gez': 'ሰንበተ ክርስቲያን'},
      {'id': 'wudase_mariam_monday',    'day': 'Monday',    'label': 'Mon', 'am': 'ሰኞ',  'gez': 'ሰኑይ'},
      {'id': 'wudase_mariam_tuesday',   'day': 'Tuesday',   'label': 'Tue', 'am': 'ማክሰኞ','gez': 'ሠሉስ'},
      {'id': 'wudase_mariam_wednesday', 'day': 'Wednesday', 'label': 'Wed', 'am': 'ረቡዕ', 'gez': 'ረቡዕ'},
      {'id': 'wudase_mariam_thursday',  'day': 'Thursday',  'label': 'Thu', 'am': 'ሐሙስ', 'gez': 'ሐሙስ'},
      {'id': 'wudase_mariam_friday',    'day': 'Friday',    'label': 'Fri', 'am': 'ዓርብ',  'gez': 'ዓርብ'},
      {'id': 'wudase_mariam_saturday',  'day': 'Saturday',  'label': 'Sat', 'am': 'ቅዳሜ', 'gez': 'ቀዳሚት ሰንበት'},
    ];

    final wudaseMariamPrayerItems = wudaseMariamDays.map<Prayer?>((dayInfo) {
      try {
        return wudaseMariamPrayers.firstWhere((p) => p.id == dayInfo['id']);
      } catch (e) {
        return Prayer(id: dayInfo['id']!, category: 'wudase_mariam', content: {});
      }
    }).toList();

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('Prayers', style: Theme.of(context).appBarTheme.titleTextStyle),
          backgroundColor: Colors.transparent, elevation: 0, pinned: true, centerTitle: true,
        ),

        if (yezewutirPrayers.isNotEmpty) _SectionHeader(title: "Daily Prayers"),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final prayer = yezewutirPrayers[index];
                return _GlassListTile(
                  prayer: prayer,
                  languageCode: selectedLanguageCode,
                  title: _getPrayerTitle(prayer: prayer, selectedLanguageCode: selectedLanguageCode, fallbackTitle: "Daily Prayer"),
                  currentFontSize: currentFontSize,
                );
              },
              childCount: yezewutirPrayers.length,
            ),
          ),
        ),

        if (wudaseMariamPrayerItems.isNotEmpty) _SectionHeader(title: "Wudase Mariam"),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 160,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: wudaseMariamPrayerItems.length,
              itemBuilder: (context, index) {
                final prayer = wudaseMariamPrayerItems[index];
                final dayInfo = wudaseMariamDays[index];
                final fallback = "Prayer for ${dayInfo['day']}";
                final title = (prayer != null && prayer.content.isNotEmpty)
                    ? _getPrayerTitle(prayer: prayer, selectedLanguageCode: selectedLanguageCode, fallbackTitle: fallback)
                    : fallback;
                return _WudaseMariamCard(
                  prayer: prayer,
                  languageCode: selectedLanguageCode,
                  title: title,
                  dayLabel: _getTranslatedDay(dayInfo, prayerLanguage),
                  currentFontSize: currentFontSize,
                );
              },
            ),
          ),
        ),

        // --- Other Prayers section ---
        if (otherPrayers.isNotEmpty)
          _SectionHeader(title: "Other Prayers"),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final prayer = otherPrayers[index];

                // =================================================================
                //                      THE ONLY FIX THAT MATTERS
                // We identify the prayer and FORCE its title, bypassing everything else.
                // =================================================================
                String finalTitle;
                if (prayer.id.trim().startsWith('yewedase_melakit')) {
                  finalTitle = prayerLanguage == PrayerLanguage.amharic ? 'ይዌድስዋ መላእክት' : "Yewedase Melakit";
                } else {
                  // This is the normal path for "Anketse Brhan" and any other prayer.
                  final fallbackTitle = prayer.category == 'anqetse_birhan' ? "Anketse Brhan" : "Other Prayer";
                  finalTitle = _getPrayerTitle(prayer: prayer, selectedLanguageCode: selectedLanguageCode, fallbackTitle: fallbackTitle);
                }

                return _GlassListTile(
                  prayer: prayer,
                  languageCode: selectedLanguageCode,
                  title: finalTitle, // Use the guaranteed correct title
                  currentFontSize: currentFontSize,
                );
              },
              childCount: otherPrayers.length,
            ),
          ),
        ),

        SliverToBoxAdapter(child: const SizedBox(height: 100)),
      ],
    );
  }
}

// --- ALL HELPER WIDGETS ARE UNCHANGED AND CORRECT ---
class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.9),
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

class _GlassListTile extends StatelessWidget {
  final Prayer? prayer;
  final String languageCode;
  final String title;
  final double currentFontSize;
  const _GlassListTile({required this.prayer, required this.languageCode, required this.title, required this.currentFontSize});
  @override
  Widget build(BuildContext context) {
    final isAvailable = prayer != null && prayer!.getContent(languageCode) != null;
    final textColor = Theme.of(context).colorScheme.onSurface;
    final primaryColor = Theme.of(context).colorScheme.primary;
    final glassColorAvailable = Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.08) : Colors.white.withOpacity(0.4);
    final glassColorUnavailable = Theme.of(context).brightness == Brightness.dark ? Colors.grey.withOpacity(0.08) : Colors.grey.withOpacity(0.2);
    final borderColor = Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Material(
            color: isAvailable ? glassColorAvailable : glassColorUnavailable,
            child: InkWell(
              onTap: isAvailable ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => PrayerContentScreen(prayer: prayer!))) : null,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                decoration: BoxDecoration(border: Border.all(color: borderColor), borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: [
                    Icon(isAvailable ? Icons.auto_stories_outlined : Icons.lock_outline, color: isAvailable ? primaryColor : textColor.withOpacity(0.4), size: 26),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: currentFontSize * 0.95,
                          fontWeight: FontWeight.w600,
                          color: isAvailable ? textColor.withOpacity(0.9) : textColor.withOpacity(0.5),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.arrow_forward_ios, size: 16, color: textColor.withOpacity(0.4)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WudaseMariamCard extends StatelessWidget {
  final Prayer? prayer;
  final String languageCode;
  final String title;
  final String dayLabel;
  final double currentFontSize;

  const _WudaseMariamCard({required this.prayer, required this.languageCode, required this.title, required this.dayLabel, required this.currentFontSize});

  @override
  Widget build(BuildContext context) {
    final isAvailable = prayer != null && prayer!.getContent(languageCode) != null;
    final primaryColor = Theme.of(context).colorScheme.primary;
    final cardTextColor = const Color(0xFF4A371F);
    final unavailableBg = Theme.of(context).colorScheme.surface;
    final unavailableText = Theme.of(context).colorScheme.onSurface;

    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: isAvailable ? LinearGradient(colors: [primaryColor, Color.lerp(primaryColor, Colors.black, 0.1)!], begin: Alignment.topLeft, end: Alignment.bottomRight) : null,
        color: isAvailable ? null : unavailableBg,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isAvailable ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => PrayerContentScreen(prayer: prayer!))) : null,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dayLabel,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: isAvailable ? cardTextColor.withOpacity(0.8) : unavailableText.withOpacity(0.6),
                    fontSize: 13,
                    letterSpacing: 0.3,
                  ),
                ),
                Flexible(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: currentFontSize * 0.85,
                      fontWeight: FontWeight.bold,
                      color: isAvailable ? cardTextColor : unavailableText.withOpacity(0.7),
                      height: 1.2,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
