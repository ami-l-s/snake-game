# AdMob Setup - Nyoka's Trail

## ✅ Successfully Configured!

The app is now running with **Google Mobile Ads SDK 9.3.0** and test ads are working.

## Current Status

### Test Ad Units (Currently Active)
These Google test ad unit IDs are configured in `lib/main.dart`:

```dart
const bannerId = 'ca-app-pub-3940256099942544/6300978111';
const interstitialId = 'ca-app-pub-3940256099942544/1033173712';
const rewardedId = 'ca-app-pub-3940256099942544/5224354917';
```

AdMob App ID in `android/app/src/main/AndroidManifest.xml`:
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-3940256099942544~3347511713"/>
```

### Ad Types Implemented

1. **Banner Ads** - Displayed at bottom of screen
   - Shows when user is not premium
   - Size: 320x50 standard banner
   - Auto-loads on app start

2. **Interstitial Ads** - Full-screen ads
   - Shown during game over/transitions
   - Skippable after a few seconds

3. **Rewarded Video Ads** - For in-game rewards
   - Continue after game over
   - Earn 3 crystals
   - Other bonus rewards

## Testing Ads

### On Your Device
Your test device ID: **B344F4E84E8FF72CFE3F60D4C87C5D69**

You should see test ads labeled "Test Ad" or "Google Test Ads" with lorem ipsum text.

### Expected Behavior
- ✅ Banner ad appears at bottom when game starts
- ✅ Interstitial ad shows on game transitions
- ✅ Rewarded ads can be watched for benefits
- ✅ Ads labeled as "Test" ads

## Before Publishing to Production

### 1. Create Your AdMob Account
1. Go to https://admob.google.com
2. Sign in with your Google account
3. Create a new app or link existing app
4. Create ad units for each ad type

### 2. Replace Test IDs with Production IDs

**In `lib/main.dart`:**
```dart
// Replace these:
const bannerId = 'YOUR-BANNER-AD-UNIT-ID';
const interstitialId = 'YOUR-INTERSTITIAL-AD-UNIT-ID';
const rewardedId = 'YOUR-REWARDED-AD-UNIT-ID';
```

**In `android/app/src/main/AndroidManifest.xml`:**
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY"/>
```

### 3. Set Test Mode to False

**In `assets/www/index.html`:**
```javascript
const TEST_MODE=false; /* set false for release */
```

### 4. Add Test Device IDs (Optional for Internal Testing)

To test with real ads without affecting your AdMob account:

**In `lib/main.dart` add before MobileAds.instance.initialize():**
```dart
MobileAds.instance.updateRequestConfiguration(
  RequestConfiguration(
    testDeviceIds: ['B344F4E84E8FF72CFE3F60D4C87C5D69'],
  ),
);
MobileAds.instance.initialize();
```

## Technical Details

### Dependencies
```yaml
google_mobile_ads: ^9.3.0
```

### Android Configuration
- **Min SDK**: 21
- **Target SDK**: 34
- **AGP Version**: 9.1.1
- **Kotlin Version**: 2.1.0
- **Google Play Billing**: 7.1.1

### Permissions (Already Added)
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="com.android.vending.BILLING" />
```

## Troubleshooting

### Ads Not Showing
1. Check internet connection
2. Verify AdMob IDs are correct
3. Check logcat for error messages: `adb logcat | grep Ads`
4. Ensure device is not on ad blocker/VPN

### "No Fill" Errors
- Normal for test ads occasionally
- Production ads may have higher fill rates
- Check AdMob account settings

### Invalid Ad Unit ID
- Double-check IDs in code match AdMob dashboard
- Ensure no extra spaces or characters

## AdMob Policy Compliance

⚠️ **Important Guidelines:**
- Never click your own ads (use test mode)
- Don't encourage users to click ads
- Place ads naturally, not deceptively
- Follow Google AdMob policies: https://support.google.com/admob/answer/6128543

## Support & Resources

- **AdMob Help**: https://support.google.com/admob
- **Flutter Plugin**: https://pub.dev/packages/google_mobile_ads
- **AdMob Policies**: https://support.google.com/admob/answer/6128543
- **Test Ads**: https://developers.google.com/admob/android/test-ads

## Current Build Info

- **Date**: 2024
- **Flutter**: 3.50.1
- **Dart**: 3.14.0
- **google_mobile_ads**: 9.3.0
- **Build**: Debug APK successfully installed
- **Status**: ✅ Test ads working

---

**Next Steps:**
1. ✅ Test ads are working - confirmed!
2. Create AdMob account and get production IDs
3. Replace test IDs before release
4. Test thoroughly on multiple devices
5. Submit to Google Play Store

Your app is ready for ad monetization! 🎉
