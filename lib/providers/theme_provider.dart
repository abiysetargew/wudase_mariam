// lib/providers/theme_provider.dart - THE FINAL, STABLE VERSION
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';// --- PRAYER LANGUAGE PROVIDER (Your working version) ---
enum PrayerLanguage { english, amharic, tigrigna, oromo, geez }
final prayerLanguageProvider = StateNotifierProvider<PrayerLanguageNotifier, PrayerLanguage>((ref) {
  return PrayerLanguageNotifier();
});

class PrayerLanguageNotifier extends StateNotifier<PrayerLanguage> {
  PrayerLanguageNotifier() : super(PrayerLanguage.amharic);
  void setLanguage(PrayerLanguage language) {
    state = language;
  }
}

// --- THEME PROVIDER (With System, Light, Dark, Grey) ---
// This enum now includes the 'system' option you wanted.
enum AppTheme { system, light, dark, grey }

// This provider holds the user's choice.
final appThemeProvider = StateProvider<AppTheme>((ref) => AppTheme.system);
