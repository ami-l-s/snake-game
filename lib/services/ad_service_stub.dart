// Stub AdService for web — no ads on web
class AdService {
  static AdService? _instance;
  static AdService get instance => _instance ??= AdService._();
  AdService._();

  Future<void> init() async {}
  void loadRewardedAd() {}
  bool get isRewardedAdReady => false;
  Future<bool> showRewardedAd() async => false;
  void loadBannerAd() {}
  bool get isBannerAdReady => false;
  dynamic get bannerAd => null;
  void loadInterstitialAd() {}
  Future<void> showInterstitialAd() async {}
  void dispose() {}
}
