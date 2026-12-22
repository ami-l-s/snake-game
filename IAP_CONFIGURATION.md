# Nyoka's Trail - Complete IAP Configuration

## Version 10.0.0

This document contains the complete In-App Purchase configuration for Nyoka's Trail with all 53 products.

---

## Overview

- **Total Products**: 53
  - **County Maps**: 46 paid counties (map_1 to map_46)
  - **Additional Products**: 7 (skins, crystals, VIP, remove ads)
- **Free Starting County**: Kisumu (County #0)
- **In-App Purchase Plugin**: in_app_purchase ^3.3.2
- **Google Play Billing**: 7.1.1

---

## 🗺️ County Maps (46 Products)

All county maps are **one-time purchases** at **KSh 150** each.

| # | County Name | Product ID | Type | Price (KSh) |
|---|-------------|------------|------|-------------|
| 0 | Kisumu | FREE | Free starting | 0 |
| 1 | Siaya | `map_1` | One-time | 150 |
| 2 | Homa Bay | `map_2` | One-time | 150 |
| 3 | Kisii | `map_3` | One-time | 150 |
| 4 | Nyamira | `map_4` | One-time | 150 |
| 5 | Migori | `map_5` | One-time | 150 |
| 6 | Busia | `map_6` | One-time | 150 |
| 7 | Vihiga | `map_7` | One-time | 150 |
| 8 | Kakamega | `map_8` | One-time | 150 |
| 9 | Bungoma | `map_9` | One-time | 150 |
| 10 | Kericho | `map_10` | One-time | 150 |
| 11 | Bomet | `map_11` | One-time | 150 |
| 12 | Nandi | `map_12` | One-time | 150 |
| 13 | Uasin Gishu | `map_13` | One-time | 150 |
| 14 | Trans-Nzoia | `map_14` | One-time | 150 |
| 15 | Elgeyo-Marakwet | `map_15` | One-time | 150 |
| 16 | West Pokot | `map_16` | One-time | 150 |
| 17 | Turkana | `map_17` | One-time | 150 |
| 18 | Baringo | `map_18` | One-time | 150 |
| 19 | Nakuru | `map_19` | One-time | 150 |
| 20 | Narok | `map_20` | One-time | 150 |
| 21 | Kajiado | `map_21` | One-time | 150 |
| 22 | Nairobi | `map_22` | One-time | 150 |
| 23 | Kiambu | `map_23` | One-time | 150 |
| 24 | Murang'a | `map_24` | One-time | 150 |
| 25 | Nyandarua | `map_25` | One-time | 150 |
| 26 | Laikipia | `map_26` | One-time | 150 |
| 27 | Samburu | `map_27` | One-time | 150 |
| 28 | Nyeri | `map_28` | One-time | 150 |
| 29 | Kirinyaga | `map_29` | One-time | 150 |
| 30 | Embu | `map_30` | One-time | 150 |
| 31 | Meru | `map_31` | One-time | 150 |
| 32 | Tharaka-Nithi | `map_32` | One-time | 150 |
| 33 | Isiolo | `map_33` | One-time | 150 |
| 34 | Marsabit | `map_34` | One-time | 150 |
| 35 | Machakos | `map_35` | One-time | 150 |
| 36 | Makueni | `map_36` | One-time | 150 |
| 37 | Kitui | `map_37` | One-time | 150 |
| 38 | Taita-Taveta | `map_38` | One-time | 150 |
| 39 | Kwale | `map_39` | One-time | 150 |
| 40 | Mombasa | `map_40` | One-time | 150 |
| 41 | Kilifi | `map_41` | One-time | 150 |
| 42 | Lamu | `map_42` | One-time | 150 |
| 43 | Tana River | `map_43` | One-time | 150 |
| 44 | Garissa | `map_44` | One-time | 150 |
| 45 | Wajir | `map_45` | One-time | 150 |
| 46 | Mandera | `map_46` | One-time | 150 |

---

## 🎨 Additional Products (7 Products)

| Product ID | Product Name | Type | Price (KSh) | Description |
|------------|--------------|------|-------------|-------------|
| `remove_ads` | Remove Ads | One-time | 300 | Remove all banner and interstitial ads |
| `snake_munchies_vip` | VIP Status | One-time | 500 | VIP benefits and exclusive features |
| `coins_pack_10` | 10 Spirit Crystals | Consumable | 50 | Buy 10 crystals for upgrades |
| `coins_pack_100` | 100 Spirit Crystals | Consumable | 400 | Buy 100 crystals for upgrades |
| `skin_1` | Emerald Skin | One-time | 100 | Emerald colored snake skin |
| `skin_2` | Purple Spirit Skin | One-time | 100 | Purple spirit colored snake skin |
| `skin_3` | Golden Skin | One-time | 100 | Golden colored snake skin |

---

## 📱 Google Play Console Setup

### Step 1: Create In-App Products

Go to your app in Google Play Console → Monetize → In-app products

### Step 2: Add All Products

For each product above, create an in-app product with:

1. **Product ID**: Exactly as listed (e.g., `map_1`, `remove_ads`, etc.)
2. **Name**: User-facing name (e.g., "Siaya County Map", "Remove Ads")
3. **Description**: Brief description of what the user gets
4. **Status**: Active (after testing)
5. **Price**: Set in KSh as listed above

### Product Type Selection

- **One-time purchases**: County maps (map_1-46), remove_ads, snake_munchies_vip, skins (skin_1-3)
- **Consumable**: coins_pack_10, coins_pack_100

### Example Configuration for map_1:

```
Product ID: map_1
Name: Siaya County Map
Description: Unlock Siaya County to continue your journey across Kenya
Type: One-time purchase
Price: KSh 150
```

### Example Configuration for coins_pack_10:

```
Product ID: coins_pack_10
Name: 10 Spirit Crystals
Description: Get 10 Spirit Crystals to unlock upgrades and abilities
Type: Consumable
Price: KSh 50
```

---

## 🔧 Technical Implementation

### File Structure

```
assets/www/
├── iap_products.js    # Complete product catalog
├── bridge.js          # Flutter-WebView IAP bridge
└── index.html         # Main game (includes both)
```

### Product Restoration

The app automatically restores purchases on startup. The `_restore(productId)` function in bridge.js handles:

- **remove_ads** → Sets premium flag (removes ads)
- **snake_munchies_vip** → Sets VIP flag
- **skin_1, skin_2, skin_3** → Unlocks respective skins
- **map_1 to map_46** → Unlocks respective counties
- **coins_pack_10, coins_pack_100** → Adds crystals (consumable)

### Code Integration

**In main.dart:**
```dart
// Consumable products (crystal packs) use buyConsumable
if (id.startsWith('coins_pack_')) {
  await store.buyConsumable(
    purchaseParam: PurchaseParam(productDetails: productDetails),
    autoConsume: true,
  );
} else {
  // Non-consumable products
  await store.buyNonConsumable(
    purchaseParam: PurchaseParam(productDetails: productDetails),
  );
}
```

---

## 🧪 Testing

### Test Mode

Currently using **test mode** for purchases. To enable real IAP testing:

1. Add test users in Google Play Console
2. Build and upload to Internal Testing track
3. Install from Play Store on test device
4. Make test purchases (you won't be charged)

### Test Products

Google Play provides test product IDs for initial development:
- `android.test.purchased`
- `android.test.canceled`
- `android.test.item_unavailable`

However, **you must create your actual products** in Play Console before releasing.

---

## 💰 Revenue Calculations

### Maximum Potential Revenue (All Purchases)

- **46 County Maps**: 46 × KSh 150 = **KSh 6,900**
- **Remove Ads**: KSh 300
- **VIP Status**: KSh 500
- **3 Skins**: 3 × KSh 100 = KSh 300
- **Crystal Packs**: Unlimited (consumable)

**Total (excluding crystal packs)**: **KSh 8,000 per user**

### Expected Monetization Strategy

1. **Free-to-play**: Start with Kisumu for free
2. **Gradual unlock**: Players unlock counties as they progress
3. **Bundle options**: Consider creating county bundles (e.g., "Lake Region Bundle")
4. **Crystal sales**: Primary ongoing revenue from consumables
5. **Remove Ads**: Popular one-time purchase
6. **VIP Status**: Premium tier for dedicated players

---

## 🚀 Before Publishing

### Checklist

- [ ] Create all 53 products in Google Play Console
- [ ] Set correct prices in KSh
- [ ] Mark products as Active
- [ ] Test purchases on Internal Testing track
- [ ] Verify purchase restoration works correctly
- [ ] Test consumable purchases (crystal packs)
- [ ] Verify "Remove Ads" actually removes ads
- [ ] Test VIP features work correctly
- [ ] Ensure skins unlock properly
- [ ] Test county map unlocks
- [ ] Review Google Play billing policies
- [ ] Add refund policy in app description

---

## 📋 Google Play Console Quick Import

For faster setup, here's a CSV template for county maps:

```csv
Product ID,Name,Description,Type,Price (KSh)
map_1,Siaya County,Unlock Siaya County to continue your journey,One-time,150
map_2,Homa Bay County,Unlock Homa Bay County to continue your journey,One-time,150
...
```

You can bulk import or use Google Play Console API for faster setup.

---

## 🔐 Security Notes

1. **Server-side verification**: Consider implementing receipt verification on your backend
2. **Obfuscation**: Enable code obfuscation for release builds
3. **ProGuard**: Ensure IAP classes are not obfuscated
4. **License checking**: Implement Google Play Licensing Library

---

## 📞 Support

If users have IAP issues:

1. Check purchase history in Google Play Console
2. Use "Restore Purchases" functionality
3. Verify product IDs match exactly
4. Check Google Play billing service connection
5. Review logcat for error messages

---

## Version History

- **v10.0.0**: Complete IAP implementation with 53 products
  - 46 county maps
  - 7 additional products (skins, crystals, VIP, remove ads)
  - Latest billing library (7.1.1)
  - in_app_purchase plugin 3.3.2

---

**Package**: com.amilabstech.nyokastrail  
**Version**: 10.0.0+10  
**IAP Plugin**: in_app_purchase 3.3.2  
**Billing Library**: 7.1.1  
**Last Updated**: 2024
