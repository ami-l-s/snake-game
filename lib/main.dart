import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'services/storage_service.dart';
import 'services/ad_service.dart';
import 'services/iap_service.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

<<<<<<< HEAD
  // Allow all orientations (supports PC/desktop and landscape)
  await SystemChrome.setPreferredOrientations([]);
=======
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
>>>>>>> 770d176355fc7f40e2a9428765319082ba8a47cb

  await StorageService.instance.init();
  await IAPService.instance.init();
  await AdService.instance.init();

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
