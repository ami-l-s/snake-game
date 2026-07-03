import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'services/storage_service.dart';
import 'services/ad_service.dart';
import 'services/iap_service.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Allow all orientations (supports PC/desktop and landscape)
  await SystemChrome.setPreferredOrientations([]);

  // Init services
  await StorageService.instance.init();
  await AdService.instance.init();
  await IAPService.instance.init();

  runApp(const SnakeMunchiesApp());
}

class SnakeMunchiesApp extends StatelessWidget {
  const SnakeMunchiesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

