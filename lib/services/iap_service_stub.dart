// Stub IAPService for web — no IAP on web
class IAPService {
  static IAPService? _instance;
  static IAPService get instance => _instance ??= IAPService._();
  IAPService._();

  Future<void> init() async {}
  Future<bool> buy(String productId) async => false;
  Future<bool> buyCoins(String productId) async => false;
  Future<void> restorePurchases() async {}
  String getPrice(String productId) => '—';
  void dispose() {}
}
