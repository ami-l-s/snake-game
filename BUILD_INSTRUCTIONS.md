# Build Instructions - Nyoka's Trail

## Prerequisites
- Flutter SDK 3.x installed
- Android Studio or Android SDK command-line tools
- For release builds: Java 17+ and proper signing configuration

## Quick Start

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Connect Android Device or Start Emulator
```bash
# Check connected devices
flutter devices

# Or start an emulator
flutter emulators --launch <emulator_id>
```

### 3. Run in Debug Mode
```bash
flutter run
```

## Building for Release

### Build APK (for testing)
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Build App Bundle (for Google Play Store)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

## Important Configuration Changes Before Release

### 1. Update AdMob IDs
In `lib/main.dart`, replace test IDs with your production AdMob IDs:
```dart
const bannerId = 'YOUR_BANNER_AD_UNIT_ID';
const interstitialId = 'YOUR_INTERSTITIAL_AD_UNIT_ID';
const rewardedId = 'YOUR_REWARDED_AD_UNIT_ID';
```

In `android/app/src/main/AndroidManifest.xml`, replace the AdMob App ID:
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="YOUR_ADMOB_APP_ID"/>
```

### 2. Disable Test Mode
In `assets/www/index.html`, change:
```javascript
const TEST_MODE=false; /* set false for release */
```

### 3. Configure App Signing
Create `android/key.properties`:
```properties
storePassword=YOUR_KEYSTORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=YOUR_KEY_ALIAS
storeFile=path/to/your/keystore.jks
```

Update `android/app/build.gradle.kts` to use the signing config (refer to Flutter documentation).

### 4. Update Version
In `pubspec.yaml`:
```yaml
version: 1.0.0+1  # Update as needed
```

## Testing

### Test on Device
```bash
# Debug mode
flutter run

# Profile mode (performance testing)
flutter run --profile

# Release mode
flutter run --release
```

### Test AdMob Integration
- Test ads will show automatically in debug builds
- For production ads, you must deploy to a release build
- Use test devices for production ad testing to avoid policy violations

## Troubleshooting

### "Gradle build failed"
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### "Insufficient permissions"
Check that `AndroidManifest.xml` has:
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="com.android.vending.BILLING" />
```

### App icon not showing
Ensure `nyoka_logo.png` has been copied to all mipmap folders, or regenerate:
```bash
# Using flutter_launcher_icons package (optional)
flutter pub add dev:flutter_launcher_icons
# Configure and run icon generation
```

## File Structure
```
nyokas_trail/
├── android/              # Android platform code
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml
│   │   │   ├── kotlin/com/amilabstech/nyokastrail/MainActivity.kt
│   │   │   └── res/
│   │   │       └── mipmap-*/ic_launcher.png
│   │   └── build.gradle.kts
├── assets/
│   └── www/              # WebView game content
│       ├── index.html    # Main game code
│       ├── bridge.js     # Flutter-WebView bridge
│       ├── images/       # Including nyoka_logo.png
│       └── video/        # Including LOGO INTRO.mp4
├── lib/
│   └── main.dart         # Flutter wrapper app
└── pubspec.yaml          # Dependencies
```

## Key Changes Made
1. ✅ Restart button added to game over screen
2. ✅ Game elements made larger (cell size 25→32)
3. ✅ App icon set to nyoka_logo.png
4. ✅ Video reference updated to "LOGO INTRO.mp4"
5. ✅ Android platform fully configured
6. ✅ Google Play Billing version 7.1.1 added
7. ✅ Test AdMob ads configured and working
8. ✅ Package name updated to com.amilabstech.nyokastrail
9. ✅ Portrait orientation locked

## Support
For issues or questions, refer to:
- Flutter documentation: https://docs.flutter.dev
- Google Mobile Ads plugin: https://pub.dev/packages/google_mobile_ads
- In-App Purchase plugin: https://pub.dev/packages/in_app_purchase
