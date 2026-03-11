// lib/screens/main_scaffold.dart - FINAL, NOTIFICATION-FREE VERSION
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

// Your existing project imports
import 'package:wudase_mariam/screens/home_screen.dart';
import 'package:wudase_mariam/screens/prayers_list_screen.dart';
import 'package:wudase_mariam/screens/teachings_screen.dart';
import 'package:wudase_mariam/screens/settings_screen.dart';
import 'package:wudase_mariam/services/ad_helper.dart';

// Use a clear and specific provider name to avoid conflicts.
final mainScaffoldPageIndexProvider = StateProvider<int>((ref) => 0);

// Your widget is a ConsumerStatefulWidget, which is perfect.
class MainScaffold extends ConsumerStatefulWidget {
  const MainScaffold({super.key});

  @override
  ConsumerState<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends ConsumerState<MainScaffold> {
  // Your existing ad variables are untouched.
  BannerAd? _bannerAd;
  bool _isBannerAdReady = false;

  // Your existing list of pages is untouched.
  final List<Widget> _pages = [
    const HomeScreen(),
    const PrayersListScreen(),
    const TeachingsScreen(),
    const SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();

    // --- Correct Ad Loading Logic (Untouched and Preserved) ---
    // This loads the banner ad and sets the state when ready.
    _bannerAd = BannerAd(
      adUnitId: AdHelper.bannerAdUnitId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (_) {
          // Use mounted check for safety
          if (mounted) {
            setState(() {
              _isBannerAdReady = true;
            });
          }
        },
        onAdFailedToLoad: (ad, err) {
          _isBannerAdReady = false;
          ad.dispose();
        },
      ),
    )..load();
    // --- End of Ad Logic ---

    // NO notification code is here. It has been completely removed.
  }

  // The _setupNotifications() function has been completely removed.

  // Your existing dispose method is untouched.
  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  // Your existing build method is untouched.
  @override
  Widget build(BuildContext context) {
    final pageIndex = ref.watch(mainScaffoldPageIndexProvider);
    final primaryThemeColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: IndexedStack(
        index: pageIndex,
        children: _pages,
      ),
      bottomNavigationBar: _ThemedBottomNavBar(
        isAdReady: _isBannerAdReady,
        ad: _bannerAd,
        currentIndex: pageIndex,
        onTap: (index) => ref.read(mainScaffoldPageIndexProvider.notifier).state = index,
        selectedColor: primaryThemeColor,
      ),
    );
  }
}

// =======================================================================
// NO CHANGES NEEDED HERE. This entire widget is untouched and correct.
// =======================================================================
class _ThemedBottomNavBar extends StatelessWidget {
  final bool isAdReady;
  final BannerAd? ad;
  final int currentIndex;
  final Function(int) onTap;
  final Color selectedColor;

  const _ThemedBottomNavBar({
    required this.isAdReady,
    required this.ad,
    required this.currentIndex,
    required this.onTap,
    required this.selectedColor,
  });

  @override
  Widget build(BuildContext context) {
    final navBarColor = Theme.of(context).colorScheme.surface;
    final unselectedColor = Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7);

    return Container(
      decoration: BoxDecoration(
        color: navBarColor,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).brightness == Brightness.dark
                ? selectedColor.withOpacity(0.5)
                : Colors.grey.withOpacity(0.3),
            width: 1.0,
          ),
        ),
      ),
      child: SafeArea(
        bottom: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (AdHelper.showAds && !kIsWeb && isAdReady && ad != null)
              SizedBox(
                width: ad!.size.width.toDouble(),
                height: ad!.size.height.toDouble(),
                child: AdWidget(ad: ad!),
              ),
            SalomonBottomBar(
              currentIndex: currentIndex,
              onTap: onTap,
              selectedItemColor: selectedColor,
              unselectedItemColor: unselectedColor,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              items: [
                SalomonBottomBarItem(icon: const Icon(Icons.home_outlined), activeIcon: const Icon(Icons.home), title: const Text('Home')),
                SalomonBottomBarItem(icon: const Icon(Icons.auto_stories_outlined), activeIcon: const Icon(Icons.auto_stories), title: const Text('Prayers')),
                SalomonBottomBarItem(icon: const Icon(Icons.school_outlined), activeIcon: const Icon(Icons.school), title: const Text('Teachings')),
                SalomonBottomBarItem(icon: const Icon(Icons.settings_outlined), activeIcon: const Icon(Icons.settings), title: const Text('Settings')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
