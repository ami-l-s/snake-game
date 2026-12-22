import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

const bannerId = 'ca-app-pub-9755093615040362/2664844909';
const interstitialId = 'ca-app-pub-9755093615040362/3600028028';
const rewardedId = 'ca-app-pub-9755093615040362/3578094022';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Game()));
}

class Game extends StatefulWidget {
  const Game({super.key});
  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  final web = WebViewController();
  late final StreamSubscription<List<PurchaseDetails>> sub;
  BannerAd? banner;
  bool bannerReady = false, premium = false;

  @override
  void initState() {
    super.initState();
    sub = InAppPurchase.instance.purchaseStream.listen(onPurchases);
    web
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF171717))
      ..addJavaScriptChannel('App', onMessageReceived: onMessage)
      ..setOnJavaScriptConfirmDialog(confirmDialog)
      ..setNavigationDelegate(NavigationDelegate(
          onPageFinished: (_) => InAppPurchase.instance.restorePurchases()));
    final p = web.platform;
    if (p is AndroidWebViewController) {
      p.setMediaPlaybackRequiresUserGesture(false);
    }
    web.loadFlutterAsset('assets/www/index.html');
    loadBanner();
  }

  Future<bool> confirmDialog(JavaScriptConfirmDialogRequest r) async =>
      await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(content: Text(r.message), actions: [
                TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
                TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('OK')),
              ])) ??
      false;

  void loadBanner() {
    banner = BannerAd(
      adUnitId: bannerId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => setState(() => bannerReady = true),
        onAdFailedToLoad: (ad, _) => ad.dispose(),
      ),
    )..load();
  }

  void js(String code) => web.runJavaScript(code);

  void onMessage(JavaScriptMessage m) {
    final d = jsonDecode(m.message) as Map<String, dynamic>;
    switch (d['type']) {
      case 'interstitial':
        interstitial();
      case 'rewarded':
        rewarded();
      case 'buy':
        buy(d['id'] as String);
      case 'open':
        launchUrl(Uri.parse(d['url'] as String), mode: LaunchMode.externalApplication);
      case 'premium':
        setState(() => premium = d['on'] as bool);
    }
  }

  void interstitial() {
    void done() => js('_ad(false)');
    InterstitialAd.load(
      adUnitId: interstitialId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (a) { a.dispose(); done(); },
            onAdFailedToShowFullScreenContent: (a, _) { a.dispose(); done(); },
          );
          ad.show();
        },
        onAdFailedToLoad: (_) => done(),
      ),
    );
  }

  void rewarded() {
    var earned = false;
    void done() => js('_ad($earned)');
    RewardedAd.load(
      adUnitId: rewardedId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (a) { a.dispose(); done(); },
            onAdFailedToShowFullScreenContent: (a, _) { a.dispose(); done(); },
          );
          ad.show(onUserEarnedReward: (_, __) => earned = true);
        },
        onAdFailedToLoad: (_) => done(),
      ),
    );
  }

  Future<void> buy(String id) async {
    try {
      final store = InAppPurchase.instance;
      if (await store.isAvailable()) {
        final found = await store.queryProductDetails({id});
        if (found.productDetails.isNotEmpty) {
          final productDetails = found.productDetails.first;
          
          // Check if it's a consumable product (crystal packs)
          if (id.startsWith('coins_pack_')) {
            await store.buyConsumable(
              purchaseParam: PurchaseParam(productDetails: productDetails),
              autoConsume: true,
            );
          } else {
            // Non-consumable: maps, skins, remove_ads, vip
            await store.buyNonConsumable(
              purchaseParam: PurchaseParam(productDetails: productDetails),
            );
          }
          return;
        }
      }
    } catch (e) {
      debugPrint('Purchase failed: $e');
    }
    js('_bought(false)');
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Purchase unavailable')));
    }
  }

  Future<void> onPurchases(List<PurchaseDetails> list) async {
    for (final p in list) {
      if (p.status == PurchaseStatus.purchased) {
        js('_bought(true); _restore(${jsonEncode(p.productID)})');
      } else if (p.status == PurchaseStatus.restored) {
        js('_restore(${jsonEncode(p.productID)})');
      } else if (p.status != PurchaseStatus.pending) {
        js('_bought(false)');
      }
      if (p.pendingCompletePurchase) {
        await InAppPurchase.instance.completePurchase(p);
      }
    }
  }

  @override
  void dispose() {
    sub.cancel();
    banner?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFF171717),
        body: SafeArea(
          child: Column(children: [
            Expanded(child: WebViewWidget(controller: web)),
            if (!premium && bannerReady)
              SizedBox(height: 50, width: 320, child: AdWidget(ad: banner!)),
          ]),
        ),
      );
}
