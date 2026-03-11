// lib/services/ad_helper.dart - UPGRADED FOR INTERSTITIAL ADS
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AdHelper {
  // ====================================================================
  //                         MASTER SWITCHES
  // ====================================================================
  static const bool showAds = true;
  static const bool showInterstitialAds = false; // PAUSED: Set to true to show again

  // --- Banner Ad variables ---
  BannerAd? _bottomBannerAd;
  BannerAd? get bottomBannerAd => _bottomBannerAd;

  BannerAd? _inlineBannerAd;
  BannerAd? get inlineBannerAd => _inlineBannerAd;

  // --- Interstitial Ad variable ---
  InterstitialAd? _interstitialAd;

  // --- Ad Unit IDs ---
  static String get bannerAdUnitId {
    if (kIsWeb) return 'ca-app-pub-3940256099942544/6300978111';
    if (kReleaseMode) {
      if (Platform.isAndroid) return 'ca-app-pub-1229031769676783/5490779256';
    }
    return Platform.isAndroid
        ? 'ca-app-pub-3940256099942544/6300978111'
        : 'ca-app-pub-3940256099942544/2934735716';
  }

  static String get interstitialAdUnitId {
    if (kReleaseMode) return 'ca-app-pub-1229031769676783/5804331330';
    return 'ca-app-pub-3940256099942544/1033173712';
  }

  // --- Methods ---
  void loadBottomBannerAd({required VoidCallback onAdLoaded}) {
    if (!showAds) { onAdLoaded(); return; }
    _bottomBannerAd?.dispose();
    _bottomBannerAd = BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => onAdLoaded(),
        onAdFailedToLoad: (ad, err) => ad.dispose(),
      ),
    )..load();
  }

  void loadInlineBannerAd({required VoidCallback onAdLoaded}) {
    if (!showAds) {
      onAdLoaded();
      return;
    }
    _inlineBannerAd?.dispose();
    _inlineBannerAd = BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.largeBanner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          debugPrint('Inline Banner Ad loaded.');
          onAdLoaded();
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          debugPrint('Inline Banner Ad failed to load: $error');
          ad.dispose();
        },
      ),
    )..load();
  }

  void loadInterstitialAd({VoidCallback? onAdLoaded}) {
    if (!showAds || !showInterstitialAds) {
      onAdLoaded?.call();
      return;
    }

    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          onAdLoaded?.call();
        },
        onAdFailedToLoad: (error) => _interstitialAd = null,
      ),
    );
  }

  void showInterstitialAd() {
    if (!showAds || !showInterstitialAds || _interstitialAd == null) return;

    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
      },
    );
    _interstitialAd!.show();
    _interstitialAd = null;
  }

  void dispose() {
    _bottomBannerAd?.dispose();
    _inlineBannerAd?.dispose();
    _interstitialAd?.dispose();
  }
}

final adHelperProvider = Provider<AdHelper>((ref) => AdHelper());
