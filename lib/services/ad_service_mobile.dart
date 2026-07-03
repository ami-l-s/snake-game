import 'dart:async';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdService {
  static AdService? _instance;
  static AdService get instance => _instance ??= AdService._();
  AdService._();

  // ─── Ad Unit IDs ───────────────────────────────────────────────
  // PRODUCTION MODE - Real ad units for live app
  static const String _rewardedAdUnitId =
      'ca-app-pub-9755093615040362/3578094022'; // Real rewarded ad
  static const String _bannerAdUnitId =
      'ca-app-pub-9755093615040362/2664844909'; // Real banner ad
  static const String _interstitialAdUnitId =
      'ca-app-pub-9755093615040362/3578094022'; // Real interstitial ad

  // TEST MODE - Google AdMob Test IDs (commented for production)
  // static const String _rewardedAdUnitId =
  //     'ca-app-pub-3940256099942544/5224354917';
  // static const String _bannerAdUnitId =
  //     'ca-app-pub-3940256099942544/6300978111';
  // static const String _interstitialAdUnitId =
  //     'ca-app-pub-3940256099942544/1033173712';

  RewardedAd? _rewardedAd;
  BannerAd? _bannerAd;
  InterstitialAd? _interstitialAd;
  bool _isBannerAdLoaded = false;

  // ─── Init ──────────────────────────────────────────────────────
  Future<void> init() async {
    await MobileAds.instance.initialize();
    loadRewardedAd();
    loadBannerAd();
    loadInterstitialAd();
  }

  // ─── Rewarded Ad ───────────────────────────────────────────────
  void loadRewardedAd() {
    RewardedAd.load(
      adUnitId: _rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          debugPrint('AdService: Rewarded ad loaded');
        },
        onAdFailedToLoad: (error) {
          _rewardedAd = null;
          debugPrint('AdService: Rewarded ad failed to load: $error');
          Future.delayed(const Duration(seconds: 30), loadRewardedAd);
        },
      ),
    );
  }

  bool get isRewardedAdReady => _rewardedAd != null;

  Future<bool> showRewardedAd() async {
    if (_rewardedAd == null) return false;

    final ad = _rewardedAd!;
    _rewardedAd = null;

    final completer = Completer<bool>();
    bool rewarded = false;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        loadRewardedAd();
        if (!completer.isCompleted) completer.complete(rewarded);
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        loadRewardedAd();
        if (!completer.isCompleted) completer.complete(false);
      },
    );

    await ad.show(
      onUserEarnedReward: (_, __) => rewarded = true,
    );

    return completer.future;
  }

  // ─── Banner Ad ────────────────────────────────────────────────
  void loadBannerAd() {
    _bannerAd?.dispose();
    _bannerAd = BannerAd(
      adUnitId: _bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => _isBannerAdLoaded = true,
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          _bannerAd = null;
          _isBannerAdLoaded = false;
        },
      ),
    )..load();
  }

  bool get isBannerAdReady => _isBannerAdLoaded && _bannerAd != null;
  BannerAd? get bannerAd => _bannerAd;

  // ─── Interstitial ─────────────────────────────────────────────
  void loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: _interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          debugPrint('AdService: Interstitial ad loaded');
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
          debugPrint('AdService: Interstitial ad failed to load: $error');
          Future.delayed(const Duration(seconds: 30), loadInterstitialAd);
        },
      ),
    );
  }

  Future<void> showInterstitialAd() async {
    if (_interstitialAd == null) return;

    final ad = _interstitialAd!;
    _interstitialAd = null;

    final completer = Completer<void>();

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        loadInterstitialAd();
        if (!completer.isCompleted) completer.complete();
      },
      onAdFailedToShowFullScreenContent: (ad, _) {
        ad.dispose();
        loadInterstitialAd();
        if (!completer.isCompleted) completer.complete();
      },
    );

    await ad.show();
    return completer.future;
  }

  // ─── Dispose ──────────────────────────────────────────────────
  void dispose() {
    _rewardedAd?.dispose();
    _bannerAd?.dispose();
    _interstitialAd?.dispose();
  }
}