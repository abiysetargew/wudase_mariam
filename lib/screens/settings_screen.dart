// lib/screens/settings_screen.dart - THE FINAL, STABLE VERSION
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wudase_mariam/providers/theme_provider.dart';
import 'package:wudase_mariam/screens/about_screen.dart';
import 'package:wudase_mariam/services/notification_service.dart';

final fontSizeProvider = StateProvider<double>((ref) => 18.0);

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _notificationsEnabled = false;

  @override
  void initState() {
    super.initState();
    NotificationService.isReminderEnabled().then((enabled) {
      if (mounted) setState(() => _notificationsEnabled = enabled);
    });
  }

  @override
  Widget build(BuildContext context) {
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
          // --- NOTIFICATIONS SECTION ---
          _SettingsCard(
            title: 'Notifications',
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  title: const Text('Daily Prayer Reminder'),
                  subtitle: const Text('Get reminded at 6:00 AM daily'),
                  value: _notificationsEnabled,
                  onChanged: (value) async {
                    await NotificationService.toggleReminder(value);
                    setState(() => _notificationsEnabled = value);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(value
                              ? 'Daily prayer reminder enabled at 6:00 AM'
                              : 'Daily prayer reminder disabled'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.send_rounded),
                  title: const Text('Send Test Notification'),
                  subtitle: const Text('Fire a notification now to test'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    await NotificationService.showTestNotification();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text(
                            'Test notification sent! Check your notification shade.'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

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
