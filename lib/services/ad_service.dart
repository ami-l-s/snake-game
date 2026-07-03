<<<<<<< HEAD
export 'ad_service_stub.dart'
    if (dart.library.io) 'ad_service_mobile.dart';
=======
import 'dart:async';
import 'package:startapp_sdk/startapp.dart';
import 'storage_service.dart';

/// Wraps Start.io rewarded video ads.
/// - Auto-shows every 40 s (background timer).
/// - [showRewardedAd] lets screens manually trigger an ad and await the result.
class AdService {
  static AdService? _instance;
  static AdService get instance => _instance ??= AdService._();
  AdService._();

  static const _intervalSeconds = 40;

  final _sdk = StartAppSdk();

  StartAppRewardedVideoAd? _ad;
  Timer? _timer;

  // Set to true while a manual show is in progress — blocks background timer.
  bool _manualShowInProgress = false;

  // Completer resolved by callbacks after a manual show.
  Completer<bool>? _manualCompleter;

  // Tracks whether onVideoCompleted fired before onAdHidden.
  bool _videoCompleted = false;

  // ─── Init ──────────────────────────────────────────────────────
  Future<void> init() async {
    _load();
    _timer = Timer.periodic(
      const Duration(seconds: _intervalSeconds),
      (_) => _showBackground(),
    );
  }

  // ─── Load ──────────────────────────────────────────────────────
  void _load() {
    if (StorageService.instance.isVip) return;

    _sdk.loadRewardedVideoAd(
      // Called when the video finishes playing (before the ad closes).
      onVideoCompleted: () {
        _videoCompleted = true;
      },
      // Called when the ad closes (after show).
      onAdHidden: () {
        final rewarded = _videoCompleted;
        _videoCompleted = false;
        _ad?.dispose();
        _ad = null;

        if (_manualShowInProgress) {
          _manualShowInProgress = false;
          _manualCompleter?.complete(rewarded);
          _manualCompleter = null;
        }

        _load(); // preload next ad
      },
      // Called when the ad fails to display after show() is called.
      onAdNotDisplayed: () {
        _videoCompleted = false;
        _ad?.dispose();
        _ad = null;

        if (_manualShowInProgress) {
          _manualShowInProgress = false;
          _manualCompleter?.complete(false);
          _manualCompleter = null;
        }

        _load();
      },
    ).then((ad) {
      _ad = ad;
    }).onError<StartAppException>((e, _) {
      Future.delayed(const Duration(seconds: 30), _load);
    }).onError((_, __) {
      Future.delayed(const Duration(seconds: 30), _load);
    });
  }

  // ─── Background auto-show ──────────────────────────────────────
  void _showBackground() {
    if (StorageService.instance.isVip) return;
    if (_manualShowInProgress) return; // never interrupt a manual show
    final ad = _ad;
    if (ad == null) return;
    _ad = null;
    ad.show();
    // Background shows don't need reward tracking — callbacks still fire
    // and _load() is called from onAdHidden/onAdNotDisplayed.
  }

  // ─── Manual show ───────────────────────────────────────────────
  bool get isRewardedAdReady => _ad != null && !_manualShowInProgress;

  /// Shows the loaded ad and returns true if the user watched the full video.
  Future<bool> showRewardedAd() async {
    if (StorageService.instance.isVip) return false;

    final ad = _ad;
    if (ad == null) return false;

    // Mark manual show in progress BEFORE calling show() so the background
    // timer cannot steal the ad and callbacks know to resolve the completer.
    _manualShowInProgress = true;
    _manualCompleter = Completer<bool>();
    _videoCompleted = false;
    _ad = null;

    // show() triggers the ad display; result comes via onAdHidden / onAdNotDisplayed.
    await ad.show();

    // Wait for the callback to resolve the completer.
    return _manualCompleter!.future;
  }

  // ─── Dispose ───────────────────────────────────────────────────
  void dispose() {
    _timer?.cancel();
    _ad?.dispose();
  }
}
>>>>>>> 770d176355fc7f40e2a9428765319082ba8a47cb
