// lib/screens/settings_screen.dart - THE FINAL, STABLE VERSION
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wudase_mariam/providers/theme_provider.dart';
import 'package:wudase_mariam/screens/about_screen.dart';

final fontSizeProvider = StateProvider<double>((ref) => 18.0);

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Correctly watch the working provider
    final currentTheme = ref.watch(appThemeProvider);

    // Your existing, working logic
    String getLanguageName(PrayerLanguage language) {
      switch (language) {
        case PrayerLanguage.english: return 'English';
        case PrayerLanguage.amharic: return 'አማርኛ';
        case PrayerLanguage.tigrigna: return 'ትግርኛ';
        case PrayerLanguage.oromo: return 'Oromiffa';
        case PrayerLanguage.geez: return 'ግዕዝ';
      }
    }
    final visibleLanguages = PrayerLanguage.values.where((lang) => lang != PrayerLanguage.oromo && lang != PrayerLanguage.tigrigna).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        children: [
          // --- THEME SECTION (WITH ALL 4 OPTIONS) ---
          _SettingsCard(
            title: 'Theme',
            child: Column(
              children: [
                RadioListTile<AppTheme>(
                  title: const Text("Phone's Default"),
                  value: AppTheme.system,
                  groupValue: currentTheme,
                  onChanged: (newTheme) => ref.read(appThemeProvider.notifier).state = newTheme!,
                ),
                RadioListTile<AppTheme>(
                  title: const Text('Light'),
                  value: AppTheme.light,
                  groupValue: currentTheme,
                  onChanged: (newTheme) => ref.read(appThemeProvider.notifier).state = newTheme!,
                ),
                RadioListTile<AppTheme>(
                  title: const Text('Dark'),
                  value: AppTheme.dark,
                  groupValue: currentTheme,
                  onChanged: (newTheme) => ref.read(appThemeProvider.notifier).state = newTheme!,
                ),
                RadioListTile<AppTheme>(
                  title: const Text('Sepia / Grey'),
                  value: AppTheme.grey,
                  groupValue: currentTheme,
                  onChanged: (newTheme) => ref.read(appThemeProvider.notifier).state = newTheme!,
                ),
              ],
            ),
          ),

          // --- ALL OTHER SECTIONS ARE PRESERVED ---
          _SettingsCard(
            title: 'Font Size',
            child: Consumer(builder: (context, ref, _) {
              final currentSize = ref.watch(fontSizeProvider);
              return Column(children: [
                Center(child: Text('Sample Text (የጽሑፍ መጠን)', style: TextStyle(fontSize: currentSize))),
                Slider(value: currentSize, min: 14.0, max: 28.0, divisions: 7, label: currentSize.round().toString(), onChanged: (newSize) => ref.read(fontSizeProvider.notifier).state = newSize),
              ]);
            }),
          ),
          _SettingsCard(
            title: 'Prayer Language',
            child: Consumer(builder: (context, ref, _) {
              final currentLanguage = ref.watch(prayerLanguageProvider);
              return Column(children: visibleLanguages.map((language) {
                return RadioListTile<PrayerLanguage>(title: Text(getLanguageName(language)), value: language, groupValue: currentLanguage, onChanged: (newLanguage) => ref.read(prayerLanguageProvider.notifier).setLanguage(newLanguage!));
              }).toList());
            }),
          ),
          _SettingsCard(
            title: 'About',
            child: Column(children: [
              ListTile(title: const Text('About Wudase Mariam'), trailing: const Icon(Icons.arrow_forward_ios), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutScreen()))),
              ListTile(title: const Text('Share App'), trailing: const Icon(Icons.arrow_forward_ios), onTap: () { /* Share functionality */ }),
            ]),
          ),
        ],
      ),
    );
  }
}

// Helper widget for UI consistency
class _SettingsCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SettingsCard({required this.title, required this.child});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const Divider(),
          const SizedBox(height: 8),
          child,
        ]),
      ),
    );
  }
}
